## What it does

`implement-spec` takes a [spec](https://michalkow.github.io/skills/dictionary/spec) and its [tickets](https://michalkow.github.io/skills/dictionary/ticket) and lands the whole thing in one run on a single **integration branch**. It reads the tickets as a **task graph**, not a list. Blocking edges decide what can start, so at any moment there is a **frontier** of tickets whose blockers have all landed.

It always works a **single checkout**: this [agent](https://michalkow.github.io/skills/dictionary/agent) implements the frontier sequentially on the integration branch, one ticket at a time. The graph's shape still sets what can start; only one ticket is built at once. The run closes with [code-review](https://michalkow.github.io/skills/code-review) and the tickets resolved the tracker's way.

## When to reach for it

You invoke this by typing `/implement-spec` — the agent won't reach for it on its own.

| Your situation | Reach for |
| --- | --- |
| A spec, split into tickets with blocking edges, that you want landed in one run | `/implement-spec` |
| One ticket at a time, in your own [context window](https://michalkow.github.io/skills/dictionary/context-window), [clearing](https://michalkow.github.io/skills/dictionary/clearing) between tickets | [implement](https://michalkow.github.io/skills/implement) |
| One ticket at a time, opened as a pull request | [implement-pr](https://michalkow.github.io/skills/implement-pr) |
| A spec that isn't split into tickets yet | [to-tickets](https://michalkow.github.io/skills/to-tickets) first |
| A small piece of work with no real graph to it | [implement](https://michalkow.github.io/skills/implement) directly |

## Prerequisites

- **An issue tracker.** The skill reads the tickets from, and resolves them on, the tracker [setup-michalkow-skills](https://michalkow.github.io/skills/setup-michalkow-skills) configured. If none has been configured, it stops and tells you to run that first rather than guessing.
- **Tickets with blocking edges**, as [to-tickets](https://michalkow.github.io/skills/to-tickets) writes them. Without edges the graph is flat and every ticket is unblocked from the start.

## The integration branch

Everything lands on one branch. This agent works the **frontier** sequentially on a **single checkout**, each ticket built with [tdd](https://michalkow.github.io/skills/tdd). When a ticket lands, the next unblocked ticket starts.

[prepare-changeset](https://michalkow.github.io/skills/prepare-changeset) checks release metadata across the full change. When publication is in scope, [open-pr](https://michalkow.github.io/skills/open-pr) verifies delivery. After review fixes and the final tests, [prove-it](https://michalkow.github.io/skills/prove-it) checks the integrated feature. If your tracker closes work through PRs or you ask for one, the run then opens or updates a draft with that evidence and checks it before marking it ready. Otherwise it reports the evidence locally and resolves tickets through your tracker.

Exploration and fix [subagents](https://michalkow.github.io/skills/dictionary/subagent) talk to the orchestrator through [context pointers](https://michalkow.github.io/skills/dictionary/context-pointer) (the spec, the ticket, shared exploration notes, earlier commits) rather than pasted summaries, which keeps each subagent's prompt small and the orchestrator's window free for the graph.

## Common questions

**How is this different from running `/implement` on each ticket myself?**

This is the question the skill exists to answer. Before it shipped, people kept building their own versions, and one user described the itch exactly: they wanted "subagents implement the tickets" instead of having "to individually create new session and tell them to implement a ticket one by one, when a spec may contain over 5 tickets." With `implement` you are the dispatcher: one [session](https://michalkow.github.io/skills/dictionary/session) per ticket, clearing in between, and keeping track yourself of which tickets are unblocked. `implement-spec` hands that job to one orchestrating session. The price is that you no longer read each ticket's work as it lands; you review the integration branch at the end. To start a run, clear the context and type `/implement-spec` with a pointer to the spec (an issue number or a file path). For a small change with no real graph, skip it and use `implement` directly.

**Why doesn't it run tickets in parallel?**

It always uses a **single checkout**. Tickets on the **frontier** land one after another on the integration branch. The graph still decides which ticket can start; only one is built at a time.

**Does it need GitHub? I want it to stop at the branch.**

No. The goal is the integration branch. A PR opens only when the configured tracker closes work through PRs or you ask for one, so on a local markdown tracker the run ends with every ticket resolved and the work merged on the branch.

**Its review and fix loop ran for hours, or kept "fixing" tickets that hadn't been built yet.**

Both come from `code-review` running outside the one slot the skill gives it. It compares the code against the whole spec, so it only makes sense once every ticket has landed; run it mid-run and every unbuilt ticket reads as a failure, the agent sets about building it, and that triggers another review. At the end, the skill runs `code-review` once. That review is done when the two-axis report is in the transcript; one fix subagent then takes every finding. It doesn't yet say when to stop after that fix. One user reported a five-ticket feature where "the review and fix loop took roughly four hours". If you see a second broad review start, tell it to run focused checks for the fixed findings and stop. Expect that first review to find real problems: the run's output is a draft that the review finishes, not something to ship on its own.

**The code-review ran but I never saw the Standards / Spec report.**

Review is done when the two-axis report sits under `## Standards` and `## Spec` in the transcript you are reading. The fixer starts after that, from the report already on screen.

**Does it drive tdd like implement does?**

Yes. Each ticket is built with `tdd`. Name the seams in the spec or tickets to pin them. Otherwise `tdd` selects the most reasonable existing public boundary and proceeds without asking for approval, as it does in an `implement` session.

**Blocked tickets never start, even after their blocker has merged.**

A known rough edge on GitHub. The tracker's blocked-by count only drops when a blocker *closes*, and tickets typically close when the PR merges, which is the end of the run. The tracker is the right source for the starting graph but a stale one mid-run. Tell the orchestrator to track which tickets have merged into the integration branch itself and compute the frontier from that.

**Does this replace an AFK script?**

No. `implement-spec` puts an agent in charge of orchestration inside one [harness](https://michalkow.github.io/skills/dictionary/harness) session, which needs no infrastructure and lets you watch and steer. For work that is truly [AFK](https://michalkow.github.io/skills/dictionary/afk), a deterministic loop ([Sandcastle](https://github.com/mattpocock/sandcastle), a shell script, a CI job) is faster, cheaper, and more reliable, because no part of the orchestration can wander off.

## It's working if

- Tickets land one after another on the integration branch, in frontier order.
- A ticket starts as soon as its last blocker lands on the integration branch, not when the whole run ends.
- Every ticket's trace shows `tdd` running, with a failing test before the code.
- The two-axis report appears under `## Standards` and `## Spec` before any fix subagent starts.
- The run ends on one branch with every ticket resolved, and a PR only if your tracker wanted one.

## Where it fits

`implement-spec` is the build step of the main chain, as the whole-graph alternative to running [implement](https://michalkow.github.io/skills/implement) once per ticket:

```txt
grill-with-docs → to-spec → to-tickets → implement-spec → retro
```

Its neighbours are [to-tickets](https://michalkow.github.io/skills/to-tickets), which declares the blocking edges it reads as a task graph, and [code-review](https://michalkow.github.io/skills/code-review), which it runs over the integration branch before closing out. [ask-michal](https://michalkow.github.io/skills/ask-michal) is the router over the whole set when you are not sure which flow you are in.
