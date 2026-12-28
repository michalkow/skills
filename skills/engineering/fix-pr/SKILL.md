---
name: fix-pr
description: "Fix the problem the user described, then open a pull request."
disable-model-invocation: true
---

Before editing, record the starting SHA, branch and initial status including untracked files. For dirty files you will edit, save a private baseline outside the checkout to distinguish pre-existing changes.

If on the default branch, create a task branch before the first commit.

1. Reproduce the user's symptom. Save steps and sanitized inputs outside the checkout. Use a screenshot for layout, a short recording for interactions or actual output for nonvisual work.
2. Trace the symptom to its cause. **Optional:** if PostHog is available and live spans could help explain an error, delay or missing operation, call the Skill tool with `investigate-traces` (or read its installed instructions if the harness has no Skill tool). Pass known project, environment, incident time and safe correlation identifiers. This can also help narrow an intermittent reproduction. Reuse existing findings. If the lookup is unavailable, ambiguous or inconclusive, continue local diagnosis without blocking the fix. Never publish private trace data. For an intermittent failure, use a sanitized replay or a controlled test of the failing condition. If no reliable evidence connects the symptom to a cause, report the gap instead of shipping a speculative fix.
3. When the cause is unclear, call the Skill tool with `diagnosing-bugs` and run its loop. Call the Skill tool with `principle-fix-root-causes` to locate the smallest effective fix.
4. Where a test seam reaches the bug, add a failing regression test and commit it before the fix, isolating task files from any unrelated staged work. Make the smallest change at the identified cause. Repeat the reproduction or controlled test and verify the intended outcome. State the cause in the fix commit and PR.
5. Run focused tests and typechecking during implementation and the full suite at the end.

Call the Skill tool with `code-review` for the whole local task. Pass the original brief, starting SHA, initial dirty state and task paths, including new files. Fix confirmed defects and violations. Keep optional suggestions separate unless requested. Call the Skill tool with `principle-fix-root-causes` before the first review fix.

Rerun checks affected by fixes. Call the Skill tool with `prove-it` on the final change, passing the baseline and test results. Correct failures and repeat affected checks.

Call the Skill tool with `open-pr` to deliver this task. Pass the scope, final checks, proof and any pending attachments. For Changesets use patch by default and minor for breaking changes unless the project or user specifies otherwise. Verify the published result before reporting completion.
