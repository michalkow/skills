---
name: ask-michal
description: Ask which skill or flow fits your situation. A router over the skills in this repo.
disable-model-invocation: true
---

# Ask Michal

You don't remember every skill, so ask.

A **flow** is a path through the skills. Most paths run along one **main flow**, and two **on-ramps** merge onto it. Everything else is standalone, or a vocabulary layer that runs underneath.

## The main flow: idea → ship

The route most work travels. You have an idea and want it built.

1. **Branch — how clear is the change already?**
   - **Still fuzzy** → **`/grill-with-docs`**. Relentless interview until every branch of the design tree is visited. Stateful: it keeps what it learns in `GLOSSARY.md` and ADRs. (No working directory? **`/grill-me`** — see Standalone. Both run `/grilling`.)
   - **Already clear** → **`/asking-with-docs`**. Read the request, check it against the docs, the code, and the ADRs, and ask only where the outcome is vague, inconsistent, or contradicts those sources. One round, a short restatement, and a glossary term or ADR only when one actually settles — then it **stops**. It does not implement. (No working directory? **`/asking`**.)
2. **Branch — can you settle every question in conversation?** If a question needs a runnable answer (state, business logic, a UI you have to see), detour through a prototype, bridged by **`/handoff`** in both directions (a prototype lives in its own directory, which is exactly what `/handoff` is for — see Phase boundaries):
   - **`/handoff`** out, then open a fresh session against that file,
   - **`/prototype`** to answer the question with throwaway code,
   - **`/handoff`** back what you learned, and reference it from the original idea thread.
3. **Branch — is this a multi-session build?**

   When the customer-facing docs should exist before any code, type **`/docs-first`** on this thread first. It writes the **as-shipped** guides and API reference from the spec you point at, or from the decisions already here, at the same depth as the product's current help, and it does not change application code. Guides for behavior the app already has stay with the project's documentation rules, or **`/m5kdev-setup-documentation`** for the first set.

   - **Yes** → **`/to-spec`** (turn the thread into a spec), then **`/to-tickets`** to split it into tracer-bullet tickets, each declaring its **blocking edges**. Then work the tickets one of these ways:
     - **`/implement`** per ticket, **`/clear`ing context between each one**. On a local tracker that's one file per ticket under `.scratch/<feature>/issues/`, worked blockers-first by hand; on a real tracker the edges become native blocking links, so any ticket whose blockers are done can be grabbed. Each ticket is self-contained, so the last one's context is disposable. Reach for **`/implement-pr`** instead when that ticket should go up as a pull request: the same build, then it opens the PR (calling **`/pr`** for the body).
     - **`/implement-spec`** for the whole spec in one run. It reads the tickets as a **task graph** and lands everything on one **integration branch**. It works the ready **frontier** sequentially on a **single checkout**. Reach for it when you'd rather orchestrate the build than drive each ticket yourself.
   - **No** → **`/implement`** right here, in the same context window — or **`/implement-pr`** if it should go up as a pull request.

   Either way, the code gets built by driving **`/tdd`** — one red-green slice at a time — and closes out with **`/code-review`**, a two-axis review (Standards + Spec) of the diff. `/implement` and `/implement-pr` run both per ticket; `/implement-spec` drives `/tdd` per ticket and one `/code-review` over the integration branch. Reach for **`/tdd`** on its own when you just want to build a concrete behaviour test-first without a full spec, and **`/code-review`** on its own whenever you want to review a branch or PR against a fixed point.

   When you want a harder review than that — three flagship models from three providers, iterating until they agree — type **`/council`**. It is user-invoked and expensive; `/code-review` stays the default close-out. Known issues get fixed *before* the first round, and the coordinator fights scope creep across later ones.

   When the work goes up as a pull request, **`/implement-pr`** is the build that opens one. **`/fix-pr`** is the same close-out for a described problem rather than a ticket: no spec, no `/tdd`, then it opens the PR (calling **`/pr`** for the body). **`/pr`** is the body format both use: the smallest visual that shows the change, before/after evidence that it works, and a one-way or two-way door call. `/pr` is model-invoked, so the agent also reaches for it whenever it writes a PR outside those skills. When a consumer of a versioned package would notice the change, type **`/changeset-add`** first so the PR can carry a pending Changeset — it writes the file and stops; you run `changeset version` later.

4. **`/retro`** closes the loop. After a build, and especially one that went sideways, it looks back over the session and suggests changes to the agent's **environment**, not the code: navigation pointers, automated checks, the coding standards `/code-review` enforces, steering files, tooling. Mechanical mistakes become deterministic checks; judgement calls become coding standards. The next build then starts from a better environment.

### Context hygiene

Keep steps 1–3 in **one unbroken context window** — don't compact or clear until after `/to-tickets` — so the grilling, spec, and tickets all build on the same thinking. Each `/implement` or `/implement-pr` then starts fresh, working from the ticket. Run `/retro` in the session it's looking back on, before you clear; after clearing, point it at that session's log instead.

The limit on this is the **[smart zone](https://michalkow.github.io/skills/dictionary/smart-zone)**: the window (~150k tokens on state-of-the-art models) within which the model still reasons sharply. If a session approaches it before `/to-tickets`, don't push on degraded — `/compact` at the nearest phase boundary and carry on (see Phase boundaries).

## On-ramps

A starting situation that generates work, then merges onto the main flow.

- **Bugs and requests piling up** → **`/triage`**. It moves issues through triage roles and produces agent-ready issues, which **`/implement`** later picks up.

  Triage is only for issues **you didn't create** — bug reports, incoming feature requests, anything that arrives raw. Tickets that `/to-tickets` produced are already agent-ready, so **don't triage them**.

- **Something's broken** → three skills, by how much you already know and where the report came from.

  - The problem is already described and you want a fix that goes up as a pull request → **`/fix-pr`**. It is the fix analogue of `/implement-pr`: reproduce the problem, trace it to its **root cause**, fix it there with the smallest change, confirm it is gone, then review, commit, and open a PR (calling **`/pr`** for the body).
  - An error **PostHog** filed as a GitHub issue, handed over by a webhook → **`/fix-posthog-issue`**. It works out which environment the error came from, root-causes it, and opens a ready PR into `main`, or, for a **severe** production error, a hotfix PR into `production` plus a backport into `main`. A production error that isn't severe is fixed on `main` and ships with the next release. A hotfix that passes every safety gate gets merged and deployed by the agent itself; everything else waits at ready. Unattended by design, so typing it is the whole go-ahead.
  - The hard ones — a bug that resists a first glance, an intermittent flake, a regression that crept in between two known-good states → **`/diagnosing-bugs`**. It refuses to theorise until it has a **tight feedback loop** — one command that already goes red on *this* bug — then fixes with a regression test. Once the fix is in, run **`/retro`** in the same session to ask what would have prevented the bug; where the real finding is that there's no good seam to lock it down, that's a job for **`/improve-codebase-architecture`**.

- **A huge, foggy effort — a greenfield project or a huge feature build, too big for one session** → **`/wayfinder`**, the most cognitively demanding flow here. When the way from here to the destination isn't visible yet, it charts a **shared map** of **decision tickets** on the issue tracker and resolves them one at a time — producing **decisions, not deliverables** — until the fog is pushed back and the way is clear. Where **`/grill-with-docs`** sharpens an idea you can hold in one session, wayfinder is for the idea you can't — and it's slower and denser, so save it for exactly that, never a well-scoped feature.

  When the map clears, **it hands off, it doesn't build**: merge onto the main flow at **`/to-spec`**, which collapses the map's linked decisions into a buildable plan, then `/to-tickets` and `/implement` as usual. Looping the map straight into `/implement` skips that collapse and throws the linked detail away — go straight to `/implement` only when the effort turned out genuinely small.

## Codebase health

Not feature work — upkeep.

- **`/improve-codebase-architecture`** — run whenever you have a spare moment to keep the codebase good for agents to operate in. It surfaces **deepening opportunities**; picking one _generates an idea_ you can take into the main flow at `/grill-with-docs`. It's the survey that finds the candidates; **`/codebase-design`** (below) is the bench you design the chosen one on.
- **`/delete-comment`** — classify every code comment. A tautology or a stale note is deleted. An excuse is deleted and an issue is filed for the hack it was covering; the hack itself stays for that issue. A decision record moves into an ADR. A ratchet then lets this change leave comments behind without letting a new one in, and the run estimates the lines that go when the baseline hits zero. Reach for it when comments are restating the code or hiding hacks. It does not look for shallow modules — that is `/improve-codebase-architecture`.

## Vocabulary underneath

Two model-invoked references that run *beneath* the other skills — each the single source of truth for its vocabulary. Reach for them directly when the **words**, not the process, are the problem; or let the skills above pull them in.

- **`/domain-modeling`** — sharpen the project's *domain* language: challenge a fuzzy term, resolve an overloaded word ("account" doing three jobs), record a hard-to-reverse decision as an ADR. It's the active discipline `/grill-with-docs` drives throughout a session, and the paper trail `/asking-with-docs` writes only for a term or decision that actually settled.
- **`/codebase-design`** — the deep-module vocabulary (module, interface, depth, seam, adapter, leverage, locality) for designing a module's *shape*: a lot of behaviour behind a small interface at a clean seam. `/tdd` and `/improve-codebase-architecture` both speak it.

## Phase boundaries

A **phase** is a chunk of work inside a session — the grilling, the implementation, the QA. At the **boundary** between two of them you have five options, and picking between them is the fuzziest decision in this whole map:

- **Continue** — stay put. Costs nothing, loses nothing.
- **`/clear`** — empty the window, when nothing here matters to what's next.
- **`/handoff`** — write a portable markdown file. Narrow: only for a **new harness**, a **new directory**, a **colleague**, or forking a side task **mid-phase**. What it buys is portability.
- **Subagent** — send a tightly-scoped task to its own window and get a report back.
- **`/compact`** — compress this context and seed a fresh session with it. The **default**, at the bottom of the tree rather than the first reach.

Read [PHASE-BOUNDARIES.md](PHASE-BOUNDARIES.md) for the ordered tree — the five questions, the reasoning behind each branch, and why the primary-source cost makes **Continue** the one to rule out first. Make the decision **at** a boundary; mid-phase, continue or split the rest into subagents.

## Standalone

Off the main flow entirely.

- **`/grill-me`** — the same relentless interview as `/grill-with-docs`, but **stateless**: it saves nothing locally and builds no `GLOSSARY.md`. Reach for it when you are **not working in a working directory** and the idea is still fuzzy. If you are in a working directory and the idea is still fuzzy, use `/grill-with-docs` instead: same interview, plus a paper trail. If the change is already clear, use `/asking` or `/asking-with-docs`.
- **`/grilling`** — the interview primitive itself: rounds, the frontier, facts are the agent's job and decisions are yours. `/grill-me` and `/grill-with-docs` are the two named ways in, and `/triage`, `/wayfinder` and `/improve-codebase-architecture` all run it internally. Reach for it directly only when you want the full interview with no wrapper. For a short pass over a change you can already describe, `/asking` is the primitive.
- **`/asking`** — the short alignment primitive behind `/asking-with-docs`. Take the request as the brief, look up what the repo can answer, and ask one round covering only the gaps: a vague outcome, an inconsistency in what they said, or a contradiction with the docs, code, or ADRs. Push back once, naming the source, when the request looks like a mistake. Reach for it directly when there is no repo, or when you want the pass with nothing written down.
- **`/resolving-merge-conflicts`** — work an in-progress merge or rebase conflict hunk by hunk, resolving by **intent** traced to each side's primary source rather than by picking lines, then finish the operation. It never runs `--abort`. Standalone and off every flow: reach for it when you are already mid-conflict.
- **`/prototype`** — a small, throwaway program that answers one design question: does this state model feel right, or what should this UI look like. Throwaway is a constraint on how the code is written, not a promise to destroy it: the answer folds into the real code, and the prototype itself is kept as a **primary source** on a `prototype/<name>` branch out of main, pointed at from the implementation issue. It's the detour in step 2 of the main flow, but reach for it any time a design question is hard to settle on paper.
- **`/research`** — delegate reading legwork to a **background agent**: it investigates a question against **primary sources**, then leaves a cited Markdown file in the repo. Keep working while it reads. The file it produces is something to take *into* the main flow at `/grill-with-docs` — research feeds the thinking, it doesn't replace it. When you want three models to search the same topic independently and the current model to synthesise one file into `docs/`, that is **`/research-council`**, not this.
- **`/to-questionnaire`** — when the thing blocking you isn't in your head or the codebase but in **someone else's**, this writes them a questionnaire to fill in. It's the inverse of `/grill-me`: instead of interviewing you about the subject, it interviews you about the **send** — who it's going to, what you need back — and aims the questions at the gap. What comes back is material for `/grill-with-docs` or `/to-spec`.
- **`/wizard`** — for the steps only a **human** can take: provisioning infrastructure, setting up credentials or CI secrets, clicking through an unfamiliar third-party dashboard, running a one-off migration or cutover. It generates an interactive bash script that opens each URL, captures each value, and writes it into `.env` and GitHub secrets — so the procedure stops being something you re-explain to an agent every time. Model-invoked, so the agent reaches for it the moment it hits a wall only you can pass. If the agent could just do it itself, it should; this is for where a human is genuinely in the loop.
- **`/app-deploy`** — manual deploy of one environment. No argument deploys **development** from `main`. Passing `production` deploys Production from the `production` branch. It checks out that branch, pulls, runs `pnpm app:secrets:<environment>`, then `pnpm app:deploy:<environment>`, and confirms with `fly` that the app is **healthy**. A lint, type, or compile error is fixed and the failed command rerun. Missing secrets, auth, a migration, or a behavior change stops and is reported. Reach for it when that branch should go up by a deploy you run yourself. Development, then a merge of `main` into `production`, then a manual Production deploy, is `/app-deploy-full`. Promoting `main` through GitHub Actions is `/push-to-production`. Missing `fly`, or an app that was never created, is `/wizard`. An unhealthy app after deploy is `/diagnosing-bugs`.
- **`/app-deploy-full`** — call `/app-deploy` for **development** on `main` and wait until that app is **healthy**. Then merge `main` into `production` with a release pull request and a merge commit. Then check out `production` and call `/app-deploy production`. Reach for it when Development and Production should both go up by hand, and Production should be the `main` that just deployed. It does not version packages and it does not watch the GitHub Actions deploy. One environment only is `/app-deploy`. Versioning plus the Actions deploy is `/push-to-production`. A development failure leaves `production` unmerged.
- **`/push-to-production`** — in the current git worktree, bring the branch up to date with `main`, run `changeset version` from the repo's `@changesets/cli` dev dependency, and merge that onto `main` first. Then open the release pull request from `main` to `production` and merge it with a merge commit. That merge starts the GitHub Actions deploy. Watch that run until it finishes without errors, then use `fly` to confirm the production app is **healthy**. Reach for it when `main` should become what Production is running and CI deploys that branch. The release pull request is never from a feature branch. `/app-deploy production` is the manual deploy of the `production` branch; it does not promote `main` or migrate. A manual development deploy, then that merge, then `/app-deploy production`, is `/app-deploy-full`. A failed Action stops the skill; it does not redeploy. If the check comes back unhealthy, `/diagnosing-bugs` is the next move.
- **`/drizzle-migrate`** — generate then apply Drizzle migrations (`pnpm drizzle:generate` / `drizzle:migrate` in `apps/server`, or the same via `pnpm --filter` from the root). Typing it is the go-ahead. If migrate fails, it patches the unapplied SQL; an **irreversible** patch waits. Reach for it when schema changes need to land in the database. A dashboard, credential, or cutover only you can perform is `/wizard`. A migrate that failed because the database is unreachable or the app is broken is `/diagnosing-bugs`, not more SQL.
- **`/stktk-upgrade`** — ship a new version of the stktk app: `nvm use 14.18.2`, `. ./bin/mac.sh`, commit if dirty, `npm run publish` at **patch** on every package (`minor` when the invocation names it), then `. ./bin/upgrade.sh`. The **upgrade** is not done when publish exits 0; it is done when `upgrade.sh` succeeds. Reach for it when this working tree should be the live stktk version. Missing nvm, Node 14.18.2, or the `bin/` scripts: stop and name which. A failed publish does not run upgrade.
- **`/m5kdev-update`** — bring an enrolled app (`.m5kdev.json` at the root) forward to `m5kdev@latest`, or to a version named in the same message. The **jump** is done when the migration guides between the current template version and that target are applied, not when `create-m5kdev update` exits 0. Guides are read from `~/Projects/m5kdev/apps/docs`, or from GitHub when that checkout is missing. Reach for it when this app should move to a newer m5kdev. No `.m5kdev.json`, Node older than 24, or a dirty worktree: stop and name which. It does not enroll an app (`init` is separate) and it does not commit.
- **`/create-verification-skill`** — generate a project-local skill that launches the real app, drives a feature the way a user would, and captures evidence. You write it for the next agent, not a human. Reach for it when a project has no scripted way to prove UI, CLI, or service behaviour. Complementary to `/tdd`: tests lock behaviour at seams; this drives the running app. `/maintain-verification-skill` is the upkeep loop once the skill exists.
- **`/maintain-verification-skill`** — keep that generated skill and its feature map honest. Parallel source readers per feature, one live session driving every feature, at most one PR of proven corrections — or a clean/blocked report. Never edits product code. Reach for it when the app has changed and the map may have rotted. No verification skill yet: `/create-verification-skill` first.
- **`/council`** — three flagship models from three different providers review the same work, usually scored, iterating until they agree. Reach for it when `/code-review`'s two-axis pass is not enough and you want disagreement across providers. Unavailable members get reported, not substituted. Do not use it as the default close-out; that is still `/code-review`.
- **`/research-council`** — three models (Sol 5.3, Grok 4.6, Claude Opus 4.6 unless you name others) each web-search a topic and return a cited brief; the coordinator synthesises one Markdown file into `docs/`. Reach for it when `/research`'s single background agent is not enough and you want disagreement across models on the same question. It does not iterate until they agree — splits stay in the file. No topic: it asks.
- **`/changeset-add`** — write one pending Changeset for release-worthy behaviour in this thread (or a named git range). Default bump is patch; name minor or major to override. It does not run `changeset version`, does not touch CHANGELOG.md, and leaves the file uncommitted. Reach for it when a consumer of a versioned package would notice the change. Internal-only work, already-recorded behaviour, or packages Changesets ignores: it stops and says so.
- **`/wait-what`** — the corrective for a message that didn't land. Use it mid-conversation, inside any other skill, and the agent re-pitches what it just said with the context you were missing, in plain English, using the `GLOSSARY.md` vocabulary. It works after the fact; `/grill-with-docs` is the upfront cure, because a shared language agreed early is what stops the jargon arriving at all.
- **`/teach`** — learn a concept over multiple sessions, using the current directory as a stateful workspace.
- **`/writing-for-agents`** — reference for writing documents agents consume: skills, AGENTS.md, pointed-at docs.

## Protocols

Rigor protocols for runs where the easy path is to fool yourself. Each one is user-invoked. The model-invoked `principle-*` skills run underneath them, and under every flow above.

- **`/protocol-hillclimb`** — push one metric toward a target: a frozen harness, one change per iteration, keep or revert, every attempt logged in `decision.tsv`. A one-off bug or regression is `/diagnosing-bugs`.
- **`/protocol-eval`** — find out whether a skill, prompt, or `AGENTS.md` change actually changes agent behavior, with blinded candidates and a blinded judge on another model family.
- **`/protocol-visual-parity`** — migrate or match UI pixel for pixel, proven by image diff against a baseline nobody edits.
- **`/protocol-trace-forensics`** — you have a captured profile, trace, spindump, or heap snapshot. Load it into SQLite, narrow to the cause, and map it to source. Diagnosis only. The fix goes to `/diagnosing-bugs`.
- **`/protocol-autonomous-run`** — "run until done": a checkable exit condition first, then iterate without stopping, reverting what doesn't help.
- **`/protocol-session-pickup`** — the receiving side of `/handoff`: resume another agent's work from its handoff file, transcript, or branch without redoing what's done.

## Precondition

**`/setup-michalkow-skills`** — run before your first engineering flow to configure the issue tracker, triage labels, and doc layout the other skills assume. Custom issue trackers also work.

**`/m5kdev-setup-project`** — run once per project, before the first feature, and again when its purpose shifts. It reads the code, then grills you on the **why** (problem, users, outcome, non-goals, trade-offs), never the architecture, and writes `PROJECT.md`, the **north star**. A pointer in `AGENTS.md` makes every later agent check its work against it and flag anything that goes against it.

**`/m5kdev-setup-documentation`** — bootstrap the app's user-facing guides from behavior the app already has. It reads the repo and existing documentation rules, aligns with you on readers and scope, then writes the guides in the configured locales. It recommends bottom FAQs explaining real error codes, likely causes, and recovery users can try themselves. Later guide updates follow the project's existing maintenance rules.

**`/docs-first`** — write the finished customer-facing guides and API reference for a feature that is not implemented yet. It takes a spec you point at, or the decisions already in the thread, matches the product's existing help and API pages, and does not change application code. Reach for it when you want to read the as-shipped docs before the build. `/m5kdev-setup-documentation` is the other docs skill: behavior the app already has.
