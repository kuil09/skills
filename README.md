# Skills

Reusable AI agent skills for evidence-based task execution, commit-scoped
handoffs, and API workflow modeling. Each skill preserves the requested outcome
and applies only where its guidance changes a useful decision.

## Hypothesis-Driven Task Execution

[Skill](hypothesis-driven-task-execution/SKILL.md)

Astra-oriented guidance for resolving material empirical uncertainty and carrying
authorized work through to an observable outcome. Use for debugging, root-cause
analysis, uncertain verification, and consequential design decisions.

- Preserve user intent, authority, data, and recoverability.
- Attempt to refute empirical claims before relying on them; keep conclusions
  provisional when relevant verification is unavailable.
- Compare plausible rivals, recognize inconclusive evidence, and reuse applicable
  evidence or read-only checks when they can expose the relevant error.
- Assess confidence from evidence quality and scope, not passed-test counts.
- Choose the lowest expected total cost among adequate checks and continue
  authorized work without unnecessary pauses.

## Git Notes Agent Memory

[Skill](git-notes-agent-memory/SKILL.md) ·
[Helper and usage](git-notes-agent-memory/README.md) ·
[Note convention](git-notes-agent-memory/SCHEMA.md)

Read or maintain an authorized handoff in `refs/notes/agent-memory`, with optional
per-agent refs under `refs/notes/am-agents/<id>`. Notes supplement current evidence;
they do not grant authority or prove that a task is complete.

- Read exact commit context and identify older context when HEAD has no note.
- Preserve existing notes unless an explicit, reviewed replacement is requested.
- Keep local storage, remote sharing, and agent delegation separately authorized.
- Interpret `possible_overlap` and `parallel_variants` as label signals, not
  judgments of waste, independence, quality, or active work.
- Fetch into disposable incoming refs, then inspect and merge deliberately.

Compatibility: repeated writes now require `--replace`. Aggregation labels replace
`wasteful_duplicate` / `healthy_parallel`; scripts consuming those labels must
update. The helper stores text and parses a narrow label format; it does not
validate full YAML or enforce the note schema.

## API Goal Canvas Designer

[Skill](api-goal-canvas-designer/SKILL.md) ·
[Boundary examples](api-goal-canvas-designer/references/REFERENCE.md)

Build or review a canvas with `Whos | Whats | Hows | Inputs (source) | Outputs
(usage) | Goals` when actor-goal relationships or workflow boundaries need modeling.
A row describes one coherent flow, preserving the user's scope and stated goal.

- Distinguish source-confirmed facts, inferences, proposals, and unknowns.
- Accept named external sources, existing stores, terminal responses, and
  independent flows without inventing extra rows.
- Consolidate internal steps while preserving meaningful authority, lifecycle,
  transaction, and retry boundaries.
- Distinguish asynchronous acceptance from the eventual result.
- Use `INCOMPLETE`, `DRAFT_COMPLETE`, and `FINAL_COMPLETE` only for the scoped
  canvas, never as evidence of API implementation or runtime success.

## Combining Skills

Use the hypothesis skill to decide what evidence a task needs. When the user also
authorizes repository memory, retain the useful findings and remaining work in a
Git note for the next session. When API flow structure is the unresolved question,
a canvas can clarify actors, boundaries, and outcomes before implementation.

Skills do not require one another by default. Do not generate a canvas, persist
memory, start agents, or publish notes solely because another skill is loaded.

## Validation

The Git notes helper has integration tests using disposable local repositories:

```bash
python3 git-notes-agent-memory/tests/test_agent_memory.py
```

These tests cover note preservation, explicit replacement, namespace separation,
configuration preservation, input and read errors, commit-scoped history, label
aggregation, and safe inspection of divergent incoming notes. They do not
establish model behavior improvements or remote publication of user memory.
