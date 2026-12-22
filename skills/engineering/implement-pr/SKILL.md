---
name: implement-pr
description: "Implement a piece of work based on a spec or set of tickets, then open a pull request."
disable-model-invocation: true
---

Read the spec or tickets. Before changing existing behavior, save the steps and sanitized inputs. Keep baseline evidence outside the checkout. Use a screenshot for layout, a short recording for interactions or actual output for nonvisual work.

Implement the requested work. Call the Skill tool with `tdd` where possible and use its seam-selection guidance.

Run typechecking regularly, single test files regularly, and the full test suite once at the end.

Once done, call the Skill tool with `code-review` to review the work.

Fix every finding from that report. Call the Skill tool with `principle-fix-root-causes` before the first fix.

If this repo uses Changesets, call the Skill tool with `changeset-add`; patch is the default, minor for breaking changes.

Resume this workflow after each nested skill returns. A nested skill's instruction to stop or leave files uncommitted describes its handoff; include its task-related outputs in the final delivery.

Rerun tests affected by review fixes. Call the Skill tool with `prove-it` on the final change, passing the baseline and test results. Correct any failures and repeat the affected checks before proceeding.

Inspect `git status --short`, including untracked files. Commit all task-related changes, including review fixes, documentation, generated artifacts, and release metadata. Preserve unrelated pre-existing changes. If the current branch is the default branch, create a branch before committing.

If a commit hook changed the verified behavior, retest and refresh the evidence. Push all commits. Call the Skill tool with `pr` for the body using that evidence, then create or update a draft pull request from the current branch.

Verify the PR's remote head matches local `HEAD` and its diff includes every task-related change. Confirm no task-related changes remain outside the PR. Finish any pending attachments and verify the published evidence links. Only then mark the PR ready and report completion.