# Git Notes Agent Memory

Commit-scoped handoff context with a canonical notes ref and optional per-agent
refs. The helper requires Bash, Git, and standard Unix utilities; `column` is
optional. It does not enforce the YAML schema or synchronize remote refs.

- [SKILL.md](SKILL.md): scope, authorization, reading, writing, and interpretation.
- [SCHEMA.md](SCHEMA.md): note convention and supported aggregation labels.
- [agent-memory.sh](agent-memory.sh): executable helper; run `--help` for commands.
- [tests/test_agent_memory.py](tests/test_agent_memory.py): local Git integration
  tests, run with Python 3's standard library.

## Local Use

Run the installed script by absolute path from the repository whose commits the
notes describe. Replace the example paths with actual local paths.

```bash
cd /path/to/target-repository
bash /path/to/skills/git-notes-agent-memory/agent-memory.sh read
bash /path/to/skills/git-notes-agent-memory/agent-memory.sh log --last 5
bash /path/to/skills/git-notes-agent-memory/agent-memory.sh write < /path/to/prepared-note.md
```

The helper preserves interior Markdown whitespace using Git's `--no-stripspace`
option; use a Git version supporting that option. Trailing newlines are normalized
to one, so the helper is intended for text notes rather than byte-exact archives.

`init` is optional and preserves existing local note display refs. All writes
target HEAD as resolved before reading stdin. Existing notes cause a nonzero
exit; after reviewing and reconciling the content, use `write --replace` to
replace one explicitly. The equivalent flag also works for agent writes.
Writers sharing a note must serialize updates. The helper does not perform a
semantic merge or protect an explicit replacement from a stale author.

`read`/`show` succeed with a missing-note message for valid commits without notes.
`exists` exits 0 for a present note, 1 for an absent note, and a different nonzero
code for read errors. Invalid commits and repository errors are failures.

## Explicit Remote Sharing

Only run these commands when that remote and note content are authorized for
sharing. Review the note for private data first. Use an exact agent ref instead
of publishing every agent's notes with a wildcard.

```bash
git push origin refs/notes/agent-memory:refs/notes/agent-memory
git fetch origin refs/notes/agent-memory:refs/notes/am-incoming/origin/agent-memory
git notes --ref=refs/notes/am-incoming/origin/agent-memory show HEAD
# After reviewing and reconciling the incoming content:
git notes --ref=refs/notes/agent-memory merge -s manual refs/notes/am-incoming/origin/agent-memory
git push origin refs/notes/am-agents/reviewer-a:refs/notes/am-agents/reviewer-a
git fetch origin refs/notes/am-agents/reviewer-a:refs/notes/am-incoming/origin/reviewer-a
```

Reserve `refs/notes/am-incoming/*` for disposable fetched copies, never local
handoff work. Inspect the incoming notes and merge the selected ref explicitly;
resolve a manual notes merge before committing it, or abort it. A per-agent
incoming ref can be merged into its corresponding agent ref in the same way.
Do not fetch directly over local notes: Git accepts non-fast-forward fetches
outside `refs/heads/*` and `refs/tags/*` even without `--force`.
See the [Git fetch rules](https://git-scm.com/docs/git-fetch) and
[notes merge documentation](https://git-scm.com/docs/git-notes). Notes refs are not
automatically included in ordinary clones or branch pushes. Rebase/amend copying
depends on Git configuration and must be verified rather than assumed.

## Compatibility Changes

Repeated writes now require `--replace`; previous versions silently overwrote
the destination. `init` adds its display ref without replacing existing values.
Aggregation labels are now `possible_overlap` and `parallel_variants`, replacing
`wasteful_duplicate` and `healthy_parallel`. Consumers must update label matching.
These signals report recorded labels only, not whether work is active, wasteful,
independent, safe, or useful.

## Validation

```bash
python3 git-notes-agent-memory/tests/test_agent_memory.py
```

Tests create disposable local repositories and an isolated Git configuration;
they do not read or publish personal memory or contact remote services.
