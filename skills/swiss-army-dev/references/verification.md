# Independent verification

Use this procedure after implementation or when asked to verify a change.

If you are the author, prepare the handoff and resolve findings. If you are the separate verifier, start at "Verify independently" and return your assessment; do not delegate another review.

## Author: prepare a bounded handoff

Give a separate verifier the following information. Prefer the conversation or the delegation message; use a file only when transfer requires it.

```text
Goal and acceptance criteria:
Project location and repository instructions:
Change boundary (diff, files, or commits):
Pre-existing changes outside that boundary:
Environment and commands needed to run relevant checks:
Author's checks and actual results:
Known constraints and unresolved questions:

Independently verify the requested behavior and regressions.
Inspect the relevant source and tests; do not rely on the author's conclusion.
Do not edit implementation, configuration, or tracked test files.
Report actionable findings with locations and evidence, checks actually run,
and limitations. If evidence is insufficient, say so.
```

Share requirements and reproducible evidence, not an instruction to confirm the author's diagnosis. The verifier needs access to the actual final changes. When a combined working-tree diff includes unrelated edits, identify the boundary explicitly; do not reset or hide the user's work.

## Verifier: verify independently

Read the applicable project instructions and inspect the change against the acceptance criteria, relevant callers, and contracts. Look for failure cases and regressions proportional to the task. Existing passing tests are evidence, not proof of coverage.

Run focused checks where feasible. Temporary probes are acceptable in an isolated location; avoid modifying tracked files or invoking scripts that rewrite them. Respect the environment's permissions and restrictions on external or live systems.

Return:

- **Findings:** concrete defects or unmet criteria, with location, impact, and reproducing evidence where available. Distinguish confirmed defects from questions.
- **Checks:** commands actually executed and observed results; identify pre-existing failures and blocked checks.
- **Assessment:** no blocking findings, changes required, or insufficient evidence. Include coverage limitations even when no defect is found.

## Author: resolve findings and close

The author fixes confirmed in-scope problems and reruns appropriate checks. Return the revised change to an independent verifier; any review of an earlier revision no longer covers modified behavior. Unrelated findings can be reported separately without expanding the task.

Continue while each cycle produces new evidence or a concrete correction. If the same blocker or finding recurs without progress, stop and report the unresolved issue, attempts, and needed decision or data. Do not silently waive review or loop indefinitely.

Use **verified** only when the final revision has independent evidence for the acceptance criteria, no unresolved blocking findings, and no blocked check essential to that assessment. Otherwise report **findings unresolved** or **independent verification pending**, as applicable.

## When a separate verifier cannot run

Prepare the handoff above for a fresh agent session. Tell the user to open that session with the same skill and the handoff. A new heading, persona, or self-review in the author's session is not independent verification. Mark the implementation's own checks separately and leave independent verification pending until a separate session supplies its results.
