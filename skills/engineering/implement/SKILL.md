---
name: implement
description: "Implement a piece of work based on a spec or set of tickets."
disable-model-invocation: true
---

Read the brief, spec or tickets. Before editing, record the starting SHA, branch and initial status including untracked files. For dirty files you will edit, save a private baseline outside the checkout to distinguish pre-existing changes. Before changing existing behavior, save the steps and sanitized inputs. Keep baseline evidence outside the checkout. Use a screenshot for layout, a short recording for interactions or actual output for nonvisual work.

Implement the requested work. Call the Skill tool with `tdd` where possible and use its seam-selection guidance.

Run typechecking regularly, single test files regularly, and the full test suite once at the end.

Call the Skill tool with `code-review` for the complete local task, passing the brief, starting SHA, initial dirty state and task paths including new files.

Rerun tests affected by review fixes. Call the Skill tool with `prove-it` on the final change, passing the baseline and test results. Correct any failures and repeat the affected checks before proceeding.

Commit your work to the current branch and return the evidence.
