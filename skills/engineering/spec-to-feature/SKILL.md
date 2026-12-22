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

5. Stay in the current worktree. Before changing existing behavior, save the steps and sanitized inputs. Keep baseline evidence outside the checkout. Use a screenshot for layout, a short recording for interactions or actual output for nonvisual work.

6. Land every ticket in this worktree. This step is done when every ticket has landed.

   Implement each ticket on the **frontier** in sequence, still in this worktree. For each ticket: call the Skill tool with `tdd`; commit here. When a ticket lands, take the next unblocked ticket.

7. Once all tickets are complete, call the Skill tool with `code-review` on the commits in this worktree. This step is done when the two-axis report sits under `## Standards` and `## Spec` in the user-visible transcript.

8. One **implementer subagent** then fixes every finding from that report, in this same worktree. Tell it to call the Skill tool with `principle-fix-root-causes` before fixing a finding.

9. Run Bugbot (Cursor Provider Grok 4.6 high) subagent on the commits in this worktree. Fix all issues raised by the bugbot review in a single **implementer subagent**, still in this worktree, with the same `principle-fix-root-causes` instruction.

10. If this repo uses changeset, call the Skill tool with `changeset-add`, patch is the default, pass minor if introducing breaking changes.

11. Run the project’s final tests after all review fixes. Call the Skill tool with `prove-it` for the integrated change across all tickets. Pass the baseline and test results. Correct failures and repeat the affected checks.

12. Resolve tickets according to the tracker. Commit remaining task changes and push all commits from this worktree. Call the Skill tool with `pr` using the evidence. Create or update one draft PR from the current branch, linking the spec and tickets for closure where applicable.

13. Finish pending attachments and check the published evidence links. Verify the PR’s remote head matches local `HEAD` and no task-related changes remain outside the PR. Only then mark the PR ready and report completion.