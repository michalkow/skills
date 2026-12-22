---
name: implement-spec
description: "Implement the result of /to-spec and /to-tickets in code."
disable-model-invocation: true
---

You have been provided a spec. This spec should have tickets associated with it, describing how to implement the spec.

The issue tracker should have been provided to you. If not, tell the user to run `/setup-michalkow-skills`.

The goal is the entire spec implemented on a single **integration branch**, with every ticket resolved the way the issue tracker closes work.

The tickets are not a list of steps. They are a **task graph** with blocking relationships between them. This means there is always a **frontier** of tickets which are ready to be grabbed.

Communication to and from subagents should be sparse. Communicate primarily through **context pointers**: to the spec, tickets, research notes, and previous commits. Don't duplicate information already available via pointers.

## Checkout

Always **Single checkout**. Implement the **frontier** sequentially on the integration branch.

## Steps

1. Read the spec and tickets to understand the task graph.

2. (optional) Use an **exploration subagent** to conduct any exploration required by the tickets - relevant codebase files or external documentation. Ensure the exploration subagent can save files - it should save its markdown notes in a directory outside the repo, accessible later in the run. This lets later work focus on implementation rather than exploration.

3. Create the integration branch. Before changing existing behavior, save the steps and sanitized inputs. Keep baseline evidence outside the checkout. Use a screenshot for layout, a short recording for interactions or actual output for nonvisual work.

4. Land every ticket on the integration branch. This step is done when every ticket has landed.

   On the integration branch, implement each ticket on the **frontier** in sequence. For each ticket: call the Skill tool with `tdd`; commit on this branch. When a ticket lands, take the next unblocked ticket.

5. Once all tickets are complete, call the Skill tool with `code-review` on the integration branch. This step is done when the two-axis report sits under `## Standards` and `## Spec` in the user-visible transcript.

6. One **implementer subagent** then fixes every finding from that report.

7. Run Bugbot (Cursor Provider Grok 4.6 high) subagent on the integration branch. Fix all issues raised by the bugbot review in a single **implementer subagent**.

8. If this repo uses changeset, call the Skill tool with `changeset-add`.

9. Run the project’s final tests after all review fixes. Call the Skill tool with `prove-it` for the integrated change across all tickets. Pass the baseline and test results. Correct failures and repeat the affected checks.

10. Commit all remaining task changes on the integration branch. If the tracker closes work through PRs or the user requested one, push the integration branch. Call the Skill tool with `pr` using the evidence. Create or update a draft PR marked as closing the spec and tickets. Finish pending attachments, check the evidence links and confirm the remote head matches the verified commit before marking it ready. Otherwise resolve the tickets through the tracker and report the branch and evidence locally.

## Principles

- **Steps 6 and 7:** tell each implementer subagent to call the Skill tool with `principle-fix-root-causes` before fixing a finding.
