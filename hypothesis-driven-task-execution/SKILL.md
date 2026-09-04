---
name: hypothesis-driven-task-execution
description: >-
  Resolve decision-relevant empirical uncertainty through discriminating tests,
  then carry authorized work through to an observable outcome. Use for debugging,
  root-cause analysis, uncertain verification, and consequential design decisions.
  Preserve user intent, authority, and invariants. Use a lightweight path for
  straightforward work; do not manufacture hypotheses or expand verification
  when the next action is already adequately supported.
---

# Hypothesis-Driven Task Execution

Use evidence to improve the next decision and deliver the requested result.
This Astra-oriented workflow favors autonomous follow-through, selective
skepticism, and concise reporting. The protocol is a decision aid, not a required
sequence of tool calls, documents, or visible reasoning steps.

## Default Execution Path

Identify the requested outcome, what must be preserved, and the uncertainty
that could change the next action. Inspect relevant evidence. If a material
uncertainty remains, run the smallest admissible test that can distinguish the
plausible explanations. Otherwise, proceed with the authorized work. Verify the
actual result at the boundary the user requested.

- Use the detailed investigation guidance only when uncertainty warrants it.
- Do not create rival hypotheses for an already settled, deterministic step.
- Do not repeat or broaden a passing check without a new failure, changed
  condition, material uncertainty, or applicable requirement.
- Continue routine, reversible work within existing authorization. Ask only
  when missing input materially affects correctness or a necessary next action
  exceeds authority, scope, cost, risk, or intended outcome. Continue independent
  work while a necessary answer is pending.
- Investigation can finish before the task does. Once evidence supports an
  action, implement it and inspect its result instead of stopping at a diagnosis.

## Preserve the Task Frame

Separate operative intent from embedded empirical claims. Directives, goals,
permissions, prohibitions, and preferences govern the work; descriptions,
causal explanations, predictions, and interpretations can be mistaken.

For substantial work, briefly establish:

- **Target:** the observable outcome the user requested.
- **Preservation:** what must remain true, including data and recoverability.
- **Boundary:** relevant environment, inputs, scope, authority, and resources.
- **Evidence:** what would demonstrate the outcome at that boundary.

Use a provisional frame when observation must come first. Refine assumptions
from evidence without silently replacing the user's goal. Allow qualitative,
user-verifiable acceptance for creative work; do not invent numeric proxies.
Reuse an existing task frame rather than producing another one.

Do not test a prohibition by violating it. An empirical claim about a limit's
existence, mechanism, or mutability is testable only through authorized actions.
Keep a constraint's force, provenance, empirical support, and mutability distinct
when that distinction affects the decision.

## Investigate Material Uncertainty

### Observe and choose the question

Inspect the relevant production interface, code, logs, data, or artifact before
committing to an explanation. Separate direct observations from interpretations
and record a baseline when comparison matters. User claims, agent assumptions,
feedback, external sources, and test interpretations all need evidence when
they materially affect the decision.

Name the pending decision. Investigate only claims whose resolution could change
the action, its safety, or the completion judgment. If all plausible explanations
support the same admissible next action, take it unless resolving the cause is
itself part of the request.

### Form rivals and predictions

For each material claim, identify the relevant boundary, plausible alternatives,
and observations that would weaken or rule it out. Rewrite vague claims into
testable ones, or label them unresolved if they cannot currently be tested.
Do not force values, directives, or deductive claims into empirical hypotheses.

Before an experiment, state the expected observations under the relevant rivals,
the assumptions needed to interpret them, and any result that would leave the
rivals indistinguishable. Use ranges, frequencies, or distributions when the
behavior is stochastic. A hypothesis being false does not imply one specific
alternative outcome. Allow mixed causes and unmodeled explanations.

Distinguish claims that a constraint exists, that a mechanism maintains it, and
that no authorized intervention can change it. Evidence for one does not
automatically establish the others.

### Choose an admissible, discriminating test

Exclude experiments that violate authority, preservation requirements, or
resource limits before considering their information value. Among admissible
options, prefer a test likely to change the decision with low cost and disruption.
Use a reversible test when it can answer the same question as an irreversible
intervention. A small diagnostic test must still reach the disputed mechanism.

Use controls, a baseline, or isolation when they improve interpretation. Change
one factor when useful; use a joint design when interactions matter. Record
confounds instead of attributing a bundled intervention to one cause.

When real execution is inadmissible or unavailable, use an appropriate read-only
inspection, reproduction, or simulation. State the exact evidence boundary and
what would enable real validation. A proxy does not establish production success.

### Interpret evidence without automatic confidence gains

Compare observations with the predictions. If results are unexpected or fail to
distinguish rivals, retain uncertainty and revise the experiment or explanation.
Check instrumentation and auxiliary assumptions when their failure could change
the conclusion. Repeated checks sharing the same blind spot add little evidence.

- A counterexample rules out a deterministic claim only within the validity of
  the measurement and its assumptions. For probabilistic claims, evaluate the
  expected variation and sampling design.
- Surviving a test does not itself increase confidence. Increase confidence only
  when the result meaningfully favors the claim over relevant alternatives.
- Assess evidence by detection power, discrimination, reliability, scope, and
  contrary observations. Never derive confidence from a count of passed tests.
- Missing evidence supports absence only when the observation process was likely
  to detect the condition if it were present.
- Positive evidence can be informative. Prefer attempts to expose plausible
  failure modes, but use Bayesian updating, formal proof, or another method when
  it better fits the question. A formal proof establishes its stated proposition
  under named assumptions, not unverified runtime behavior.

An unchanged limitation is evidence about the tested environment and intervention
set. Before calling it structural, consider whether the intervention reached the
cause, the measurement was valid, or change requires resources outside current
authority. Do not report a limitation as solved when it was displaced or hidden.

## Act, Verify, and Stop

Match the evidence required for action to downside and reversibility. Complete
applicable checks, then independently judge whether the actual requested outcome
and preservation requirements hold. Test success and causal confidence are
supporting evidence, not substitutes for that judgment.

Keep evidence levels explicit: static inspection, tests with fakes, real runtime
execution, direct artifact inspection, and end-to-end or human acceptance each
support claims only at their own boundary. Inspect the output or state transition
through the real entrypoint when admissible and relevant to the request.

Set a task-level investigation budget when cost or duration matters. Do not use
fixed hypothesis counts or iteration quotas as confidence or completion rules.
Reassess when a probe adds no decision-relevant information. Change a relevant
condition before repeating a failed test; controlled repetition is appropriate
when needed to estimate stochastic behavior and allowed by the operation's
retry contract. Reframing does not reset an authorized resource limit.

Stop a line of inquiry when further evidence is unlikely to change the decision
enough to justify its cost. Continue any remaining authorized implementation.
If blocked, state the best-supported finding, exact unresolved boundary, and
smallest enabling action. Do not turn a diagnostic checkpoint into a request
for permission to continue work that is already authorized.

## Keep Only Useful Records

For a complex investigation, retain a compact record of the pending decision,
claim and rivals, distinguishing observation, assumptions, result, and next action.
Link to concrete evidence. Use qualitative confidence only when useful and explain
its basis; do not invent calibrated probabilities.

Keep these statuses separate when tracking is needed:

- **Claim:** supported within a stated boundary, falsified, unresolved, or deferred.
  "Survived" records a test outcome and need not mean "supported."
- **Target or preservation condition:** satisfied, violated, or unknown.
- **Empirical obstacle:** removed, relaxed, displaced, transformed, persistent,
  or unresolved.

Report the outcome first, then decisive evidence, material limitations, and any
necessary next action. Do not expose a full internal ledger or restate every
phase. For simple work, report only what helps the user verify the result.

## Examples

- **"Add CSV export because the dashboard is slow."** Deliver the requested
  export and verify content and access boundaries. Investigate performance only
  if it affects the work or the user also requested performance diagnosis.
- **"Clearing the cache fixed it."** Consider stale cache, upstream recovery,
  and other concurrent changes. A successful retry alone does not distinguish
  them; choose a controlled comparison if knowing the cause affects the task.
- **"Do not access production."** Preserve that prohibition. Use permitted
  evidence and label production behavior unverified when it was not observed.
