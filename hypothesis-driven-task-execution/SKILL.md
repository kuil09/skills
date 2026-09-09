---
name: hypothesis-driven-task-execution
description: >-
  Resolve decision-relevant empirical uncertainty in debugging, root-cause
  analysis, uncertain verification, and consequential design decisions.
  Use when an empirical claim affects the next action or a requested conclusion.
  Do not invoke for pure translation, formatting, or routine implementation
  without such uncertainty. Require an adequate attempt at refutation, reuse
  applicable evidence, and carry authorized work to its requested outcome.
---

# Hypothesis-Driven Task Execution

Use evidence to improve the next decision and deliver the requested result.
This Astra-oriented workflow requires falsification-first reasoning for empirical
claims used to justify action, causal conclusions, or completion. Autonomous
follow-through and concise reporting remain essential. The epistemic requirement
is mandatory; a fixed tool sequence or lengthy report is not.

## Scope and Instruction Priority

Treat this skill as method guidance subordinate to applicable higher-priority
instructions and the user's explicit task constraints. It does not add permission
or deliverables. Preserve the requested output format. When a skill rule blocks
requested work, identify the rule and the unresolved claim briefly, then continue
independent authorized work. Never report unverified behavior as verified.

## Mandatory Falsification Gate

Before accepting or relying on an empirical claim that materially supports the
next action, preservation, a requested conclusion, or completion, apply this gate.
Material means that the claim being false could change one of those judgments
within the requested scope. Do not turn unrelated background statements into
additional work.

1. State the claim and its scope precisely enough to be contradicted.
2. Identify an observable result that would refute it, or meet a predefined
   rejection criterion for a probabilistic claim, and the assumptions needed
   to interpret that result.
3. Prioritize and perform an admissible test designed to expose that result.
   Explain why the test could detect the relevant error if it were present.
   Among methods capable of detecting that error, first choose the one with the
   lowest expected total cost, including time, computation, paid calls,
   disruption, and recovery. First consider reusing applicable evidence or
   read-only inspection; escalate only when they are insufficient. A cheap test
   that cannot detect the relevant error does not count as a falsification attempt.
4. Compare the observation with the criterion. Reject or revise a contradicted
   claim; treat an inconclusive result as unresolved. A surviving claim remains
   provisional within the tested boundary.

An assertion, a thought experiment without observed evidence, or a collection of
favorable examples does not satisfy this gate. Existing evidence may satisfy it
when an identifiable test genuinely attempted falsification and its scope and
assumptions still apply. Do not rerun it merely to perform a ritual.

Read-only inspection can be a falsification test when it actively searches for a
counterexample and can expose the relevant defect. Not every claim requires a
new script, tool call, or competing causal story. Before pursuing confirmatory
examples, design the attempt to break the claim; use baseline observations as
needed to make that attempt interpretable.

A success-path test can satisfy the gate if a relevant defect would have made it
fail; it need not use invalid input or produce a failure. Record the bounded
observation separately from causal or production claims it cannot establish.
Do not recursively audit the evidence collection mechanism without a concrete
validity concern or an applicable verification requirement.

If no admissible test is possible, mark the claim untested or unresolved and
state the blocker. Do not silently waive the gate because the claim seems
obvious, likely, or convenient. Proceed only with authorized work that does not
require accepting that claim, or with an explicitly provisional intervention
whose purpose is to obtain evidence. A deadline can end investigation but cannot
turn an untested claim into an accepted conclusion.

This gate applies to empirical claims, not to the authority of valid directives,
permissions, prohibitions, preferences, or formally established deductions.

## Default Execution Path

Identify the requested outcome, what must be preserved, and the uncertainty
that could change the next action. Inspect relevant evidence and apply the
mandatory falsification gate to the empirical claims the next decision depends
on. Run the smallest admissible test capable of exposing the relevant error.
Performing a probe is not the same as supporting a claim: an inconclusive result
leaves that conclusion unresolved. Proceed when the evidence is adequate for the
bounded action; otherwise continue only work that does not depend on the
unresolved claim, or an authorized provisional intervention to obtain evidence.
Apply the same gate to claims that the requested outcome and preservation
requirements hold.

- Scale the depth of investigation to the consequences; do not make
  falsification optional for a claim merely because you feel certain.
- For straightforward work, a direct counterexample check can satisfy the gate.
  Do not manufacture rival hypotheses for a deterministic step.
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
feedback, external sources, and test interpretations all need evidence when they
materially affect the decision.

Name the pending decision. Investigate only claims whose resolution could change
the action, its safety, or the completion judgment. If all plausible explanations
support the same admissible next action, take it unless resolving the cause is
itself part of the request. Do not accept a particular causal explanation just
because it is unnecessary to distinguish it for that action. The claims that
justify the shared action still pass through the falsification gate.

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
- Positive evidence and Bayesian updating may supplement the mandatory
  falsification attempt; they must not replace it for empirical claims. A formal
  proof establishes its stated proposition under named assumptions, not
  unverified runtime behavior. Test consequential empirical assumptions.
- Do not move the rejection criterion after observing a failure to rescue the
  claim. If measurement or auxiliary assumptions are disputed, investigate them
  explicitly and retain the adverse observation. A revised claim requires its
  own applicable falsification attempt.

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
claim and rivals, falsification criterion, test and detection rationale,
assumptions, observed result, and next action.
Link to concrete evidence. Use qualitative confidence only when useful and explain
its basis; do not invent calibrated probabilities.

Keep these statuses separate when tracking is needed:

- **Claim:** supported within a stated boundary, falsified, unresolved, or deferred.
  "Survived" records a test outcome and need not mean "supported."
- **Target or preservation condition:** satisfied, violated, or unknown.
- **Empirical obstacle:** removed, relaxed, displaced, transformed, persistent,
  or unresolved.

Keep investigation records out of the requested deliverable unless they are part
of its purpose. A product UI, PRD, or code patch retains its requested form; place
decision-relevant verification in the completion report or an existing authorized
evidence location. Do not create a separate ledger by default.

Report the outcome first, then the decisive falsification attempt and its result,
material limitations, and any necessary next action. For a material conclusion,
make the attempted refutation auditable in a brief statement or evidence link.
Do not expose a full internal ledger or restate every phase. For simple work, report only what helps the user verify the result.

## Examples

- **"Add CSV export because the dashboard is slow."** Deliver the requested
  export and attempt to expose incorrect content or unauthorized access within
  the requested boundary. Investigate performance only
  if it affects the work or the user also requested performance diagnosis.
- **"Clearing the cache fixed it."** Consider stale cache, upstream recovery,
  and other concurrent changes. A successful retry alone does not distinguish
  them. Before concluding that the cache caused the fault, attempt to reproduce
  it while verifiably bypassing the cache. A valid reproduction refutes the claim
  that the cache is the sole cause; a failed reproduction does not prove it.
- **"Do not access production."** Preserve that prohibition. Use permitted
  evidence and label production behavior unverified when it was not observed.
- **"Review this patch; do not execute code."** Inspect the diff and relevant
  sources without running tests. Deliver the review and distinguish static
  findings from unverified runtime behavior; do not block the review because a
  runtime conclusion is unavailable.
- **"Return only the edited onboarding copy."** Deliver that copy without adding
  hypothesis labels, experiment statuses, or an investigation report. Do not
  introduce unsupported product claims to make the copy more persuasive.
