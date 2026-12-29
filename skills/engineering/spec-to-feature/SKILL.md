---
name: spec-to-feature
description: Creates spec, tickets and implements.
disable-model-invocation: true
---

You have to create spec then tickets, from existing thread.

The issue tracker should have been provided to you. If not, tell the user to run `/setup-michalkow-skills`.

The goal is the entire spec implemented in the **git worktree** this skill was started in, with every ticket resolved the way the issue tracker closes work.

The tickets are not a list of steps. They are a **task graph** with blocking relationships between them. This means there is always a **frontier** of tickets which are ready to be grabbed.

Communication to and from subagents should be sparse. Communicate primarily through **context pointers**: to the spec, tickets, research notes, and previous commits. Don't duplicate information already available via pointers.

## Checkout

The git worktree is already set up before this skill runs. Stay in that worktree for the whole run. Do not create a branch, check out another branch, or add another worktree. Implement the **frontier** sequentially in the current checkout.

## Steps

1. Call the Skill tool for `auto-spec` to create spec in issue tracker.

2. Call the Skill tool for `auto-tickets` with the spec created in the previous step, to create the tickets.

3. Read the spec and tickets to understand the task graph.

4. (optional) Use an **exploration subagent** to conduct any exploration required by the tickets - relevant codebase files or external documentation. Ensure the exploration subagent can save files - it should save its markdown notes in a directory outside the repo, accessible later in the run. This lets later work focus on implementation rather than exploration.

5. Stay in the current worktree. Before editing, record the starting SHA, branch and initial status including untracked files. For dirty files you will edit, save a private baseline outside the checkout to distinguish pre-existing changes. Before changing existing behavior, save the steps and sanitized inputs. Keep baseline evidence outside the checkout. For UI changes, capture full-page screenshots at affected viewport sizes with realistic data and note how to reproduce each state. Add a short recording for interactions. Save actual output for nonvisual work.

   Consider the combined effect of all tickets on each existing screen. If the feature materially changes its workflow, actions, information density, or layout, call the Skill tool with `frontend-design` before implementing that screen. Make a fresh assessment of the whole screen against the baseline. Record the primary task, what stays visible, and what to regroup or disclose on demand. Use that decision across tickets and revisit it if later work changes the assumptions.

6. Land every ticket in this worktree. This step is done when every ticket has landed.

   Implement each ticket on the **frontier** in sequence, still in this worktree. For each ticket: call the Skill tool with `tdd`; commit here. When a ticket lands, take the next unblocked ticket.

7. Once all tickets are complete, call the Skill tool with `code-review` for the whole local task in this worktree. Pass the starting SHA, initial dirty state, spec, tickets and all task paths including uncommitted edits. This step is done when the two-axis report sits under `## Standards` and `## Spec` in the user-visible transcript.

8. One **implementer subagent** then fixes confirmed defects and violations from that report in this same worktree. Keep optional suggestions separate. Tell it to call the Skill tool with `principle-fix-root-causes` before fixing a finding.

9. Run Bugbot (Cursor Provider Grok 4.6 high) subagent on the commits in this worktree. Fix confirmed issues raised by the bugbot review in a single **implementer subagent**, still in this worktree, with the same `principle-fix-root-causes` instruction.

10. For Changesets repositories call the Skill tool with `prepare-changeset` covering all tickets and review fixes. Use patch by default and minor for breaking changes unless the repository or user specifies otherwise.

11. Run the project’s final tests after all review fixes. Call the Skill tool with `prove-it` for the integrated change across all tickets. Pass the baseline and test results. Correct failures and repeat the affected checks.

12. Resolve tickets according to the tracker. Call the Skill tool with `open-pr` from this worktree on the current branch.

For PR delivery, pass the task scope, prepared Changeset result, final checks, proof and any pending attachments. Link the spec and tickets for closure where applicable. Verify delivery before reporting completion.
