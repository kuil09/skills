#!/usr/bin/env bash
# agent-memory.sh — Git notes-based agent memory helper
# Requires: bash, git
# Usage: ./agent-memory.sh <command> [options]

set -euo pipefail

NOTES_REF="refs/notes/agent-memory"
# Must NOT be nested under refs/notes/agent-memory — that ref is a leaf; Git cannot
# also create refs/notes/agent-memory/agents/... . Use a sibling namespace.
AGENTS_PREFIX="refs/notes/am-agents"

_notes_show() {
  _notes_show_ref "$NOTES_REF" "$1"
}

_notes_show_ref() {
  local ref="$1" sha="$2" entries blob
  # Listing succeeds for an absent notes ref; actual Git errors remain errors.
  entries=$(git notes --ref="$ref" list) || return 2
  blob=$(printf '%s\n' "$entries" | awk -v sha="$sha" '$2 == sha { print $1; exit }')
  [[ -n "$blob" ]] || return 1
  git cat-file blob "$blob" || return 2
}

_print_note() {
  local ref="$1" sha="$2" note rc
  if note=$(_notes_show_ref "$ref" "$sha"); then
    printf '%s\n' "$note"
  else
    rc=$?
    if [[ "$rc" -eq 1 ]]; then
      printf '# No agent memory at %s in %s\n' "$sha" "$ref"
    else
      return "$rc"
    fi
  fi
}

_agent_ref() {
  printf '%s/%s' "$AGENTS_PREFIX" "$1"
}

_validate_agent_id() {
  local id="${1:-}"
  if [[ -z "$id" ]]; then
    echo "ERROR: agent id required" >&2
    exit 1
  fi
  if [[ ! "$id" =~ ^[a-zA-Z0-9._-]+$ ]] || ! git check-ref-format "$(_agent_ref "$id")"; then
    echo "ERROR: agent id must be a single valid Git ref component using letters, digits, dot, underscore or hyphen" >&2
    exit 1
  fi
}

_ensure_git() {
  if ! git rev-parse --git-dir >/dev/null 2>&1; then
    echo "ERROR: not inside a git repository" >&2
    exit 2
  fi
}

_extract_fm_line() {
  # Deliberately support only simple scalar labels, not arbitrary YAML.
  printf '%s\n' "$1" | awk -v k="$2" '
    NR == 1 && $0 != "---" { exit }
    /^---$/ { if (++dash == 2) { closed = 1; exit }; next }
    dash == 1 && index($0, k ":") == 1 {
      count++
      value = substr($0, length(k) + 2)
      gsub(/^ +| +$/, "", value)
      quote = substr(value, 1, 1)
      if ((quote == "\"" || quote == sprintf("%c", 39)) &&
          substr(value, length(value), 1) == quote)
        value = substr(value, 2, length(value) - 2)
    }
    END {
      if (closed && count == 1 && value ~ /^[a-zA-Z0-9][a-zA-Z0-9._:\/-]*$/)
        print value
    }
  '
}

cmd_read() {
  _ensure_git
  local sha
  sha=$(git rev-parse --verify HEAD^{commit})
  _print_note "$NOTES_REF" "$sha"
}

_write_note() {
  local ref="$1" mode="$2"
  shift 2
  local replace=0 sha content
  if [[ "${1:-}" == "--replace" ]]; then
    replace=1
    shift
  fi
  [[ "${1:-}" != "--" ]] || shift
  # Capture the target before reading stdin; HEAD may move while input arrives.
  sha=$(git rev-parse --verify HEAD^{commit})
  if [[ "$mode" == stdin ]]; then
    [[ $# -eq 0 ]] || { echo "ERROR: unexpected write argument" >&2; return 1; }
    content=$(cat)
  else
    [[ $# -eq 1 ]] || { echo "ERROR: provide one quoted message argument" >&2; return 1; }
    content="$1"
  fi
  [[ "$content" =~ [^[:space:]] ]] || { echo "ERROR: empty note; nothing written" >&2; return 1; }
  # Preserve existing notes by default. Replacement requires an explicit flag.
  if [[ "$replace" -eq 1 ]]; then
    printf '%s\n' "$content" | git notes --ref="$ref" add -f --no-stripspace -F - "$sha"
  else
    printf '%s\n' "$content" | git notes --ref="$ref" add --no-stripspace -F - "$sha"
  fi
  printf 'OK: note written to %s ref=%s\n' "$sha" "$ref" >&2
}

cmd_write() {
  _ensure_git
  _write_note "$NOTES_REF" stdin "$@"
}

cmd_write_message() {
  _ensure_git
  _write_note "$NOTES_REF" message "$@"
}

cmd_write_agent() {
  _ensure_git
  _validate_agent_id "${1:-}"
  local ref
  ref=$(_agent_ref "$1")
  shift
  _write_note "$ref" stdin "$@"
}

cmd_write_agent_message() {
  _ensure_git
  _validate_agent_id "${1:-}"
  local ref
  ref=$(_agent_ref "$1")
  shift
  _write_note "$ref" message "$@"
}

cmd_read_agent() {
  _ensure_git
  _validate_agent_id "${1:-}"
  local sha
  sha=$(git rev-parse --verify HEAD^{commit})
  _print_note "$(_agent_ref "$1")" "$sha"
}

cmd_list_agents() {
  _ensure_git
  local found=0 refs
  refs=$(git for-each-ref --format='%(refname)' "$AGENTS_PREFIX/")
  while IFS= read -r ref; do
    [[ -z "$ref" ]] && continue
    found=1
    local short="${ref#"$AGENTS_PREFIX"/}"
    printf '%s\n' "$short"
  done <<<"$refs"

  if [[ "$found" -eq 0 ]]; then
    echo "# No per-agent note refs under $AGENTS_PREFIX"
  fi
}

cmd_aggregate() (
  _ensure_git
  local sha refs
  sha=$(git rev-parse HEAD)
  refs=$(git for-each-ref --format='%(refname)' "$AGENTS_PREFIX/")
  echo "## aggregate @ HEAD $sha"
  echo ""

  local scratch rows_file pair_file uniq_pairs
  scratch=$(mktemp -d)
  trap 'rm -rf "$scratch"' EXIT
  rows_file="$scratch/rows"
  pair_file="$scratch/pairs"
  uniq_pairs="$scratch/unique"
  : >"$rows_file"

  while IFS= read -r ref; do
    [[ -z "$ref" ]] && continue
    local aid="${ref#"$AGENTS_PREFIX"/}"
    local note
    if note=$(_notes_show_ref "$ref" "$sha"); then
      :
    else
      local rc=$?
      [[ "$rc" -eq 1 ]] && continue
      return "$rc"
    fi

    local tid h
    tid="$(_extract_fm_line "$note" task_id)"
    h="$(_extract_fm_line "$note" hypothesis_hash)"

    printf '%s\t%s\t%s\n' "$aid" "${tid:-<missing>}" "${h:-<missing>}" >>"$rows_file"
  done <<<"$refs"

  if [[ ! -s "$rows_file" ]]; then
    echo "(no per-agent notes on this commit)"
    return 0
  fi

  echo "### per-agent (agent_id, task_id, hypothesis_hash)"
  column -t -s $'\t' "$rows_file" 2>/dev/null || cat "$rows_file"
  echo ""

  awk -F'\t' '$2 != "<missing>" && $3 != "<missing>" { print $2 "\t" $3 "\t" $1 }' "$rows_file" | sort -t $'\t' -k1,2 -k3,3 >"$pair_file"

  if [[ ! -s "$pair_file" ]]; then
    echo "### classification"
    echo "insufficient_data: need task_id and hypothesis_hash in frontmatter (see SCHEMA.md)"
    return 0
  fi

  echo "### signals (labels only; inspect intent, status, scope and evidence)"

  sort -u -t $'\t' -k1,2 -k3,3 "$pair_file" >"$uniq_pairs"

  # Same task_id + same hypothesis_hash with 2+ distinct agents -> possible_overlap
  awk -F'\t' '{ k = $1 SUBSEP $2; c[k]++ }
    END {
      for (k in c) if (c[k] >= 2) {
        split(k, a, SUBSEP)
        print "possible_overlap: task_id=" a[1] " hypothesis_hash=" a[2] " agents=" c[k]
      }
    }' "$uniq_pairs"

  # Same task_id, 2+ distinct agents AND 2+ distinct hypothesis_hash -> parallel_variants
  local tid
  while IFS= read -r tid; do
    [[ -z "$tid" ]] && continue
    local nhash nagent
    nhash=$(awk -F'\t' -v t="$tid" '$1 == t { print $2 }' "$uniq_pairs" | sort -u | sed '/^$/d' | wc -l | tr -d '[:space:]')
    nagent=$(awk -F'\t' -v t="$tid" '$1 == t { print $3 }' "$uniq_pairs" | sort -u | sed '/^$/d' | wc -l | tr -d '[:space:]')
    if [[ "${nagent:-0}" -ge 2 && "${nhash:-0}" -ge 2 ]]; then
      echo "parallel_variants: task_id=$tid distinct_hypothesis_hash=$nhash agents=$nagent"
    fi
  done < <(cut -f1 "$uniq_pairs" | sort -u)
)

cmd_show() {
  _ensure_git
  local sha="${1:-}"
  if [[ -z "$sha" ]]; then
    echo "Usage: ./agent-memory.sh show <commit-sha>" >&2
    exit 1
  fi
  local resolved
  resolved=$(git rev-parse --verify --end-of-options "${sha}^{commit}") || {
    echo "ERROR: cannot resolve commit '$sha'" >&2
    exit 1
  }
  _print_note "$NOTES_REF" "$resolved"
}

cmd_log() {
  _ensure_git
  local last=5
  while [[ $# -gt 0 ]]; do
    case "$1" in
      --last) [[ $# -ge 2 && "$2" =~ ^[1-9][0-9]*$ ]] || { echo "ERROR: --last requires a positive integer" >&2; return 1; }; last="$2"; shift 2 ;;
      *) echo "Unknown option: $1" >&2; exit 1 ;;
    esac
  done

  git log --format="%H %s" -n "$last" | while IFS=' ' read -r sha subject; do
    local note
    if note=$(_notes_show "$sha"); then
      echo "=== $sha — $subject ==="
      printf '%s\n' "$note"
      echo ""
    else
      local rc=$?
      [[ "$rc" -eq 1 ]] || return "$rc"
    fi
  done
}

cmd_exists() {
  _ensure_git
  local sha
  sha=$(git rev-parse HEAD)
  _notes_show "$sha" >/dev/null
}

cmd_init() {
  _ensure_git

  local refs rc
  if refs=$(git config --local --get-all notes.displayRef); then
    :
  else
    rc=$?
    [[ "$rc" -eq 1 ]] || return "$rc"
    refs=""
  fi
  if ! printf '%s\n' "$refs" | grep -Fxq "$NOTES_REF"; then
    git config --local --add notes.displayRef "$NOTES_REF"
  fi

  echo "OK: agent-memory initialized."
  echo "   Canonical notes ref: $NOTES_REF"
  echo "   Per-agent prefix:    $AGENTS_PREFIX/<agent_id> (sibling of $NOTES_REF)"
  echo ""
  echo "To push canonical memory:"
  echo "   git push origin $NOTES_REF"
  echo "For per-agent sharing, explicitly select the authorized agent ref."
  echo "To fetch:"
  echo "   git fetch origin $NOTES_REF:refs/notes/am-incoming/origin/agent-memory"
  echo "Review note content and sharing authority before push."
  echo "Fetch into disposable incoming refs; review and merge explicitly (see README.md)."
}

# ── dispatch ─────────────────────────────────────────────────────────────────

usage() {
  cat <<'EOF'
agent-memory.sh — Git notes-based agent memory

Commands:
  init                     Configure this repo for agent memory
  read                     Print current HEAD note (canonical ref)
  write [--replace]        Write canonical note for HEAD from stdin
  write-message [--replace] [--] <text>   Write canonical note (one argument)
  write-agent <id> [--replace]   Write per-agent note from stdin
  write-agent-message <id> [--replace] [--] <text>   Per-agent note
  read-agent <id>          Print per-agent note for HEAD
  list-agents              List agent ids that have a notes ref
  aggregate                Report label overlap on HEAD (not quality or active work)
  show <sha>               Print canonical note for a commit
  log [--last N]           Recent commits with canonical notes
  exists                   Exit 0 if HEAD has canonical note

Workflow:
  Session start:  ./agent-memory.sh read
  At an authorized handoff: ./agent-memory.sh write (read before --replace)
  Parallel work:  ./agent-memory.sh write-agent <id> ; ./agent-memory.sh aggregate
EOF
}

COMMAND="${1:-}"
shift || true

case "$COMMAND" in
  init)                cmd_init ;;
  read)                cmd_read ;;
  write)               cmd_write "$@" ;;
  write-message)       cmd_write_message "$@" ;;
  write-agent)         cmd_write_agent "$@" ;;
  write-agent-message) cmd_write_agent_message "$@" ;;
  read-agent)          cmd_read_agent "$@" ;;
  list-agents)         cmd_list_agents ;;
  aggregate)           cmd_aggregate ;;
  show)                cmd_show "$@" ;;
  log)                 cmd_log "$@" ;;
  exists)              cmd_exists ;;
  help|--help|-h)      usage ;;
  "")                  usage; exit 1 ;;
  *)                   echo "ERROR: unknown command '$COMMAND'" >&2; usage >&2; exit 1 ;;
esac
