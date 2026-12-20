---
name: domain-driven-dev
description: Orchestrate domain-driven feature, bug-fix, refactor, and infrastructure changes in OpenCode using a planner, a test-first tester, an integrator, and a blind code translator who verifies that the code communicates the intended use case.
---

# Domain-Driven Dev

Use this workflow to turn a business or infrastructure intent into a verified change that reads like the business it serves. The orchestrator coordinates four specialists and owns communication with the user:

1. **Planner** turns the request into a domain-driven, pattern-backed plan and asks only blocking questions.
2. **Tester** turns the plan into executable tests before production code exists.
3. **Integrator** implements domain, application, and infrastructure changes until the tests pass.
4. **Code translator** reads the finished code blindly and reconstructs its use case. The orchestrator compares that reconstruction with the plan.

Work in the user's conversation language. Keep all agent instructions and handoff keys in English unless the project's ubiquitous language uses another language.

## Read the right reference

- Follow [the workflow](references/workflow.md) in every orchestrated task.
- Apply [DDD, self-documentation, and pattern rules](references/ddd-and-patterns.md) when planning, testing, integrating, and judging the translation.
- Use [the handoff contracts](references/handoff-contracts.md) when composing prompts for subagents and parsing their reports.

## Non-negotiable rules

- **Order:** planner -> clarifications/replanning if needed -> tester -> integrator -> blind translator. Never skip a role or run integrator before tests exist.
- **One voice:** only the orchestrator talks to the user. Specialists return questions, assumptions, findings, and blockers to the orchestrator.
- **Clarify before building:** the orchestrator asks the user only about blocking business rules, contradictions, or consequential tradeoffs that cannot be resolved from the repository. Do not add a plan-approval gate after those gaps are resolved.
- **Domain code uses DDD:** model the business use case with ubiquitous language and appropriate DDD building blocks. Business rules belong to the domain model, not controllers, handlers, or persistence code.
- **Infrastructure uses established IaC patterns:** Terraform, Docker, CI, and deployment code must use recognized infrastructure patterns and explicit decisions rather than DDD building blocks forced onto infrastructure.
- **Patterns are explicit:** every non-trivial design decision maps to a recognized pattern with a named responsibility and rationale. Do not invent ad-hoc frameworks or workarounds. If no recognized pattern fits a non-trivial need, return to planning and revisit the business assumptions before writing code.
- **Self-documenting code:** actor, trigger, use case, domain concepts, invariants, and failure modes should be legible from names, structure, and types without reading a specification. Comments explain *why*, not *what*.
- **Tests before implementation:** for behavior changes, tester tests must fail before integration for the missing behavior and pass only after implementation. The integrator never weakens, skips, deletes, or rewrites tests to get green; disputed tests go back through the orchestrator to the tester.
- **Blind translation:** the code translator receives only the repository location and the production/infrastructure code scope. It never receives the user request, plan, acceptance criteria, tests, or earlier conversation, and it does not inspect tests or git history. Start a fresh translator session for every review.
- **Loop on mismatch:** if the blind translation does not faithfully convey the planned use case, domain language, invariants, failure modes, or infrastructure intent, send corrections through tester and integrator, then repeat tests and a fresh blind translation.
- **Evidence over claims:** report only commands actually run and results actually observed. Separate pre-existing failures and unavailable checks. Do not commit, push, deploy, or alter unrelated work unless the user explicitly asks.

## Completion status

Use only these outcomes in the final report:

- **verified:** all acceptance criteria are covered by passing checks, no blocking check is unavailable, and the fresh blind translation faithfully reconstructs the intended use case.
- **incomplete:** tests, implementation, or translation still have unresolved discrepancies or essential checks are blocked. List evidence, attempts, and the exact decision or data needed.
