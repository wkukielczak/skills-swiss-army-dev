# Handoff contracts

Each role defines its report in its agent prompt. Use the headings below for delegation. Omit inapplicable fields. Use exact criterion IDs and preserve requirements, constraints, and meaningful evidence when condensing a report.

## New planner session

```text
TASK_TYPE: feature | bug_fix | refactor | infrastructure | other
USER_REQUEST_VERBATIM:
USER_ANSWERS: decisions already made
REPOSITORY_ROOT:
KNOWN_PATHS_AND_CONSTRAINTS: starting points, applicable instructions
PRE_EXISTING_CHANGES: affected paths and what remains out of scope
```

Give the planner paths to inspect instead of repeating repository discovery. For a read-only diagnosis, use the smaller handoff in the orchestrator prompt.

## New tester session

```text
REPOSITORY_ROOT:
USE_CASE_AND_TERMS: observable behavior and names used by the project
ACCEPTANCE_CRITERIA: all criterion IDs and exact conditions
TEST_SCOPE_AND_STRATEGY: relevant entry points, test paths, commands, environment and test seams
CONSTRAINTS: applicable project rules, relevant assumptions and safeguards, excluded/pre-existing changes
```

Include design details only if they affect the behavior, test seam, or checks. Keep the translation expectation and design rationale not needed for testing in the orchestrator.

## New integrator session

```text
REPOSITORY_ROOT:
USE_CASE_AND_TERMS:
ACCEPTANCE_CRITERIA: all criterion IDs and exact conditions
DESIGN_AND_CHANGE_SCOPE: domain boundary, applicable DDD/IaC decisions and rationale, production paths and review entry points
CONSTRAINTS: assumptions, rules, safeguards, excluded/pre-existing changes
TEST_EVIDENCE: test paths, exact commands and baseline outcomes, criterion-to-check map
```

Carry over relevant failing cases or expected pre-passes. Reference test files rather than pasting their contents or copying the tester's full report.

## Resumed planner, tester, or integrator session

```text
CHANGES: new answers, replaced constraints/criteria, updated paths, or discrepancies with evidence
NEXT_ACTION: what the role should resolve or verify this round
```

Keep the same session ID. Explicitly identify superseded information, and pass plan or coverage changes to every affected role before it resumes work. Merge each delta into the current plan or evidence; omission in a delta does not remove a previous requirement. If a session cannot be resumed, use its full role-specific handoff with the current facts.

## Fresh translator session

```text
REPOSITORY_ROOT:
CODE_SCOPE: existing production/infrastructure paths in the full current change and the entry points needed to read it
```

Use the translator's own blind protocol. Never include the request, plan, acceptance criteria, test paths or results, expected use case, or earlier discrepancy reports.
