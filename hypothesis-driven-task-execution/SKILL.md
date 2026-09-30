---
name: hypothesis-driven-task-execution
description: >-
  Investigate uncertainty that could materially change an action or conclusion.
  Use for competing explanations in debugging and root-cause analysis, disputed
  verification, or consequential decisions resting on uncertain assumptions.
  Seek evidence that could disprove important claims, then complete authorized
  work. Routine edits and established procedures need task-appropriate checks,
  not a separate hypothesis or falsification workflow.
---

# Hypothesis-Driven Task Execution

Use investigation to resolve a consequential uncertainty and deliver the user's
requested outcome. Apply this skill to the uncertain part of a task; loading or
explicitly invoking it does not require turning every step into an experiment.
This method remains subordinate to higher-priority instructions and explicit task
constraints; it adds no permissions or deliverables.

## Decide Whether Investigation Is Needed

Identify the pending action or conclusion and the uncertainty that could change
it. Use focused investigation when a mistaken explanation or assumption could
lead to a materially different action, harmful side effect, or unsupported
completion claim, or when establishing the cause is itself the requested result.
Judge this from the task's consequences and available evidence, not merely from
how certain an explanation feels.

For routine work with clear requirements and an established approach, implement
and perform the relevant checks directly. Reading the affected code, checking a
calculation, inspecting an artifact, or running an applicable test may be enough.
Do not manufacture hypotheses, rival explanations, or extra checks to use this
skill. A debugging label alone does not require an extended investigation.

These scope limits govern the rest of this skill. The investigation guidance
below applies to material uncertainties, not to every empirical statement or
background assumption. Ordinary verification need not be recast as falsification.

## Preserve Intent and Keep Work Moving

Use the user's outcome, preservation requirements, authority, and resource limits
to bound the work. Reuse context already established; record a task frame only
when it resolves an ambiguity or coordinates substantial work.

Separate a requested action from the explanation offered for it. An uncertain
explanation does not invalidate an authorized request. Preferences and valid
directives are not empirical hypotheses. Do not test a prohibition by violating it.

The evidence needed to take a reversible action can be weaker than the evidence
needed to establish its cause. If plausible explanations support the same
authorized, proportionate action, take it and inspect the result while leaving
the cause unresolved. Such an action may deliver the result directly; it need
not be justified solely as an experiment. Reversibility does not excuse ignoring
a material risk or a required check.

## Investigate the Material Claim

Inspect relevant evidence before settling on an explanation. For an important
causal, effectiveness, or safety claim that the decision depends on, actively seek
evidence that could expose it as wrong. Use the following as reasoning guidance,
not a mandatory sequence of tools, written headings, or separate deliverables:

- Make the claim specific enough to assess. Consider plausible alternatives when
  distinguishing them matters; a deterministic defect may need only a direct
  counterexample check.
- Identify an observation that would contradict or materially weaken the claim.
  For stochastic behavior, account for variation and define a rejection criterion
  before interpreting the result. Note assumptions only when they affect the
  interpretation.
- Choose an authorized check capable of detecting the relevant error. Prefer
  applicable existing evidence or read-only inspection when sufficient; otherwise
  choose a test with useful discrimination at low total cost, including time,
  computation, disruption, and recovery. A cheap check that cannot reach the
  disputed mechanism does not resolve the uncertainty.
- Perform the check or examine the applicable existing evidence, then compare
  the observation with the expectation. Revise contradicted claims and retain
  uncertainty when results do not distinguish the explanations.

Use controls, isolation, or a baseline when they improve interpretation. Do not
attribute a bundled intervention to one cause without evidence distinguishing
the changes. Allow mixed causes and explanations not initially considered.

Existing evidence can be sufficient without a new experiment or proof that it
was originally collected as a falsification exercise. Assess what error it could
reveal, its relevance, and any contrary observations. Positive evidence and direct
inspection are valid inputs; a collection of favorable examples alone does not
establish a disputed causal explanation.

Do not recursively audit every tool, measurement, or auxiliary assumption.
Investigate its reliability when there is a concrete reason to doubt it and the
doubt could change the decision. Passing checks with the same blind spot adds
little evidence. Absence is informative only if the observation process could
reasonably have detected the condition.

A surviving test supports only the boundary it actually examined. Do not rescue
a failed claim by moving its rejection criterion after seeing the result. If a
measurement is disputed, investigate that dispute and retain the adverse result.
When an important claim cannot be adequately tested, qualify or withhold that
conclusion. Continue work whose justification does not depend on settling it.

## Verify the Outcome and Stop

Complete the authorized implementation and check the requested result at the
relevant boundary. Use required tests and task-appropriate evidence; a successful
test suite does not by itself establish delivery, production behavior, or human
acceptance. Direct artifact inspection or qualitative user acceptance can be
appropriate for creative work. Do not invent numerical proxies.

Stop investigating when the requested result has adequate evidence, applicable
checks are complete, and remaining uncertainty would not materially change the
next action or completion judgment. This stopping rule takes precedence over
optional further experiments or documentation suggested by this skill. There is
no additional falsification gate after adequate task verification.

Do not repeat or broaden checks without a relevant failure, changed condition,
requirement, or unresolved material uncertainty. Reconsider a probe that adds no
useful information; controlled repetition is appropriate for stochastic behavior
or a supported transient-failure diagnosis, within the operation's retry limits.
Respect task-level time and cost limits without treating exhaustion as success.

If necessary evidence remains unavailable, state the exact unverified boundary
and the smallest enabling action. Finish unaffected work. A diagnostic checkpoint
is not a reason to request permission for work already authorized.

## Report Only What Helps

Report the outcome, decisive evidence, and material limits in proportion to the
task. For a substantial investigation, briefly connect the important conclusion
to the check that challenged it and what was observed. Distinguish an effective
intervention from an established cause, and observed behavior from inference.
Keep a compact investigation record only when it helps coordination or resumption;
ordinary tasks need no hypothesis ledger or procedural report.
Preserve the requested output format. Keep investigation records out of product
content and other deliverables unless they serve the deliverable's requested purpose.

## Examples

- **"Fix this typo."** Edit it and inspect the affected text. No hypothesis,
  competing explanation, or additional test is needed.
- **"Add CSV export because the dashboard is slow."** Deliver and verify the
  export. Investigate dashboard performance only if it affects the work or the
  user also requested that diagnosis.
- **"Clearing the cache fixed it; the cache caused the failure."** Restoration is
  observed, but upstream recovery or other concurrent changes may explain it.
  If determining the cause matters, compare behavior while controlling cache use
  and relevant conditions. Otherwise report restoration with the cause unresolved.
- **A focused check passes after a fix.** Continue if a concrete requirement or
  material uncertainty remains. Otherwise finish once the requested outcome is
  verified; hypothetical possibilities alone do not justify extra investigation.
