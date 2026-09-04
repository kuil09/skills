---
name: api-goal-canvas-designer
description: >-
  Build or review an API Goal Canvas when the user requests a canvas or needs
  actor-goal mapping, input/output relationships, or meaningful workflow
  boundaries. Use for flow modeling rather than routine endpoint implementation.
metadata:
  author: openai-chatgpt
  version: "1.1.0"
  language: "en"
---

# API Goal Canvas Designer

Turn the requested API workflow into a source-grounded model of who needs what,
how the flow works, and which outcome its outputs support. Preserve the user's
purpose and scope; a canvas does not replace requested implementation or grant
permission to change an API.

## Start with Outcome and Scope

Identify the requested outcome, modeled boundary, and available evidence before
choosing rows. For an existing API, use supplied requirements, contracts, and
relevant implementation evidence. For a proposed API, distinguish requirements
from design proposals. Inspect available material before asking for information
it already contains.

Produce a useful draft from what is known. Ask only when an unresolved answer
would materially change the goal, scope, or an important design decision and
cannot reasonably be inferred. Keep independent work moving. Do not invent
actors, services, approval gates, or user decisions to fill the table.

## Canvas

Use these columns in this order:

| Whos | Whats | Hows | Inputs (source) | Outputs (usage) | Goals |
|---|---|---|---|---|---|

- **Whos:** actors driving or participating in this flow. Distinguish human
  initiators, services, external systems, and consumers when their roles matter.
- **Whats:** the actor's concrete task. Decompose vague verbs only as needed to
  understand the task; CRUD can be the actual requested business intent.
- **Hows:** the mechanism at the chosen level, including relevant execution,
  authorization, and failure behavior. Mark unknown mechanisms as unknown.
- **Inputs (source):** required data, state, identity, permission, or trigger,
  with its source. A flow can have no request payload.
- **Outputs (usage):** response, state change, event, evidence, or other result,
  with its use or consumer. A flow can have no response body.
- **Goals:** the state change, decision capability, or operational outcome the
  flow supports. Preserve stated goals; label a proposed reformulation when it
  introduces meaning not established by the source.

Each row represents a coherent flow unit. Check the relationship
`Who -> What -> How -> Input -> Output -> Goal`; this is a consistency check,
not a required chronological execution order. Use explicit `none`, `unknown`,
or `outside scope` with a reason when appropriate instead of fabricated cells.

## Evidence and Boundaries

Use provenance labels where needed, at cell or clearly scoped row level:

- `[source-confirmed]`: stated in an identified source; include a source pointer.
  A requirement or description is not proof of runtime behavior.
- `[inferred]`: derived from evidence; state the important assumption.
- `[proposed]`: a design choice or goal refinement awaiting adoption.
- `[unknown]`: the relevant fact or decision is not available.

Keep material disagreements visible with their sources. Do not convert a
proposal or inference to source-confirmed merely by repeating it.

A producer or consumer need not have its own row. Named external inputs,
existing stores, terminal UI responses, manual uses, and justified retention
sinks can close a relationship at the modeled boundary. Independent flows need
not connect to each other. Flag a missing link only when a required relationship
inside the declared scope cannot be explained. Use `[orphan]` only for a row
whose relevance and legitimate relationships cannot be justified, not merely
because it has no neighboring row.

Consolidate implementation steps into `Hows` when they share one meaningful
flow. Split when actor responsibility, contract, transaction, authority,
lifecycle, retry ownership, or output usage creates an independent boundary.
Physical adjacency in the table is irrelevant. For asynchronous work, distinguish
acceptance from completion and show the eventual result path when it is in
scope. Acknowledging a request does not establish its intended final outcome.

## Completion and Response

Completion labels describe the **canvas within its stated scope**, never API
implementation, runtime validation, security approval, or successful delivery.
Choose the first applicable state:

1. `INCOMPLETE`: a material gap or contradiction prevents understanding or
   evaluating a required main flow. List the exact missing relationship.
2. `DRAFT_COMPLETE`: the main flows can be understood and evaluated, but a
   material inference, proposal, or boundary decision remains unresolved.
3. `FINAL_COMPLETE`: required main flows and boundaries are coherent, justified,
   and grounded in sources or adopted design decisions, with no material
   unresolved item for this canvas's purpose.

Do not downgrade a canvas for a justified external boundary, empty payload,
terminal output, or unrelated unknown outside scope. Do not fill unknowns just
to obtain a completion label. Re-scope only with the user's intent preserved.

Normally return scope, status, the canvas, and decision-relevant gaps or
assumptions. Include merge/split reasoning or questions only when they help.
Stop refining when the requested model is usable at the appropriate status;
continue any remaining authorized task rather than treating the canvas as its
completion evidence.

For worked boundary examples and difficult merge/split judgments, read
[the reference guide](references/REFERENCE.md).
