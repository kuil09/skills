# Agent Memory Note Schema

This is an authoring convention for YAML frontmatter plus Markdown. The shell
helper stores nonempty text; it does not validate this schema or merge prior
context. A note is attached to one commit in one notes ref. New commits do not
inherit it automatically.

## Handoff Fields

| Field | Meaning |
|---|---|
| `session` | ISO 8601 timestamp of this update |
| `agent` | Author identifier |
| `commit` | Full target commit SHA, obtained from the target repository |
| `task` | Current user-authorized task |
| `status` | `pending`, `in_progress`, `done`, or `blocked` at the stated boundary |
| `next` | Next useful action, or `none` when there is no remaining action |
| `decisions` | Optional concise decisions with evidence and supersession where relevant |
| `open` | Optional unresolved questions or blockers |

Include a `## Context` body describing the relevant state, evidence, and remaining
work. Identify runtime results separately from static checks and unexecuted plans.
Use current, sufficient context rather than an unbounded transcript. Correct
stale claims explicitly; old decisions need not remain active forever. Preserve
useful provenance without retaining secrets or unnecessary private data.

Optional tools/model metadata should describe only known facts. Omit unavailable
token usage or context-window measurements instead of fabricating estimates.
Permission or scope recorded in a note is historical context, not new authority.

## Per-Agent Labels

Agent refs use `refs/notes/am-agents/<id>` and remain separate from the canonical
`refs/notes/agent-memory`. IDs must be one Git-valid ref component using letters,
digits, dots, underscores, or hyphens. Git restrictions still apply, including
no leading dot, consecutive dots, trailing dot, or `.lock` suffix.

For aggregation, optionally add `task_id` and `hypothesis_hash`. The latter is a
shared variant label, not proof that methods match or differ.

The bundled extractor deliberately accepts a narrow subset of YAML:

- Start the note with a line containing exactly `---` and close the frontmatter
  with another such line.
- Place each label once, at the top level, as `key: value` on its own line.
- Use values starting with an ASCII letter or digit, followed by letters, digits,
  dots, underscores, colons, slashes, or hyphens.
- Simple matching single or double quotes around the entire label are accepted.
- Comments, escaped strings, multiline values, duplicate keys, collections,
  tabs, and other scalar forms are unsupported for these two fields. Unsupported
  values are reported as missing and excluded from aggregation signals.

Other fields may use normal YAML, but are not parsed by the helper. In particular,
aggregation does not filter terminal statuses, compare timestamps or file lists,
or inspect intent. It reads only notes on the exact current commit, not notes
on other branches or earlier commits. `list-agents` lists stored refs, not live
agents. A coordinator must inspect the underlying notes before acting.

`possible_overlap` means the task and variant labels match across agents.
`parallel_variants` means the task matches but variants differ. Both can occur
for the same task. Neither is a quality judgment or evidence of a conflict.
Reconcile selected findings into the canonical note only when a shared handoff
is useful and authorized.

## Example

Replace the illustrative SHA with the actual commit before writing this note.

```yaml
---
session: "2026-09-05T10:00:00Z"
agent: "reviewer-a"
commit: "0123456789abcdef0123456789abcdef01234567"
task: "Diagnose stale order responses in the local reproduction"
status: "in_progress"
next: "Compare cache-hit and cache-bypass responses using the same input"
task_id: order-cache
hypothesis_hash: bypass-comparison
decisions:
  - "Use the local fixture; production access is outside the current scope."
open:
  - "The current observation does not distinguish cache staleness from upstream lag."
---

## Context

The local reproduction returned an older order version. The cause is unresolved.
No production request or external notification was sent. See the attached
commit's reproduction script for inputs and logs; rerun before assuming the
environment remains unchanged.
```
