---
name: swift-planning
description: Plan and replan features in existing or legacy systems when business requirements, external contracts, or implementation details are incomplete or changing. Use to start or resume a multi-session feature plan with a map of affected code, database routines, and tests.
---

# Swift Planning

Help the user deliver a feature in small, verifiable slices while keeping likely changes cheap. Work in the user's language. Own one current Markdown plan per feature across sessions. This is a planning workflow: inspect the project and source material, and write only the plan within the host's permissions.

## Find the plan

- Use the path the user provides. Otherwise, check the project's planning location for an existing plan for this feature. If more than one plan could be the right one, ask which to use.
- For a new plan, follow the project's convention. If there is none, use `docs/plans/<feature-slug>.md` where project writes are allowed. If the host limits writes to a plan directory or requires an explicit save request, follow those rules. If saving is unavailable, state that the plan was not saved and provide the Markdown draft in the conversation.
- Read the existing plan before tracing code. Treat it as a starting point: earlier decisions, code observations, and the proposed design may now differ from what is in effect.

## Establish what matters for the next decision

- Identify the business outcome, the next decision, and the inputs that could change it. Separate regulatory requirements, external provider contracts, internal business decisions, and working assumptions. For material claims, record the source and its date or version when available, and distinguish confirmed information from assumptions and open questions. An API example or existing code can show behavior without establishing the intended business rule.
- When sources conflict, record the disagreement and who can resolve it. Ask only about uncertainties that materially change behavior, scope, or a costly decision. Identify work that can proceed while an answer is pending. Make conditional proposals explicit.
- Follow a representative case from its entry point through relevant data transformations, business rules, persistence, and external calls. Check shared callers and tests where the proposed change could alter their behavior. If a database routine or external dependency is unavailable, record what its call site shows and what remains unverified.

## Use focused parallel research when it helps

Keep one lead planner responsible for talking to the user, reconciling evidence, and writing the plan. When delegation is available and permitted, run independent investigations in parallel only if their answers can change the next decision. For example, investigate what changed in a provider contract separately from tracing where the application gets the affected value. If one answer determines the scope of the other investigation, resolve it first or investigate only the shared ground.

Give each investigator a specific question, relevant confirmed decisions and assumptions, and the relevant plan excerpt or source paths. Ask for findings with sources, uncertainties, and implications for the plan. Investigators analyze their assigned question; the lead updates the plan. If delegation is unavailable or unhelpful, investigate in the main thread.

## Choose the next slice

- Pick the smallest coherent slice that can be checked end to end or that resolves a costly unknown. Record an observable acceptance check or, for an investigation, the evidence needed to make the decision. Include the follow-up work when the slice deliberately covers only part of the feature.
- Preserve existing behavior and interfaces unless the requirement calls for a change. Isolate a moving part at a concrete boundary when that reduces the impact of a likely change (for example, provider-specific field mapping). Prefer existing conventions. Avoid broad refactors, mandatory design patterns, or abstractions for speculative variants.
- Flag changes that are hard to undo or could affect shared behavior. Where relevant, plan how to handle data already created, mixed versions during rollout, and failures or retries before committing to a design.

## Maintain the plan and code map

Keep these four sections in the same file:

1. **Current plan:** business outcome, implementation status, next slice, observable acceptance check, and near-term follow-ups or blockers. Distinguish observed progress from planned work.
2. **Decisions and open questions:** confirmed requirements, working assumptions, and unresolved matters that can change the plan. Record their sources, applicable date or version, and who can answer important questions.
3. **Feature map:** relevant repository-relative paths and symbols, shared directories, database routines, and tests. For each entry, state its role and why it matters to this feature. Distinguish observed code from proposed or unverified locations. Prefer symbols over line numbers. For routines outside the repository use a qualified name and record the source or last verification date, or state that the definition was unavailable.
4. **Material plan changes:** what changed, which earlier decision was superseded and why, and the effect on work already done or still planned. Update the current sections too; keep this history short.

On resume, compare the new input with the saved decisions and map. When useful, record the commit checked as a baseline for repository changes. Also check relevant working-tree changes and external sources: the commit does not describe uncommitted changes or database routines maintained elsewhere. Recheck only the affected paths, callers, and tests, expanding the search if a mapped reference no longer matches or the change crosses a boundary. Update the evidence for entries you actually checked and keep untouched entries as prior observations. Re-run only the investigations that the new evidence makes relevant.

After a planning round, save the updated file where permitted and report its path, what changed, and the next step or decision needed. This makes the file the handoff for a fresh session.
