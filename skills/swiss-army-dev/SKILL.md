---
name: swiss-army-dev
description: Diagnose bugs, implement fixes and small features, and independently verify changes in existing software projects. Use for everyday technical development with established requirements and project conventions.
---

# Swiss Army Dev

Move an existing project from a concrete technical task to an evidence-backed result. Work in the conversation's language. Adapt to the project's stack and conventions rather than introducing a new methodology.

## Follow the requested outcome

- **Diagnose:** investigate and explain; do not edit project code or configuration. End with evidence, confirmed cause or ranked hypotheses, and the next useful step.
- **Implement:** investigate enough to choose a solution, make the change, run appropriate checks, then obtain independent verification.
- **Verify:** independently examine an existing change using [the verification procedure](references/verification.md). Do not modify the implementation.

Infer the outcome from the request. A request to fix or add something authorizes implementation within the environment's permissions; a request to explain or investigate does not. Ask only when that distinction is materially unclear. Respect host planning modes and repository instructions.

## Establish the relevant context

Read applicable repository instructions and inspect the working tree before editing. Identify the affected entry points, callers, existing patterns, and available checks. Search outward from the task instead of reading the entire repository. Preserve unrelated and pre-existing changes; do not attribute them to your work.

Use the supplied requirements as the source of intended behavior. Resolve discoverable technical facts from the project first. Ask about missing behavior or consequential tradeoffs; do not invent business rules or restart product discovery.

For a bug, try a focused reproduction or regression check. Trace the symptom through the relevant data or control flow. Distinguish observations from hypotheses and use a discriminating check before adopting a hypothesis. If reproduction is unavailable, explain what evidence supports the proposed fix and what remains uncertain. Do not repeatedly patch guesses: when attempts stop producing new evidence, report the blocker and the specific information needed.

For a feature, locate the integration point and check affected contracts, error handling, and nearby tests. Prefer the established design unless it cannot satisfy the requirement.

## Make the scoped change

Briefly state the approach and relevant risk. Continue with straightforward authorized work without imposing a plan-approval gate. Resolve significant ambiguity before dependent changes.

Implement the smallest coherent solution that addresses the cause or requirement. Avoid incidental refactors, dependency upgrades, and new abstractions without a concrete need. Preserve existing compatibility unless the request requires a change; surface a necessary breaking change before making it.

Use the project's existing tools to check the changed behavior and likely regressions. Add a regression test for a bug when practical and valuable; favor observable behavior over tests that mirror the implementation. Expand checks when the affected surface or failures justify it. Keep existing failures separate from new failures and environmental blockers. Never describe an unrun check as passing.

## Obtain independent verification

After implementing and performing your own checks, read [references/verification.md](references/verification.md) and follow it. Independent verification is required for every implementation, including revisions made after review. Self-review alone does not satisfy it.

Use one separate verifier when delegation is available and permitted. The verifier reports findings; the author makes fixes. Do not create a specialist team. When delegation is unavailable or prohibited, prepare a handoff for a fresh session and mark verification as pending. Do not bypass host restrictions to create a reviewer.

## Close with evidence

Report the outcome, key changed locations, checks actually run and their results, independent verification status, and any remaining limitation. Use precise statuses: verified, findings unresolved, or independent verification pending. Do not label the task verified when a blocking check remains unavailable.

Keep plans and task notes in the conversation by default. Write a task or handoff file only when requested or needed to transfer context, using an established project location when one exists. Do not introduce mandatory task folders, business documents, or configuration. Commit, push, and deployment require authorization beyond this skill's workflow.
