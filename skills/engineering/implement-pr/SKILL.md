---
name: implement-pr
description: "Implement a piece of work based on a spec or set of tickets, then open a pull request."
disable-model-invocation: true
---

Read the brief, spec or tickets. Before editing, record the starting SHA, branch and initial status including untracked files. For dirty files you will edit, save a private baseline outside the checkout to distinguish pre-existing changes. Before changing existing behavior, save the steps and sanitized inputs. Keep baseline evidence outside the checkout. For UI changes, capture full-page screenshots at affected viewport sizes with realistic data and note how to reproduce each state. Add a short recording for interactions. Save actual output for nonvisual work.

If the feature materially changes an existing screen's workflow, actions, information density, or layout, call the Skill tool with `frontend-design` before implementing it. Make a fresh assessment of the whole screen against the baseline. Identify the primary task and briefly explain what should stay visible, move, or appear on demand. Respect the agreed scope and design system.

Implement the requested work. Call the Skill tool with `tdd` where possible and use its seam-selection guidance.

Run typechecking regularly, single test files regularly, and the full test suite once at the end.

Call the Skill tool with `code-review` for the whole local task. Pass the original brief, starting SHA, initial dirty state and task paths, including new files. Fix confirmed defects and violations. Keep optional suggestions separate unless requested. Call the Skill tool with `principle-fix-root-causes` before the first review fix.

Rerun checks affected by fixes. Call the Skill tool with `prove-it` on the final change, passing the baseline and test results. Correct failures and repeat affected checks.

Call the Skill tool with `open-pr` to deliver this task. Pass the scope, final checks, proof and any pending attachments. For Changesets use patch by default and minor for breaking changes unless the project or user specifies otherwise. Verify the published result before reporting completion.
