# Handoff contracts

Use these headings in delegation prompts and reports so every role returns the information the orchestrator needs. Fill every applicable field; write `none` explicitly rather than omitting a field.

## Orchestrator -> Planner

```text
TASK_TYPE: feature | bug_fix | refactor | infrastructure | other
USER_REQUEST_VERBATIM:
USER_ANSWERS_SO_FAR:
REPOSITORY_ROOT:
REPOSITORY_INSTRUCTIONS:
WORKING_TREE_BASELINE / PRE-EXISTING_CHANGES:
KNOWN_CONSTRAINTS_AND_ENVIRONMENT:
```

The planner returns:

```text
PLAN_STATUS: ready | needs_clarification | replan_required
INTENT_SUMMARY:
USE_CASE: actor, trigger, goal, observable outcome, scope boundary
UBIQUITOUS_LANGUAGE: term -> definition
BOUNDED_CONTEXT_AND_DOMAIN_MODEL:
PATTERN_DECISIONS: component -> recognized pattern(s) -> responsibility -> rationale
INFRASTRUCTURE_DECISIONS: component -> recognized IaC pattern(s) -> safeguards
ASSUMPTIONS:
CLARIFICATION_QUESTIONS: question -> why blocking -> options/default
REPLAN_REASON: business assumption or design gap needing reconsideration
ACCEPTANCE_CRITERIA: numbered, observable, testable conditions (Given/When/Then where useful)
CHANGE_BOUNDARY: include / exclude / pre-existing changes out of scope
TEST_STRATEGY: test levels, frameworks, commands, environment needs
TRANSLATION_EXPECTATION: actor, goal, outcome, key terms, invariants, failure modes, pattern/IaC intent that code must convey
NON_GOALS:
RISKS:
```

When `needs_clarification`, still provide any useful preliminary findings, but do not claim the plan is final. When `replan_required`, explain the specific business ambiguity or pattern gap and list the questions that must be resolved.

## Orchestrator -> Tester

```text
FINALIZED_PLAN:
<full plan, including all fields above>

PRE_EXISTING_CHANGES_OUT_OF_SCOPE:
INSTRUCTIONS:
Write or update tests only. Cover every acceptance criterion with observable domain behavior.
Run tests before implementation and report the baseline.
Do not edit production or infrastructure implementation files.
Return the TESTER REPORT below; report plan_gap or blocked instead of guessing.
```

The tester returns:

```text
TEST_STATUS: tests_ready | blocked | plan_gap
TEST_FILES_CHANGED:
TEST_COMMANDS_AND_BASELINE_RESULTS: command -> observed result
FAILING_BEHAVIOR_TESTS: test -> missing behavior it proves (or why a pre-pass is expected for characterization/guard checks)
ACCEPTANCE_COVERAGE: criterion number -> test/check name(s)
UNCOVERED_CRITERIA:
PLAN_GAP: criterion or contract that cannot be tested as written
BLOCKERS: exact error, missing dependency/service, or environment limitation
```

## Orchestrator -> Integrator

```text
FINALIZED_PLAN:
<full plan>

TESTER_HANDOFF:
<full tester report and changed test file list>

PRE_EXISTING_CHANGES_OUT_OF_SCOPE:
INSTRUCTIONS:
Implement domain, application, and infrastructure code according to the plan and tests.
Do not edit, weaken, skip, delete, or rewrite tester-owned tests.
Run the tests and report exact results. Report test_contract_issue or design gap instead of working around it.
```

The integrator returns:

```text
INTEGRATION_STATUS: tests_green | implementation_blocked | test_contract_issue
FILES_CHANGED:
DESIGN_IMPLEMENTED: mapping from each pattern/DDD/IaC decision to the code implementing it
TEST_COMMANDS_AND_RESULTS: command -> observed result
PLAN_DEVIATIONS: none, or explicit evidence and why the plan cannot be implemented as written
PRE_EXISTING_FAILURES:
RESIDUAL_RISKS:
```

## Orchestrator -> Translator (blind)

```text
REPOSITORY_ROOT:
CODE_SCOPE: <changed production/infrastructure files from the integrator>

Read only the production/infrastructure code in scope and directly referenced production/infrastructure code needed to understand it.
Do not read tests, plans, specifications, issue trackers, changelogs, or git history.
Do not run shell commands or modify files.
Explain what this code does from the code alone. Do not speculate about an unstated requirement; mark anything you cannot determine.
```

Never include the user request, plan, acceptance criteria, test names/results, expected use case, or prior discrepancy history in this prompt.

The translator returns:

```text
USE_CASE_RECONSTRUCTION: actor, trigger, goal, observable outcome, scope boundary
DOMAIN_MODEL_OBSERVED: concepts, responsibilities, and relationships visible in code
PATTERNS_OBSERVED: pattern -> where -> responsibility visible in code
INFRASTRUCTURE_INTENT: operational behavior, boundaries, safeguards, and IaC patterns (or none)
INVARIANTS_AND_FAILURE_MODES:
READABILITY_ASSESSMENT: what is clear and what requires guessing
MISLEADING_OR_HIDDEN_BEHAVIOR: location -> evidence
UNDETERMINED_FROM_CODE:
EVIDENCE: file:line references supporting the reconstruction
```

## Orchestrator -> Tester and Integrator on translation mismatch

Send corrections in this order. Use the tester session first, then the integrator session.

```text
TRANSLATION_VERDICT: mismatch
EXPECTED_FROM_PLAN: <only the relevant planned use case, terms, invariants, failure modes, or infrastructure intent>
TRANSLATOR_RECONSTRUCTION: <the relevant part of the blind report>
DISCREPANCIES: type -> expected vs observed -> code evidence -> required correction
TESTS_TO_ADD_OR_UPDATE: <for the tester; or ask the tester to confirm why no test change is needed>
INTEGRATION_CORRECTIONS: <for the integrator after tests are updated/confirmed>
```

Discrepancy types: `behavior_gap`, `missing_test`, `naming_or_structure`, `hidden_business_rule`, `pattern_misuse`, `infrastructure_clarity`, `ambiguous_plan`. Route `ambiguous_plan` back through planning before either builder.
