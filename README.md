# Skills For Real Engineers

This is a personal fork of [Matt Pocock's skills repo](https://github.com/mattpocock/skills). I'm adapting it for my own use — with support for Cursor and Linear, plus a few changes and preferences that match how I work.

The original is Matt's agent skills for real engineering — not vibe coding.

Developing real applications is hard. Approaches like GSD, BMAD, and Spec-Kit try to help by owning the process. But while doing so, they take away your control and make bugs in the process hard to resolve.

These skills are designed to be small, easy to adapt, and composable. They work with any model. They're based on decades of engineering experience. Hack around with them. Make them your own. Enjoy.

## Installation (30-second setup)

Install from this GitHub repo with the [`skills`](https://www.npmjs.com/package/skills) installer. It copies editable skill files into your project and lets you pick which coding agents to install them on — Cursor, Claude Code, Codex, and others.

### 1. Get the skills

```bash
npx skills@latest add https://github.com/michalkow/skills
```

Pick the skills you want, and which agents to install them on. **The installer lets you choose which skills to take — make sure `setup-michalkow-skills` is one of them.**

The skills land as ordinary files you own and can edit. Nothing updates behind your back; pull the latest from this repo when you want them with `npx skills update`.

### 2. Run `/setup-michalkow-skills`

In your agent, run it once per repo. It will:

- Ask you which issue tracker you want to use (GitHub, Linear, or local files)
- Ask you what labels you apply to tickets when you triage them (`/triage` uses labels)
- Ask you where you want to save any docs we create

### 3. Bam - you're ready to go.

## Why These Skills Exist

I built these skills as a way to fix common failure modes I see with Claude Code, Codex, and other coding agents.

### #1: The Agent Didn't Do What I Want

> "No-one knows exactly what they want"
>
> David Thomas & Andrew Hunt, [The Pragmatic Programmer](https://www.amazon.co.uk/Pragmatic-Programmer-Anniversary-Journey-Mastery/dp/B0833F1T3V)

**The Problem**. The most common failure mode in software development is misalignment. You think the dev knows what you want. Then you see what they've built - and you realize it didn't understand you at all.

This is just the same in the AI age. There is a communication gap between you and the agent. The fix for this is a **grilling session** - getting the agent to ask you detailed questions about what you're building.

**The Fix** is to use:

- [`/grill-me`](./skills/productivity/grill-me/SKILL.md) - for non-code uses
- [`/grill-with-docs`](./skills/engineering/grill-with-docs/SKILL.md) - same as [`/grill-me`](./skills/productivity/grill-me/SKILL.md), but adds more goodies (see below)

When you already know the change and only want the gaps checked:

- [`/asking`](./skills/productivity/asking/SKILL.md) - no repo
- [`/asking-with-docs`](./skills/engineering/asking-with-docs/SKILL.md) - check the repo and record decisions, then continue only when requested

Grill when the idea is still fuzzy. These are the skills that align you with the agent before the change starts.

### #2: The Agent Is Way Too Verbose

> With a ubiquitous language, conversations among developers and expressions of the code are all derived from the same domain model.
>
> Eric Evans, [Domain-Driven-Design](https://www.amazon.co.uk/Domain-Driven-Design-Tackling-Complexity-Software/dp/0321125215)

**The Problem**: At the start of a project, devs and the people they're building the software for (the domain experts) are usually speaking different languages.

I felt the same tension with my agents. Agents are usually dropped into a project and asked to figure out the jargon as they go. So they use 20 words where 1 will do.

**The Fix** for this is a shared language. It's a document that helps agents decode the jargon used in the project.

<details>
<summary>
Example
</summary>

Here's an example [glossary](https://github.com/mattpocock/course-video-manager/blob/076a5a7a182db0fe1e62971dd7a68bcadf010f1c/CONTEXT.md) (still named `CONTEXT.md` at that pinned commit, from before the skills renamed the convention), from my `course-video-manager` repo. Which one is easier to read?

- **BEFORE**: "There's a problem when a lesson inside a section of a course is made 'real' (i.e. given a spot in the file system)"
- **AFTER**: "There's a problem with the materialization cascade"

This concision pays off session after session.

</details>

This is built into [`/grill-with-docs`](./skills/engineering/grill-with-docs/SKILL.md). It's a grilling session, but that helps you build a shared language with the AI, and document hard-to-explain decisions in ADR's.

It's hard to explain how powerful this is. It might be the single coolest technique in this repo. Try it, and see.

> [!TIP]
> A shared language has many other benefits than reducing verbosity:
>
> - **Variables, functions and files are named consistently**, using the shared language
> - As a result, the **codebase is easier to navigate** for the agent
> - The agent also **spends fewer tokens on thinking**, because it has access to a more concise language

### #3: The Code Doesn't Work

> "Always take small, deliberate steps. The rate of feedback is your speed limit. Never take on a task that’s too big."
>
> David Thomas & Andrew Hunt, [The Pragmatic Programmer](https://www.amazon.co.uk/Pragmatic-Programmer-Anniversary-Journey-Mastery/dp/B0833F1T3V)

**The Problem**: Let's say that you and the agent are aligned on what to build. What happens when the agent _still_ produces crap?

It's time to look at your feedback loops. Without feedback on how the code it produces actually runs, the agent will be flying blind.

**The Fix**: You need the usual tranche of feedback loops: static types, browser access, and automated tests.

For automated tests, a red-green-refactor loop is critical. This is where the agent writes a failing test first, then fixes the test. This helps give the agent a consistent level of feedback that results in far better code.

I've built a **[`/tdd`](./skills/engineering/tdd/SKILL.md) skill** you can slot into any project. It encourages red-green-refactor and gives the agent plenty of guidance on what makes good and bad tests.

For debugging, I've also built a **[`/diagnosing-bugs`](./skills/engineering/diagnosing-bugs/SKILL.md)** skill that wraps best debugging practices into a disciplined loop, gated phase by phase.

Once a project has a surface worth driving as a user — a UI, a CLI, a service — [`/create-verification-skill`](./skills/engineering/create-verification-skill/SKILL.md) generates a project-local skill that launches the real app, exercises a feature the way a user would, and captures evidence. [`/maintain-verification-skill`](./skills/engineering/maintain-verification-skill/SKILL.md) keeps that feature map honest as the app changes.

### #4: We Built A Ball Of Mud

> "Invest in the design of the system _every day_."
>
> Kent Beck, [Extreme Programming Explained](https://www.amazon.co.uk/Extreme-Programming-Explained-Embrace-Change/dp/0321278658)

> "The best modules are deep. They allow a lot of functionality to be accessed through a simple interface."
>
> John Ousterhout, [A Philosophy Of Software Design](https://www.amazon.co.uk/Philosophy-Software-Design-2nd/dp/173210221X)

**The Problem**: Most apps built with agents are complex and hard to change. Because agents can radically speed up coding, they also accelerate software entropy. Codebases get more complex at an unprecedented rate.

**The Fix** for this is a radical new approach to AI-powered development: caring about the design of the code.

This is built in to every layer of these skills:

- [`/to-spec`](./skills/engineering/to-spec/SKILL.md) quizzes you about which modules you're touching before creating a spec

And crucially, [`/improve-codebase-architecture`](./skills/engineering/improve-codebase-architecture/SKILL.md) surveys a codebase for deepening opportunities and hands you the candidates. I recommend running it on your codebase once every few days. It is a survey, not a rescue: on a genuinely old codebase it will find real candidates, but it won't untangle the mud for you.

### Summary

Software engineering fundamentals matter more than ever. These skills are my best effort at condensing these fundamentals into repeatable practices, to help you ship the best apps of your career. Enjoy.

## Reference

These split on one axis — who can invoke them. **User-invoked** skills are reachable only when you type them (e.g. `/grill-me`); their job is to orchestrate. **Model-invoked** skills can be invoked by you _or_ reached for automatically by the agent when the task fits; they hold the reusable discipline. A user-invoked skill may invoke model-invoked skills, but never another user-invoked one.

### Engineering

Skills I use daily for code work.

**User-invoked**

- **[ask-michal](./skills/engineering/ask-michal/SKILL.md)** — Ask which skill or flow fits your situation. A router over the user-invoked skills in this repo.
- **[grill-with-docs](./skills/engineering/grill-with-docs/SKILL.md)** — Grilling session that also builds your project's domain model, sharpening terminology and updating `GLOSSARY.md` and ADRs inline.
- **[asking-with-docs](./skills/engineering/asking-with-docs/SKILL.md)** — Check a change against the repo, record decisions and stop unless you requested a next step.
- **[triage](./skills/engineering/triage/SKILL.md)** — Move issues through a state machine of triage roles.
- **[improve-codebase-architecture](./skills/engineering/improve-codebase-architecture/SKILL.md)** — Scan a codebase for deepening opportunities, present them as a visual HTML report, then grill through whichever one you pick.
- **[setup-michalkow-skills](./skills/engineering/setup-michalkow-skills/SKILL.md)** — Configure this repo for the engineering skills (issue tracker, triage labels, domain doc layout). Run once per repo before using the other engineering skills.
- **[to-spec](./skills/engineering/to-spec/SKILL.md)** — Turn the current conversation into a spec and publish it to the issue tracker. No interview — just synthesizes what you've already discussed.
- **[docs-first](./skills/engineering/docs-first/SKILL.md)** — Write the finished customer-facing guides and API reference for a future feature, as if the spec already shipped, without changing application code.
- **[to-tickets](./skills/engineering/to-tickets/SKILL.md)** — Break any plan, spec, or conversation into a set of tracer-bullet tickets, each declaring its blocking edges — written as text in a local file, or as native blocking links on a real tracker.
- **[implement](./skills/engineering/implement/SKILL.md)** — Build the work described by a spec or set of tickets, driving `/tdd` at public test seams and running `/code-review` and `/prove-it` before committing.
- **[implement-pr](./skills/engineering/implement-pr/SKILL.md)** — Build from a brief or tickets, reassess affected screens, verify the result and open a pull request.
- **[spec-to-feature](./skills/engineering/spec-to-feature/SKILL.md)** — Turn a conversation into a spec and linked tickets, implement them in the current worktree and open a pull request.
- **[fix-pr](./skills/engineering/fix-pr/SKILL.md)** — Diagnose a bug, optionally using PostHog traces, then verify the fix and open a PR.
- **[fix-posthog-issue](./skills/engineering/fix-posthog-issue/SKILL.md)** — Fix an error PostHog filed as a GitHub issue: find the environment and root cause, open a ready PR into `main`, or a hotfix into `production` for a severe production error, and merge that hotfix when it passes every gate.
- **[implement-spec](./skills/engineering/implement-spec/SKILL.md)** — Implement a whole spec on one integration branch. Works the tickets as a task graph sequentially on a single checkout, then runs `/code-review` and `/prove-it`.
- **[wayfinder](./skills/engineering/wayfinder/SKILL.md)** — Plan a huge chunk of work, more than one agent session can hold, as a shared map of decision tickets on the issue tracker — resolve them one at a time until the way to the destination is clear.
- **[retro](./skills/engineering/retro/SKILL.md)** — Suggest improvements to the coding agent's environment (navigation, automated checks, coding standards, steering files, tooling) after a session, most severe first.
- **[app-deploy](./skills/engineering/app-deploy/SKILL.md)** — Deploy one Fly environment with `pnpm app:release`, repair recoverable failures and verify health. Defaults to Development. Use `/app-deploy production` for the current Production branch alone.
- **[app-deploy-full](./skills/engineering/app-deploy-full/SKILL.md)** — Run `pnpm app:release:full` from Development through Production, repairing failures and resuming the release. Each promotion waits for health. Versions stay unchanged.
- **[push-to-production](./skills/engineering/push-to-production/SKILL.md)** — Run `changeset version` from the repo's dev dependency, merge that onto `main`, then merge a release pull request from `main` into `production`, watch the GitHub Actions deploy, and confirm with `fly` that the production app is healthy.
- **[drizzle-migrate](./skills/engineering/drizzle-migrate/SKILL.md)** — Generate and apply migrations only under local project rules on a verified database target.
- **[stktk-upgrade](./skills/engineering/stktk-upgrade/SKILL.md)** — Switch to Node 14.18.2, source `bin/mac.sh`, commit any uncommitted work, `lerna publish` at patch on every package (minor when named), then source `bin/upgrade.sh`.
- **[m5kdev-update](./skills/engineering/m5kdev-update/SKILL.md)** — Upgrade an enrolled app, recover interrupted work and verify the original version jump.
- **[m5kdev-setup-project](./skills/engineering/m5kdev-setup-project/SKILL.md)** — Study the code, then grill the user on why the project exists and write `PROJECT.md`, the north star that agents check their work against.
- **[create-verification-skill](./skills/engineering/create-verification-skill/SKILL.md)** — Generate a project-local verification skill that launches the app, drives a feature the way a user would, and captures evidence.
- **[maintain-verification-skill](./skills/engineering/maintain-verification-skill/SKILL.md)** — Keep a project's verification skill and feature map honest as the app changes: source coverage, a live pass, at most one PR of proven corrections.
- **[council](./skills/engineering/council/SKILL.md)** — Three flagship models from three providers review the work, iterating until they agree — without letting scope creep.
- **[research-council](./skills/engineering/research-council/SKILL.md)** — Three models independently research a topic via web search; the coordinator synthesises one cited Markdown file into `docs/`.
- **[changeset-add](./skills/engineering/changeset-add/SKILL.md)** — Prepare a pending Changeset for this thread or range using project rules. Leave it uncommitted.
- **[delete-comment](./skills/engineering/delete-comment/SKILL.md)** — Classify every code comment: delete tautologies and stale notes, file an issue for each excuse, move decision records into ADRs, then keep new comments out with a ratchet and estimate the lines that go.

**Model-invoked**

- **[m5kdev-setup-documentation](./skills/engineering/m5kdev-setup-documentation/SKILL.md)** — Bootstrap user-facing product guides from the repo, align with the user, and recommend bottom FAQs with real error codes and self-service recovery.
- **[prototype](./skills/engineering/prototype/SKILL.md)** — Build a throwaway prototype to answer a design question — a single shareable HTML file for state/logic questions, or several radically different UI variations toggleable from one route.
- **[frontend-design](./skills/engineering/frontend-design/SKILL.md)** — Design distinctive pages and organize dense application screens around the user’s primary task.
- **[diagnosing-bugs](./skills/engineering/diagnosing-bugs/SKILL.md)** — Disciplined diagnosis loop for hard bugs and performance regressions: build a feedback loop that goes red on this bug → minimise → hypothesise → instrument → fix → regression-test.
- **[analyze-video](./skills/engineering/analyze-video/SKILL.md)** — Match recorded app feedback to timestamped frames and propose how to make and verify each change.
- **[research-feature](./skills/engineering/research-feature/SKILL.md)** — Compare open-source implementations and competitor workflows before deciding how to build a feature.
- **[research](./skills/engineering/research/SKILL.md)** — Investigate a question against high-trust primary sources and capture the findings as a cited Markdown file in the repo, run as a background agent.
- **[tdd](./skills/engineering/tdd/SKILL.md)** — Test-driven development with a red-green-refactor loop. Builds features or fixes bugs one vertical slice at a time.
- **[domain-modeling](./skills/engineering/domain-modeling/SKILL.md)** — Actively build and sharpen a project's domain model — challenge terms against the glossary, stress-test with edge-case scenarios, and update `GLOSSARY.md` and ADRs inline.
- **[codebase-design](./skills/engineering/codebase-design/SKILL.md)** — Shared discipline and vocabulary for designing deep modules: a lot of behaviour behind a small interface, placed at a clean seam, testable through that interface.
- **[code-review](./skills/engineering/code-review/SKILL.md)** — Review a PR, branch or complete local task, including new files, against standards and the brief.
- **[prove-it](./skills/engineering/prove-it/SKILL.md)** — Verify a feature or fix after testing and collect screenshots, recordings or execution results for review.
- **[investigate-traces](./skills/engineering/investigate-traces/SKILL.md)** — Trace an error, delay or missing step in PostHog with read-only access.
- **[prepare-changeset](./skills/engineering/prepare-changeset/SKILL.md)** — Reuse or prepare pending entries under the project’s release policy.
- **[open-pr](./skills/engineering/open-pr/SKILL.md)** — Publish existing work to a new or matching PR and verify the remote diff.
- **[pr](./skills/engineering/pr/SKILL.md)** — The shape a pull request body should take: a summary as the smallest visual that makes the change clear, evidence from `/prove-it`, and a merge-danger call (one-way or two-way door, plus blast radius).
- **[resolving-merge-conflicts](./skills/engineering/resolving-merge-conflicts/SKILL.md)** — Work through an in-progress git merge or rebase conflict hunk by hunk, resolving by intent traced to each side's primary source, then finish the operation — never `--abort`.
- **[wizard](./skills/engineering/wizard/SKILL.md)** — Generate an interactive bash wizard that walks a human through steps only they can perform: provisioning infrastructure, setting up credentials or CI secrets, walking an unfamiliar third-party dashboard, or running a one-off migration or cutover.

### Productivity

General workflow tools, not code-specific.

**User-invoked**

- **[grill-me](./skills/productivity/grill-me/SKILL.md)** — Get relentlessly interviewed about a plan or design until every branch of the design tree is resolved.
- **[handoff](./skills/productivity/handoff/SKILL.md)** — Compact the current conversation into a handoff document so another agent can continue the work.
- **[teach](./skills/productivity/teach/SKILL.md)** — Teach the user a new skill or concept over multiple sessions, using the current directory as a stateful teaching workspace.
- **[to-questionnaire](./skills/productivity/to-questionnaire/SKILL.md)** — Turn a decision you can't answer alone into a Markdown questionnaire for the one person who can — filled in async, or together over a meeting. It grills you about the send (who it's for, what you need back), not the subject.
- **[wait-what](./skills/productivity/wait-what/SKILL.md)** — Fire this the moment a message doesn't land. The agent re-pitches it with the context you're missing, in plain English, using your `GLOSSARY.md` vocabulary.

**Model-invoked**

- **[grilling](./skills/productivity/grilling/SKILL.md)** — Interview the user relentlessly about a plan, decision, or idea until every branch of the design tree is resolved. The reusable interview primitive behind `grill-me`, `grill-with-docs`, `triage`, `wayfinder` and `improve-codebase-architecture`.
- **[asking](./skills/productivity/asking/SKILL.md)** — Understand a change quickly and ask only where the outcome is vague, inconsistent, or contradicts the docs, code, or ADRs. The short pass behind `asking-with-docs`.
- **[writing-for-agents](./skills/productivity/writing-for-agents/SKILL.md)** — Writing documents for agents: skills, AGENTS.md/CLAUDE.md, and any doc an agent reaches by a pointer.
