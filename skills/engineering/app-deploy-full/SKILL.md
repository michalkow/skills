---
name: app-deploy-full
description: Release main through every configured Fly environment to Production, repairing failures and resuming along the way.
disable-model-invocation: true
---

# App Deploy Full

The invocation authorizes the full release from remote `main`, its promotion PRs and routine repairs. Own the run until Production is verified. **A failed stage starts diagnosis.** Repair it, verify the fix and continue automatically. Never skip an unhealthy environment.

## Run the full release

For a continuation, go straight to **Recover the failed stage**. Starting fresh overwrites the journal shared across worktrees.

1. Read the root `package.json` scripts, deployment instructions and `.m5kdev.json` when present. Confirm local deployment and the configured chain from Development through optional Staging and Canary to Production. Canary shares Production data. Leave versions unchanged. If the runner is absent, use **Apps without the runner** below.
2. Run **`pnpm app:release:full`** once from the app root. Use a checkout with the committed release scripts if the caller's copy is stale. Leave unrelated work untouched. The runner owns detached checkouts, secrets, image verification, promotion PRs, checks and merge commits. Let it run for minutes. Do not separately deploy, merge or wait for Actions to appear on a local project.
3. On failure or interruption, **recover below and continue**.
4. Report **Released** for a runner release only after successful exit with `mode: full`, `stage: complete` and health results through Production. Give each environment's app, SHA, started/total machines and passing checks, promotion URLs or already-promoted state, and any repairs. Distinguish expected scale-to-zero from serving traffic.

## Recover the failed stage

Run `pnpm app:release:status`. Match `mode: full`, `source`, apps and labels to this run. Read `stage` and `failure` alongside the command's error. A bootstrap failure can leave an unrelated journal. Follow an active process instead of starting another. Remove a stale lock only after confirming its PID has exited and no release is active.

- **Preflight or install.** Resolve Node, pnpm, Fly and GitHub CLI from installed locations. Restore existing auth and run `pnpm install --frozen-lockfile` if workspace tools are missing. Check remote branches and permissions. Use `pnpm app:release:doctor` to validate all local targets.
- **Missing env files or secrets.** Inspect the caller, primary checkout from `git worktree list --porcelain` and known worktrees of this repo. Match each ignored file to the configured app, `APP_SLUG` and `APP_ENV`. Supply verified paths via `M5KDEV_ENV_DEVELOPMENT`, `M5KDEV_ENV_PRODUCTION` and the corresponding optional names on every subsequent command. Keep values private. Never fill gaps from examples or a different environment.
- **Fly or readiness failure.** Compare the attempted label with `fly machine list -a <app> --json`, checks and recent `fly logs -a <app> --no-tail`. Redact diagnostics. Allow a cold start to settle. If the image landed, resume verification before considering another build. After automatic retries, allow one delayed resume for a confirmed transient fault within budget. Investigate repeated failures before retrying.
- **Promotion.** Inspect the existing PR, head, base, required checks and reviews. Reuse the PR. An empty check list is normal without Actions. Diagnose failed checks, repair their cause and follow them through completion. Resolve mechanical history conflicts only through the normal PR process with proof the tested tree is preserved. Keep all required protections and deployment holds. Never squash promotions, force-push, merge a moving head or bypass reviews.
- **Build, CI, lockfile, hook or startup error.** Reproduce the failure on the failing SHA in an isolated checkout. Make the smallest verified repair, test it and run the relevant repository checks. Open a focused repair PR to `main` under the project's normal rules. Follow required checks, fix new failures, merge when permitted and continue. A local patch cannot reach the runner's remote checkout.

## Continue automatically

- Same release and unchanged inputs → **run `pnpm app:release:resume`**. This applies even when Production failed after the merge. Let the runner revalidate earlier successes and continue. Keep the full request active across tool waits.
- No matching journal after bootstrap, a landed repair, changed recorded env contents or an advanced source → verify the new scope and run **`pnpm app:release:full`** afresh. Verify the new tree in Development before promotion. Never resume a single-environment journal as a full run.
- On quota or billing errors, end hosted attempts and continue local diagnosis. Repeat diagnosis for new evidence. Never loop on an unchanged error. Only report **Blocked** when no authorized fix remains, such as a missing credential, required review, quota, schema change or unresolved conflict. Give the failed stage, verified environments, PR and live image state, attempted repairs and the specific missing action. No migrations, rollback, protection changes or deployment-mode switches.

## Apps without the runner

Use this path only for older manual apps. If Actions owns deployment, check the matching workflow and health without duplicating it or starting a migration. Never bypass a failed runner with low-level commands.

For a legacy manual chain, fetch and pin each remote branch. Use a detached checkout with frozen dependencies and verified ignored inputs. Run its `pnpm app:secrets:<environment>` and `pnpm app:deploy:<environment>` once each, accounting for embedded imports. Recover as above, retrying only failed work. Confirm the new image, machine minimum, passing checks and configured readiness within five minutes. Allow stopped machines only with auto-stop and zero minimum. Clean up owned worktrees and temporary credentials.

After each healthy environment, follow the repository's promotion chain. Reuse or create the same-repository PR from the tested branch to the next. Honor required checks and reviews. Merge with a merge commit pinned to the tested head, preserving the source branch. If already promoted, reuse the matching tree. Verify tree equality before deploying the next branch. Continue through Production and report the same evidence.
