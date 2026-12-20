# Orchestrated workflow

The orchestrator runs this procedure from intake to a verified result. Each delegation prompt must be self-contained because subagents run in fresh child sessions and do not see the parent conversation.

## 0. Intake and baseline

1. Identify the requested outcome: feature, bug fix, refactor, or infrastructure change. If the user asks only for an explanation or diagnosis, answer without starting builders.
2. Inspect the repository lightly: applicable instructions (`AGENTS.md`, `CLAUDE.md`, README, contributing guides), structure, and relevant entry points.
3. Record the working-tree baseline (`git status --short`, and a diff summary when useful). Separate pre-existing or unrelated changes from the requested boundary.
4. Prepare a planning request using the contract in [handoff-contracts.md](handoff-contracts.md). Include the user's request verbatim, any answers already given, repository root, discovered instructions, and the baseline.

## 1. Planning and clarification

Start a planner subagent and keep its `sessionID` for clarification rounds.

1. Send the planning request. The planner explores the relevant project code and returns `PLAN_STATUS`.
2. If `PLAN_STATUS` is `needs_clarification`:
   - Discard questions answerable from the repository; have the planner verify discoverable technical facts itself.
   - Merge overlapping questions and ask the user via the interactive question tool in the conversation language. Include why each answer is blocking and useful options or a default.
   - Send the user's answers back to the same planner session and request the updated plan.
   - Repeat until the planner returns `ready` or `replan_required`.
3. If `PLAN_STATUS` is `replan_required`:
   - Do not start tester or integrator.
   - The planner must explain which business assumption is unclear or which non-trivial design has no recognized pattern that fits.
   - Ask the user the planner's business-level questions, then re-enter planning with the answers. If no progress is possible, stop and report what decision is needed.
4. When `PLAN_STATUS` is `ready`, check that the plan contains a business use case, ubiquitous language, domain/infrastructure decisions, explicit pattern decisions, observable acceptance criteria, change boundary, test strategy, and translation expectation. Send incomplete plans back to the planner.

There is no separate user approval gate after the plan is ready. Proceed autonomously.

## 2. Tests first

Start a tester subagent. Send the complete finalized plan plus the tester handoff from the contract. Do not paraphrase away acceptance criteria or pattern decisions.

1. The tester writes or updates tests only and runs them before implementation.
2. For behavior changes, require a failing baseline where the failures are caused by the missing behavior, not by setup, syntax, or environment errors. Every acceptance criterion must map to at least one test or check.
3. If the tester reports `plan_gap`, route the concrete gap to the planner, update the plan, and ask the tester to revise tests.
4. If the tester reports `blocked`, resolve the environment issue within authorized scope or ask the user. Do not start integration while an essential test check is unavailable and unresolved.
5. If the tester reports `tests_ready` with uncovered criteria, send it back before integration. For a pure refactor or infrastructure guard check, validate that the tester explained why a pre-implementation pass is expected.
6. Proceed only with `TEST_STATUS: tests_ready` and full criterion coverage.

## 3. Integration

Start an integrator subagent. Send the complete finalized plan and the tester's full handoff: changed test files, commands, failing baseline, coverage map, and known constraints.

1. The integrator implements domain, application, and infrastructure code according to the plan's DDD and pattern decisions, and runs the tests.
2. If `INTEGRATION_STATUS` is `implementation_blocked`, inspect the evidence and continue the same integrator session with focused guidance when the plan already resolves the issue.
3. If `INTEGRATION_STATUS` is `test_contract_issue`, or the integrator reports that the pattern plan does not fit discovered reality:
   - Do not allow test weakening or an improvised workaround.
   - Route test defects to the tester. Route design/assumption gaps to the planner and, if business intent is ambiguous, to the user.
   - After tests or plan change, rerun the affected sequence so the final tests and implementation agree with the final plan.
4. If the integrator reports pre-existing failures, keep them separate from this change's required checks.
5. Proceed only with `INTEGRATION_STATUS: tests_green`, all acceptance criteria covered, and no unresolved blocking findings.

## 4. Blind code translation

For each review round, start a **new** translator subagent session. Send only the repository root and the code scope from the integrator's changed production/infrastructure files. Never include the plan, user request, acceptance criteria, test names, test results, expected use case, or discrepancy history.

The translator reads only code in scope and directly referenced production/infrastructure code needed to understand it. It must not read tests, plans, specifications, issue descriptions, changelogs, or git history.

## 5. Compare and close the loop

Compare the translator's report with the plan's `TRANSLATION_EXPECTATION`. Wording may differ; check meaning.

A translation is **faithful** only when all of these are correct and not materially misleading:

- actor, trigger, goal, observable outcome, and scope boundary;
- core domain terms and their responsibilities;
- business invariants and failure modes;
- roles of the visible design patterns and, for infrastructure, the operational intent and safeguards;
- no invented behavior, hidden business rule, or unclear/misleading concept that changes the reconstructed use case.

If the translation is faithful, close as **verified** after confirming the final test run and coverage map.

If there is a material discrepancy, do **not** mark the task verified:

1. Classify each discrepancy: missing/wrong behavior, missing test coverage, misleading naming/structure, hidden business rule, pattern misuse, infrastructure clarity gap, or ambiguous plan.
2. If the plan itself is ambiguous or contradictory, return to planning (and the user if needed) before building further.
3. Otherwise send the discrepancies first to the tester session:
   - For a behavior gap, the tester adds or tightens tests that expose the discrepancy and runs them.
   - For a naming/structure-only gap where the contract is unchanged, the tester may report that no test change is needed, with rationale, and confirm existing tests remain valid.
   - If the tester returns `plan_gap` or `blocked`, resolve that before integration.
4. Send the updated tests, the translation discrepancies, and required corrections to the integrator session. The integrator fixes the code without weakening tests and reruns checks.
5. Run a fresh blind translation with a new translator session, then compare again.
6. Repeat while each cycle produces a concrete correction or new evidence. If the same finding recurs without progress, stop as **incomplete** and report the unresolved issue, attempts, and decision or data needed.

## 6. Final report

In the user's language, report concisely:

- use case and change outcome;
- changed files/modules and the DDD/pattern decisions visible in them;
- tests/checks actually run with observed results, plus any blocked checks or pre-existing failures;
- blind translation verdict with a brief summary of how the translator reconstructed the use case and any residual ambiguities;
- final status: **verified** or **incomplete**, with limitations and next step.

Do not claim tests passed if they were not run. Do not commit, push, or deploy unless explicitly authorized.
