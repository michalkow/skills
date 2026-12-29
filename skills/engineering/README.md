# Engineering

Skills I use daily for code work.

## User-invoked

Reachable only when you type them (Claude Code: `disable-model-invocation: true`; Codex: `policy.allow_implicit_invocation: false` in `agents/openai.yaml`).

- **[ask-michal](./ask-michal/SKILL.md)** — Ask which skill or flow fits your situation. A router over the user-invoked skills in this repo.
- **[grill-with-docs](./grill-with-docs/SKILL.md)** — Grilling session that also builds your project's domain model, sharpening terminology and updating `GLOSSARY.md` and ADRs inline.
- **[asking-with-docs](./asking-with-docs/SKILL.md)** — Check a change against the repo, record decisions and stop unless you requested a next step.
- **[triage](./triage/SKILL.md)** — Move issues through a state machine of triage roles.
- **[improve-codebase-architecture](./improve-codebase-architecture/SKILL.md)** — Scan a codebase for deepening opportunities, present them as a visual HTML report, then grill through whichever one you pick.
- **[setup-michalkow-skills](./setup-michalkow-skills/SKILL.md)** — Configure this repo for the engineering skills (issue tracker, triage labels, domain doc layout). Run once per repo.
- **[to-spec](./to-spec/SKILL.md)** — Turn the current conversation into a spec and publish it to the issue tracker.
- **[docs-first](./docs-first/SKILL.md)** — Write the finished customer-facing guides and API reference for a future feature, as if the spec already shipped, without changing application code.
- **[to-tickets](./to-tickets/SKILL.md)** — Break any plan, spec, or conversation into a set of tracer-bullet tickets, each declaring its blocking edges — text in a local file, or native blocking links on a real tracker.
- **[implement](./implement/SKILL.md)** — Build the work described by a spec or set of tickets, driving `/tdd` at public test seams and running `/code-review` and `/prove-it` before committing.
- **[implement-pr](./implement-pr/SKILL.md)** — Build from a brief or tickets, reassess affected screens, verify the result and open a pull request.
- **[spec-to-feature](./spec-to-feature/SKILL.md)** — Turn a conversation into a spec and linked tickets, implement them in the current worktree and open a pull request.
- **[fix-pr](./fix-pr/SKILL.md)** — Diagnose a bug, optionally using PostHog traces, then verify the fix and open a PR.
- **[fix-posthog-issue](./fix-posthog-issue/SKILL.md)** — Fix an error PostHog filed as a GitHub issue: find the environment and root cause, open a ready PR into `main`, or a hotfix into `production` for a severe production error, and merge that hotfix when it passes every gate.
- **[implement-spec](./implement-spec/SKILL.md)** — Implement a whole spec on one integration branch. Works the tickets as a task graph sequentially on a single checkout, then runs `/code-review` and `/prove-it`.
- **[wayfinder](./wayfinder/SKILL.md)** — Plan a huge chunk of work — more than one agent session can hold — as a shared map of decision tickets on the issue tracker, resolved one at a time until the way to the destination is clear.
- **[retro](./retro/SKILL.md)** — Suggest improvements to the coding agent's environment (navigation, automated checks, coding standards, steering files, tooling) after a session, most severe first.
- **[app-deploy](./app-deploy/SKILL.md)** — Deploy one Fly environment with `pnpm app:release`, repair recoverable failures and verify health. Defaults to Development. Use `/app-deploy production` for the current Production branch alone.
- **[app-deploy-full](./app-deploy-full/SKILL.md)** — Run `pnpm app:release:full` from Development through Production, repairing failures and resuming the release. Each promotion waits for health. Versions stay unchanged.
- **[push-to-production](./push-to-production/SKILL.md)** — Run `changeset version` from the repo's dev dependency, merge that onto `main`, then merge a release pull request from `main` into `production`, watch the GitHub Actions deploy, and confirm with `fly` that the production app is healthy.
- **[drizzle-migrate](./drizzle-migrate/SKILL.md)** — Generate and apply migrations only under local project rules on a verified database target.
- **[stktk-upgrade](./stktk-upgrade/SKILL.md)** — Switch to Node 14.18.2, source `bin/mac.sh`, commit any uncommitted work, `lerna publish` at patch on every package (minor when named), then source `bin/upgrade.sh`.
- **[m5kdev-update](./m5kdev-update/SKILL.md)** — Upgrade an enrolled app, recover interrupted work and verify the original version jump.
- **[m5kdev-setup-project](./m5kdev-setup-project/SKILL.md)** — Study the code, then grill the user on why the project exists and write `PROJECT.md`, the north star that agents check their work against.
- **[create-verification-skill](./create-verification-skill/SKILL.md)** — Generate a project-local verification skill that launches the app, drives a feature the way a user would, and captures evidence.
- **[maintain-verification-skill](./maintain-verification-skill/SKILL.md)** — Keep a project's verification skill and feature map honest as the app changes: source coverage, a live pass, at most one PR of proven corrections.
- **[council](./council/SKILL.md)** — Three flagship models from three providers review the work, iterating until they agree — without letting scope creep.
- **[research-council](./research-council/SKILL.md)** — Three models independently research a topic via web search; the coordinator synthesises one cited Markdown file into `docs/`.
- **[changeset-add](./changeset-add/SKILL.md)** — Prepare a pending Changeset for this thread or range using project rules. Leave it uncommitted.
- **[delete-comment](./delete-comment/SKILL.md)** — Classify every code comment: delete tautologies and stale notes, file an issue for each excuse, move decision records into ADRs, then keep new comments out with a ratchet and estimate the lines that go.

## Model-invoked

Model- or user-reachable (rich trigger phrasing so the model can reach for them).

- **[m5kdev-setup-documentation](./m5kdev-setup-documentation/SKILL.md)** — Bootstrap user-facing product guides from the repo, align with the user, and recommend bottom FAQs with real error codes and self-service recovery.
- **[prototype](./prototype/SKILL.md)** — Build a throwaway prototype to answer a design question: a single shareable HTML file for state/logic, or several toggleable UI variations.
- **[frontend-design](./frontend-design/SKILL.md)** — Design distinctive pages and organize dense application screens around the user’s primary task.

- **[diagnosing-bugs](./diagnosing-bugs/SKILL.md)** — Disciplined diagnosis loop for hard bugs and performance regressions: build a feedback loop that goes red on this bug → minimise → hypothesise → instrument → fix → regression-test.
- **[analyze-video](./analyze-video/SKILL.md)** — Match recorded app feedback to timestamped frames and propose how to make and verify each change.
- **[research-feature](./research-feature/SKILL.md)** — Compare open-source implementations and competitor workflows before deciding how to build a feature.
- **[research](./research/SKILL.md)** — Investigate a question against high-trust primary sources and capture the findings as a cited Markdown file in the repo, run as a background agent.
- **[tdd](./tdd/SKILL.md)** — Test-driven development with a red-green-refactor loop. Builds features or fixes bugs one vertical slice at a time.
- **[domain-modeling](./domain-modeling/SKILL.md)** — Actively build and sharpen a project's domain model — challenge terms, stress-test with scenarios, update `GLOSSARY.md` and ADRs inline.
- **[codebase-design](./codebase-design/SKILL.md)** — Shared discipline and vocabulary for designing deep modules: small interfaces, clean seams, testable through the interface.
- **[code-review](./code-review/SKILL.md)** — Review a PR, branch or complete local task, including new files, against standards and the brief.
- **[prove-it](./prove-it/SKILL.md)** — Verify a feature or fix after testing and collect screenshots, recordings or execution results for review.
- **[investigate-traces](./investigate-traces/SKILL.md)** — Trace an error, delay or missing step in PostHog with read-only access.
- **[prepare-changeset](./prepare-changeset/SKILL.md)** — Reuse or prepare pending entries under the project’s release policy.
- **[open-pr](./open-pr/SKILL.md)** — Publish existing work to a new or matching PR and verify the remote diff.
- **[pr](./pr/SKILL.md)** — The shape a pull request body should take: a summary as the smallest visual that makes the change clear, evidence from `/prove-it`, and a merge-danger call (one-way or two-way door, plus blast radius).
- **[resolving-merge-conflicts](./resolving-merge-conflicts/SKILL.md)** — Work through an in-progress git merge or rebase conflict hunk by hunk, resolving by intent traced to each side's primary source, then finish the operation — never `--abort`.
- **[wizard](./wizard/SKILL.md)** — Generate an interactive bash wizard that walks a human through steps only they can perform: provisioning infrastructure, setting up credentials or CI secrets, walking an unfamiliar third-party dashboard, or running a one-off migration or cutover.
