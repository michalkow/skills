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

3. Create the integration branch. Before editing, record the starting SHA, branch and initial status including untracked files. For dirty files you will edit, save a private baseline outside the checkout to distinguish pre-existing changes. Before changing existing behavior, save the steps and sanitized inputs. Keep baseline evidence outside the checkout. Use a screenshot for layout, a short recording for interactions or actual output for nonvisual work.

4. Land every ticket on the integration branch. This step is done when every ticket has landed.

   On the integration branch, implement each ticket on the **frontier** in sequence. For each ticket: call the Skill tool with `tdd`; commit on this branch. When a ticket lands, take the next unblocked ticket.

5. Once all tickets are complete, call the Skill tool with `code-review` for the whole integration task. Pass the starting SHA, initial dirty state, spec, tickets and all task paths including uncommitted edits. This step is done when the two-axis report sits under `## Standards` and `## Spec` in the user-visible transcript.

6. One **implementer subagent** then fixes confirmed defects and violations from that report, leaving optional suggestions separate.

7. Run Bugbot (Cursor Provider Grok 4.6 high) subagent on the integration branch. Fix confirmed issues raised by the bugbot review in a single **implementer subagent**.

8. For Changesets repositories call the Skill tool with `prepare-changeset` covering all tickets and review fixes. Use patch by default and minor for breaking changes unless the repository or user specifies otherwise.

9. Run the project’s final tests after all review fixes. Call the Skill tool with `prove-it` for the integrated change across all tickets. Pass the baseline and test results. Correct failures and repeat the affected checks.

10. If the tracker closes work through PRs or the user requested one, call the Skill tool with `open-pr` on the integration branch. Otherwise commit remaining task changes including release metadata, resolve the tickets through the tracker and report the branch and evidence locally.

For PR delivery, pass the task scope, prepared Changeset result, final checks, proof and any pending attachments. Link the spec and tickets for closure where applicable. Verify delivery before reporting completion.

## Principles

- **Steps 6 and 7:** tell each implementer subagent to call the Skill tool with `principle-fix-root-causes` before fixing a finding.
