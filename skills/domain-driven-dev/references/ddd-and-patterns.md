# DDD, self-documentation, and patterns

Use these rules in planning, test design, implementation, and the translation verdict.

## Domain and application code

- Start from the business use case: who acts, on what trigger, what outcome they expect, which rules must always hold, and what happens on failure.
- Use the project's ubiquitous language in class, module, method, event, command, error, and test names. Keep one meaning per term. If the codebase and user use different terms, record the mapping in the plan.
- Identify the bounded context and the relevant subdomain before placing new concepts. Do not leak one context's model into another through shared persistence or generic DTOs without an explicit mapping decision.
- Model business rules inside the domain model. Controllers, transport handlers, jobs, and repositories translate and persist; they do not own decisions that belong to the business.
- Use DDD building blocks only where they carry real meaning:
  - **Aggregate root / entity** for identity and invariant enforcement;
  - **Value object** for validated, immutable domain values;
  - **Domain event** for a meaningful fact other parts of the model react to;
  - **Domain service / policy / specification** for domain logic that does not belong to one entity;
  - **Repository port** owned by the domain/application side, with infrastructure adapters implementing it;
  - **Application use case (command/query handler or equivalent)** orchestrating one business intention;
  - **Domain exception / result type** for explicit domain failure.
- Do not force every building block into a small change. A direct language construct is preferable to a fake abstraction when no domain concept or non-trivial design problem exists.
- Respect the project's existing architecture. If it is not DDD-shaped and the task is local, isolate new domain logic cleanly without a sweeping rewrite; record any structural compromise as a risk.

## Self-documenting code

Code should let an independent reader reconstruct the use case without the ticket, plan, or tests.

- Name things after the business, not the framework: use domain verbs and nouns; avoid vague `Manager`, `Helper`, `Util`, `Processor`, `Data`, `Info`, and `Common` unless an established pattern gives the name a precise role.
- Make the use-case entry point obvious and its orchestration readable from top to bottom. Put the invariant checks where the invariant lives.
- Express states, transitions, units, identifiers, and failure cases in types or explicit domain concepts rather than boolean flags and magic values.
- Comments explain *why*, tradeoffs, or external constraints. Do not narrate *what* the code already says.
- Tests are executable documentation: test names and examples should use domain language and observable behavior, not mirror private implementation details.
- Infrastructure code should make its operational intent explicit: resource ownership, environment boundaries, dependencies, security assumptions, rollout/rollback behavior, and failure handling.

## Recognized patterns only

- For every non-trivial design decision, the plan names a recognized pattern (DDD building block, GoF pattern, architectural/enterprise integration pattern, or recognized IaC pattern), the responsibility it owns, and why it fits.
- Prefer the smallest known pattern that solves the actual problem. Do not combine patterns decoratively or build a generic framework for one use case.
- Do not work around a missing design decision with ad-hoc flags, conditionals, stringly-typed dispatch, copy-pasted branching, or a custom abstraction that has no established name.
- If no recognized pattern fits a non-trivial design need, stop planning: revisit the business assumptions, scope, or boundaries with the user. Return `replan_required` instead of writing a workaround.
- If a trivial change has no design gap, state that it uses direct language constructs and requires no abstraction; that is not a pattern failure.

## Infrastructure code

Terraform, Docker, Kubernetes, CI/CD, and deployment code is not a domain model. Do not map aggregates or value objects onto it.

- Use recognized infrastructure patterns appropriate to the stack, such as reusable modules with clear inputs/outputs, environment composition, policy as code, pipeline stages/gates, strategy or factory for provider/environment variation, immutable artifacts, and explicit dependency boundaries.
- Keep infrastructure decisions explicit in the plan: module/resource ownership, environments, secrets handling, state/backend boundaries, idempotency, validation (`fmt`, `validate`, `plan`, policy tests), rollout and rollback, and blast radius.
- Business terminology still belongs in names, descriptions, tags, and outputs where it clarifies what capability the infrastructure serves, but the design rationale comes from infrastructure patterns.
- Never claim DDD compliance for infrastructure solely because names use business nouns; judge it by IaC pattern fit, clarity, and safeguards.

## Common failures to reject

- Anemic domain model with business rules scattered across controllers, jobs, and SQL.
- Generic repository or god service that hides domain queries and invariants.
- Persistence, ORM, or transport types leaking into the domain model without a documented boundary decision.
- Speculative abstraction, pattern names used as decoration, or custom frameworks for a single use case.
- Tests that mirror implementation steps, assert only mocks, or get weakened to make integration pass.
- Infrastructure changes with implicit environment assumptions, no validation path, or unclear ownership.
