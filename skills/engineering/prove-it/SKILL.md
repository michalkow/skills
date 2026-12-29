---
name: prove-it
description: Verify a feature or bug fix on the running app, command, service, or actual output. Use after testing and before opening or updating a PR, or when asked to show that a change works. Collect reviewer-ready media or execution evidence.
---

# Prove It

Call the Skill tool with `principle-prove-it-works`. If the harness lacks a Skill tool, read the installed instructions directly. Use the project's verification skill when available. Otherwise drive its normal entry points. Use disposable test data. Work within the caller's permissions. This step returns evidence to the caller and never opens a PR.

## Decide what would prove the change

Read the request and final diff. Run the changed behavior directly. For each distinct behavior, name the action and the observation that would distinguish success from failure. One run can cover several claims. Reuse inspected evidence from testing when it covers the same behavior on the current build.

- **Bug fix.** Start with the original failing reproduction. Repeat the same steps on the fix, resetting the data and keeping the environment constant. Show both that the symptom disappeared and that the intended action succeeded. Repeat intermittent cases and report the run counts.
- **Changed behavior.** Compare the old and new results for the same input. If the baseline is missing, use the base revision in isolation when the workflow allows it. Preserve the current checkout and user changes. Label any missing baseline and limit the claim to what you observed.
- **New feature.** Demonstrate the complete journey from entry to the expected outcome. Use expected and observed results where no previous behavior exists.

## Verify the whole screen for UI changes

At each affected viewport size, capture and inspect full-page screenshots of the running UI, including content below the fold. Use the same data, theme, viewport and state for before/after comparisons. Inspect each applicable state below.

- **Populated.** Use realistic record counts, long labels and varied values. Check that the primary action and important comparisons remain easy to find.
- **Expanded.** Open affected sections with representative content, including sections users can open together. Check what moves below them and whether actions remain reachable.
- **Failure.** Trigger a relevant failure safely, such as a validation error or a failed request on a test fixture. Verify that users can find the error, understand the next step and recover.

Scroll through independently scrolling panels and virtualized lists. Capture additional views where a full-page image misses content. Check for clipping, overlap, unintended horizontal scrolling and controls hidden by sticky elements. Report any required state you could not inspect as unverified.

## Capture the smallest convincing evidence

| What changed | What to keep |
| --- | --- |
| Appearance or responsive layout | Full-page screenshots for the relevant states above. Add a close-up if the detail is hard to see. |
| Interaction, sequence, motion or timing | A short screen recording showing the starting state, action and decisive outcome. For a fix, show the broken and corrected runs. If recording is unavailable, use ordered stills and identify any timing claim they cannot prove. |
| CLI | Exact invocation and relevant input, stdout, stderr, exit status and any output file contents that matter. |
| API | Sanitized method, route and request, response status and relevant body fields. Exercise the error case when it changed. |
| Backend, worker or persistence | Trigger the real operation on a safe fixture. Read back the stored value, delivered test event or other effect independently. Check counts when duplicates matter. |
| Performance | Comparable before and after runs with the same workload. Call the Skill tool with `principle-explain-the-number`. |
| Library, refactor, configuration or docs | Show a public call, focused regression run, resolved configuration, rendered result or executed example that exercises the claim. |

Combine rows only when the claim needs them. For example, record moving a card and reloading the board to show its position persisted. A success toast alone proves only that the toast appeared. Skip screenshots for nonvisual results.

## Check and hand off

1. Confirm the right build ran. Open the saved images, play back recordings and inspect actual output. Recapture anything that misses the decisive moment. Keep captures outside the checkout and confirm they survive cleanup. Exclude credentials and private data from files, frames, commands and excerpts.
2. Prepare one compact **Evidence** section grouped by scenario with the action or rerun command, before/after or expected/observed results, and supporting media or output. Identify the revision or working changes tested. Name failed or unverified claims, the attempted check and the reason. Return failures for correction and retesting. Keep blocked checks visibly unverified and never report their claims as complete. Missing media alone does not invalidate a result established by another direct check.
3. For an authorized PR, use the project's approved attachment mechanism when available. Return embeddable images or video links and verify they open with reviewer access. If a PR must exist first, hand the caller the files to attach after creation. Keep local paths in the private handoff only. When upload is unavailable, give reproducible steps and observed results in the PR and disclose the missing attachment.
4. If later changes affect a claim, rerun the relevant tests and refresh its evidence before delivery. Reuse unaffected results.
