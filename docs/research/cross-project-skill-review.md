# Where agents lose time using the shared skills

Reviewed 28 December 2026 against `98c66d7`. This is a review of the local checkout and observed workflows. No skill, project setting, or installation was changed.

**Start with the updater and the review step.** The updater can leave a half-finished upgrade looking current. The review step can miss the very changes it was asked to review. Both have concrete examples across projects. The strongest new skill candidates are investigating live traces and opening a PR from existing work.

## Where the instructions break down

### 1. An applied upgrade gets mistaken for a finished upgrade

**Observed.** Of 16 retained messages mentioning `$m5kdev-update` in 15 T3 conversations, eight led to a reported step 6 stop after files changed. Seven cited missing local database configuration, sometimes alongside another blocker. One cited a catalog mismatch introduced during conflict resolution. All eight had a follow-up about repairing or continuing the update. These counts describe the sample, not the CLI's failure rate.

- **horecaai** had five stops, three on Nov 30 and one each on Dec 4 and Dec 18. The last case involved a fresh worktree missing ignored configuration even though the updater supported a fallback.
- **sam** had two stops, Nov 18 and Dec 21. One left saved customizations waiting to be restored.
- **typeorb** on Nov 17 had already advanced the template version when installation failed.

[Step 6](../../skills/engineering/m5kdev-update/SKILL.md#steps) orders a stop on every nonzero exit. Step 2 exits early when versions match. The [conflict procedure](../../skills/engineering/m5kdev-update/CONFLICTS.md) may still have outstanding work. In the sibling m5kdev checkout, `packages/cli/src/update.ts:589–624` applies the plan before installation and diagnostics. The CLI guide at `apps/docs/docs/packages/cli.md:65–92` separates application from verification and documents `doctor --json`, `doctor --full` and the Development fallback.

**Change the existing skill.** Save the starting version, target, pending guides and reapply list before writing. Use the pinned CLI's diagnostics to check prerequisites once. Distinguish an unapplied conflict from an applied update with failed verification. For the latter, repair the specific local issue when authorized, resume outstanding work and rerun verification. Never source Production credentials to satisfy local tests. If blocked, report the exact missing prerequisite and where to resume. Version equality alone cannot clear unfinished work.

**Replay test.** Let installation fail after the version changes. Resume with that same target. Expect one application, restored customizations, each guide accounted for and a verified result or a specific blocker.

### 2. The reviewer can receive an empty or incomplete diff

[implement](../../skills/engineering/implement/SKILL.md), [implement-pr](../../skills/engineering/implement-pr/SKILL.md) and [fix-pr](../../skills/engineering/fix-pr/SKILL.md) request review before their final commit. [code-review](../../skills/engineering/code-review/SKILL.md#1-pin-the-fixed-point) asks for a base and prescribes `git diff <base>...HEAD`. That excludes staged, unstaged and untracked changes. A committed regression test with an uncommitted fix can produce a plausible but incomplete review.

**Observed.** On Nov 18 the m5kdev reviewer asked for a base, then adapted the procedure to review uncommitted HeroUI work against HEAD (PR #107). On Nov 10 the LivingRPG agent proposed its starting commit and the user selected `origin/main` (PR #138). The latter is a reason to preserve an explicit choice of scope. Neither example proves a defective PR shipped.

**Change the handoff.** Pass the task brief, starting revision, initial dirty paths and intended review scope to both reviewers. For an existing PR use its actual base and head. For local work include the task's committed delta, staged and unstaged edits and new files, excluding unrelated changes. Ask only if plausible scopes differ materially. A local review with a supplied brief can proceed without tracker setup. Label optional design suggestions separately so “fix every finding” does not expand the assignment.

**Verified in a disposable Git repository.** With a committed regression test, an unstaged fix and an untracked fixture, the prescribed three-dot diff listed only the test. Comparing the working tree to the base and separately listing untracked files exposed all three.

**Replay test for the revised skill.** Start with an unrelated dirty file. Commit a failing test, leave the fix unstaged and add an untracked fixture. Both reviewers should see exactly those three task changes with no baseline question.

### 3. Nested skills assume an invocation path the catalog disallows

The [invocation convention](../../.agents/invocation.md) reserves explicit-only skills for the user. Four callers request [changeset-add](../../skills/engineering/changeset-add/SKILL.md) anyway, including [implement-pr](../../skills/engineering/implement-pr/SKILL.md), [fix-pr](../../skills/engineering/fix-pr/SKILL.md), [implement-spec](../../skills/engineering/implement-spec/SKILL.md) and [spec-to-feature](../../skills/engineering/spec-to-feature/SKILL.md).

**Observed.** On Nov 17 an m5kdev agent described the skill as unavailable and improvised a patch entry (PR #102). Other agents read the file directly. The observed fallback is real. The precise historical reason for unavailability is unknown. On Nov 13 the agent left a Changeset uncommitted and outside PR #76. Today's delivery instructions already require checking the published diff. Keep that check.

**Resolve the local policy first.** In `horecaai/AGENTS.md:162–172` the local skill requires an empty entry for internal changes and reuse on PR updates. The shared skill skips internal work. Keep the explicit command and extract its reusable decision into a callable helper, with the local policy taking precedence. The helper returns a path or a reason to skip. The parent owns the commit and verifies inclusion. Test an internal-only PR twice and expect one entry.

### 4. Some instructions disagree with the target repository

These are **current source conflicts**. The audit found no evidence that they caused data loss.

- [rule-module-db](../../skills/rules/rule-module-db/SKILL.md#registration-and-migrations) directs generation and application. `myjournal/AGENTS.md:66–67`, `urm/AGENTS.md:66–67` and `kowalkowski-me/AGENTS.md:66–67` reserve generation for the user. [drizzle-migrate](../../skills/engineering/drizzle-migrate/SKILL.md#steps) tells the agent to patch failed SQL and infer rename intent. `sam/docs/agents/database-migrations.md:8–21` forbids SQL edits and requires asking about renames. `astro-content/apps/server/AGENTS.md:51` limits targets and forbids SQL edits. Check ownership, target, permitted commands and recovery rules before generation. Never infer Production authorization from a feature request.
- Of 16 sibling repositories with a tracker guide, six lack its filename in root AGENTS. Five point to it from CLAUDE only. Myjournal already has both tracker and label guides. [auto-spec](../../skills/engineering/auto-spec/SKILL.md) and [auto-tickets](../../skills/engineering/auto-tickets/SKILL.md) should read the focused tracker and label files once before suggesting setup. [Setup](../../skills/engineering/setup-michalkow-skills/SKILL.md) should update only its own subsections. Preserve the routing tables in livingrpg, sam, typeorb and the m5kdev template.
- [domain-modeling](../../skills/engineering/domain-modeling/SKILL.md) defaults to GLOSSARY. Follow the local domain guide first. Myjournal uses CONTEXT and LivingRPG delegates gameplay vocabulary there from its glossary. Avoid creating a second vocabulary for the same subject.

## Why the same command behaves differently across agents

**Two command identities are reversed.** The [grill-to-feature folder](../../skills/engineering/grill-to-feature/SKILL.md) declares `grok-factory` and includes instructions to delegate to Cursor and merge. The [grok-factory folder](../../skills/engineering/grok-factory/SKILL.md) declares `grill-to-feature`. Both spell `auto-tickets` as `auto-tickes` and route through explicit-only commands. The first folder also disagrees with [its Codex policy](../../skills/engineering/grill-to-feature/agents/openai.yaml) on implicit invocation. No unintended merge was established. Align folder, body, name, UI metadata and invocation policy together. Keep any external delegation or merge behind the intended explicit request.

**Three Cursor copies differ.** All 99 Codex and Claude entrypoints matched the checkout. After normalizing line endings and Cursor's `global: true`, Cursor lacked the [upgrade retry and argument reset](../../skills/engineering/stktk-upgrade/SKILL.md), [affirmative question phrasing](../../skills/productivity/asking/SKILL.md) and [council model settings](../../skills/engineering/council/SKILL.md). The Dec 22 stktk retrospective identified inherited shell arguments after a successful publish. The stale copy still prescribes stopping there. It does not prove which copy caused that incident.

[Sync](../../scripts/sync-skills.mjs) links two installations and copies Cursor. The [hook](../../.husky/pre-push) runs only for pushes targeting main. The checkout is a feature branch. Its asking and council files also differ from the locally cached `origin/main` at `03f5aa5`. Choose the intended revision before syncing. A read-only check should compare installed content, names, flags and callable dependencies. The current dry run lists destinations without comparing contents. Also repair the tracked root AGENTS symlink to the absent CLAUDE file.

## Why agents repeat steps

In 179 local Codex sessions with a literal `$implement-pr`, `$fix-pr` or `$spec-to-feature` request, 29 repeated the same direct `cat` of a skill path within the next three tool calls. For the first such repeat in each session, 15 initial outputs showed a truncation warning and five showed a failed script. The other nine had neither marker in the inspected output prefix. This measures attempted reads during the first matching request, not redundant executions of an entire skill.

**Reduce the cause of the retries.** On Dec 3 a horecaai agent bundled repository instructions, manifests and several skills, then requested `implement-pr` and `tdd` again after output was cut off. An m5kdev run repeated `changeset-add` after the same warning. Load the short entry point separately from large source dumps, defer review and PR references until needed, and recover only missing sections. A blanket ban on rereading would hide useful recovery.

## Which recurring requests deserve skills?

### Add two focused workflows

1. **`investigate-traces`**. At least 23 distinct conversations requested live incident investigation across LivingRPG (11), horecaai (6), myjournal (4) and sam (2). The user repeatedly had to name SigNoz, PostHog or an agent with access. In sam on Dec 1 the connection initially pointed to another project. Resolve service, environment, telemetry project and time window first. Correlate a redacted ID to the first failing span, distinguish missing data from a healthy trace and report evidence plus uncertainty. Default to read-only. Hand an explicitly requested fix to the existing repair workflow. [Trace forensics](../../skills/protocols/protocol-trace-forensics/SKILL.md) starts from a captured file. [fix-posthog-issue](../../skills/engineering/fix-posthog-issue/SKILL.md) starts from a filed issue and can merge a hotfix. Neither fits a request to investigate live telemetry.
2. **`open-pr`**. Fifteen short follow-ups across seven projects asked to publish existing work. Five used `$pr`, whose [documented job](../../skills/engineering/pr/SKILL.md) is writing the body. Agents reported opening PRs in all five cases. One also fixed a pending accessibility finding. Give publishing an explicit entry point. Inspect the intended diff, reuse current verification and the existing PR, fill evidence gaps, apply local Changeset policy, commit only task files, push and verify the remote diff. Keep body-only requests free of remote writes. Share this last step with the implementation workflows. Do not merge.

### Improve existing commands first

- **Optional continuation after alignment.** Of 28 `$asking-with-docs` conversations, 14 later selected `$spec-to-feature` and 10 selected `$implement-pr`. In 23 the follow-up was just the command. Support an explicit destination in the initial request, retain it through answers and pass the agreed brief forward once. [The current stop](../../skills/engineering/asking-with-docs/SKILL.md) remains useful for an undecided user. An answer to a design question alone does not authorize implementation.
- **Keep publishing project-specific.** All 28 `$changeset-version` mentions in 24 conversations came from m5kdev. Its existing `.cursor/skills/changeset-version/SKILL.md` includes docs, publishing and tags. Expose that same local source to the other agents instead of adding a global publishing command. If publishing partially succeeds, inspect registry and tag state before any retry.
- **Reuse review evidence.** Ten council requests covered PRs across three projects. TypeOrb's Dec 9 review reached three rounds and found a real omission in round two. Preserve independent reviews. Send the verified revision, prior objections and changed files together, skip an unchanged rerun and distinguish blockers from optional improvements. No separate council-for-PR skill is needed.
- **Keep recent fixes.** November examples of asking permission for test boundaries predate [TDD's current instruction](../../skills/engineering/tdd/SKILL.md) to choose them. TypeOrb's Dec 17 and 21 migration interruptions are covered by [the single migration question](../../skills/engineering/app-deploy-full/SKILL.md#ask-once-about-pending-migrations). Preserve that authorization boundary and the [production verification check](../../skills/engineering/push-to-production/check-release.sh). A blocked port or a differing merge tree warrants diagnosis, not automatic promotion.

## Coverage and limits

**Requests.** Surveyed 525 user-created, nonarchived T3 conversations across the project list, excluding this review and subagents. The retained set contained 1,289 user-message records in 509 conversations across 19 project labels, including scratch, Oct 28–Dec 28. The other listed project, homeschooling, appears in local history. Excluded inherited, synthetic, agent and system entries where identified and filtered likely sensitive messages. Searched up to 1,100 characters per retained record. Some records include the agent's question alongside the answer. Dates and project names identify the examples. PR numbers come from session reports, without an independent audit of those remote branches. Follow-up findings use the surrounding messages. The trace count excludes setup-only requests and ambiguous mentions. The PR count covers concise follow-ups on existing work, including direct `$pr` calls.

**Local use.** Inventoried 69 sibling Git repositories with their own Git directory. Matched 1,218 top-level session files to 27 of them from Aug 18 onward, using session dates or Cursor file modification dates. These include 648 Cursor, 501 Codex and 69 Claude files. A signal means a named command, attached skill, Skill call or literal skill path in a tool request. Counted each name once per file. A path can indicate discovery, a failed read or a project-local namesake. Dynamic paths and older names can be missed. These records overlap T3. Never add the two totals or infer success from a mention.

Across 816 files with a signal in 23 repositories, 80 of the 99 names appeared. The most common were `code-review` (345 files), `diagnosing-bugs` (295), `tdd` (270) and `pr` (249). A missing signal is insufficient evidence to retire a skill.

<details>
<summary>Project coverage and frequent skill names</summary>

| Repository | Session files | With a signal | Up to three frequent names |
| --- | ---: | ---: | --- |
| typeorb | 229 | 153 | `code-review`, `pr`, `principle-prove-it-works` |
| livingrpg | 213 | 161 | `tdd`, `code-review`, `diagnosing-bugs` |
| m5kdev | 188 | 116 | `code-review`, `changeset-add`, `domain-modeling` |
| horecaai | 151 | 120 | `diagnosing-bugs`, `principle-prove-it-works`, `principle-fix-root-causes` |
| stktk | 146 | 101 | `code-review`, `principle-prove-it-works`, `pr` |
| sam | 65 | 43 | `diagnosing-bugs`, `principle-prove-it-works`, `principle-build-the-lever` |
| astro-content | 49 | 27 | `code-review`, `changeset-add`, `principle-fix-root-causes` |
| myjournal | 41 | 27 | `diagnosing-bugs`, `tdd`, `code-review` |
| fot-test | 28 | 3 | `council`, `code-review` |
| beatquill | 16 | 13 | `domain-modeling`, `grill-with-docs`, `grilling` |
| horecamonitor | 16 | 11 | `app-deploy`, `implement-spec`, `code-review` |
| deploy-cli | 15 | 7 | `resolving-merge-conflicts`, `tdd`, `domain-modeling` |
| aierp | 13 | 8 | `diagnosing-bugs`, `resolving-merge-conflicts`, `setup-michalkow-skills` |
| AndroidOnyx | 8 | 8 | `diagnosing-bugs`, `domain-modeling`, `grill-with-docs` |
| Bartosz-website | 6 | 2 | `codebase-design`, `git-guardrails-claude-code` |
| eufunds | 5 | 4 | `setup-michalkow-skills`, `ask-michal`, `code-review` |
| kowalkowski-me | 5 | 2 | `code-review`, `domain-modeling`, `grill-with-docs` |
| salesplayx-landing | 5 | 1 | `writing-for-agents` |
| segmentx | 5 | 2 | `diagnosing-bugs`, `code-review`, `principle-build-the-lever` |
| fly-io-github-runner | 3 | 2 | `domain-modeling`, `grill-with-docs`, `grilling` |
| homeschooling | 3 | 3 | `domain-modeling`, `grill-with-docs`, `grilling` |
| dictionary-of-ai-coding | 2 | 0 | — |
| trading212 | 2 | 0 | — |
| hamy | 1 | 1 | `tdd` |
| microcrm | 1 | 1 | `domain-modeling`, `grill-with-docs`, `grilling` |
| minecraft-mod-mummy | 1 | 0 | — |
| quant | 1 | 0 | — |

</details>
