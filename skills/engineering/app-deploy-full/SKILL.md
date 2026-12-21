---
name: app-deploy-full
description: Release main through every configured Fly environment to Production, repairing failures and resuming along the way.
disable-model-invocation: true
---

# App Deploy Full

A direct `/app-deploy-full` request explicitly authorizes manual Development and Production app deployments, configured intermediate environments, promotion PRs and routine repairs. Own the run until Production is verified. **A failed stage starts diagnosis.** Repair it, verify the fix and continue automatically. Never skip an unhealthy environment.

## Check what a hold covers

Read the target repo's current deployment guide, hold text and workflow conditions. A workflow file alone does not establish who deploys. A hold on **automatic delivery and manual workflow dispatch** covers GitHub Actions. When the guide separately permits explicitly requested manual Fly deployments, **leave that hold intact and proceed manually**. The direct skill invocation supplies that instruction. Do not require evidence for retiring the hold to run a separately permitted deployment.

For example, TypeOrb's `docs/deployment.md` under **Integration cutover hold** separates manual app releases from held Actions jobs. Keep `.github/integration-cutover-hold.md` in place. Check schema compatibility and all manual release prerequisites. Never infer permission from a skipped job or historical exception. If the repository requires Actions exclusively, follow the matching run and never substitute a manual deploy. Respect freezes on manual releases, required approvals and unresolved safety conditions. Keep the deployment mode unchanged and never bypass a failed runner.

## Ask once about pending migrations

Before starting or resuming either release path, compare the pinned release's committed migrations with each target's applied history using read-only checks. Count shared databases once. If the schemas are current, continue without asking.

When migrations are pending, ask one short question covering the affected environments unless the user already authorized those migrations in this release.

> This release needs migrations 0064 and 0065 in Development and Production. Can I run them manually and continue the deployment?

A deployment request alone does not authorize migrations. If the repository normally requires a workflow, mention that a manual run would be an exception in the question. Wait for explicit approval of the method and targets. If declined, leave those databases unchanged and stop before deploying incompatible code.

Use the approved migration path. Review the pending SQL for compatibility with the live app, verify the effective database target and apply only the approved migrations in release order. Verify the migration history and affected schema before proceeding to the next database. On interruption, recheck what landed. Ask again only for new scope. Resume the release automatically after verification and report what changed.

## Run the full release

1. Read the root `package.json` scripts, deployment instructions and `.m5kdev.json` when present. Confirm the configured chain from Development through optional Staging and Canary to Production. Canary shares Production data. Leave versions unchanged. If the runner is absent, use **Manual releases without the runner** below, including for continuations.
2. For an interrupted runner release, go to **Recover the failed stage** first. Otherwise run **`pnpm app:release:full`** once from the app root. Use a checkout with the committed release scripts if the caller's copy is stale. Leave unrelated work untouched. The runner owns detached checkouts, secrets, image verification, promotion PRs, checks and merge commits. Let it run for minutes. Do not separately deploy, merge or wait for Actions to appear on a local project.
3. On failure or interruption, **recover below and continue**.
4. Report **Released** for a runner release only after successful exit with `mode: full`, `stage: complete` and health results through Production. Give each environment's app, SHA, started/total machines and passing checks, promotion URLs or already-promoted state, and any repairs. Distinguish expected scale-to-zero from serving traffic.

## Recover the failed stage

Run `pnpm app:release:status`. Match `mode: full`, `source`, apps and labels to this run. Read `stage` and `failure` alongside the command's error. A bootstrap failure can leave an unrelated journal. Follow an active process instead of starting another. Remove a stale lock only after confirming its PID has exited and no release is active.

- **Preflight or install.** Resolve Node, pnpm, Fly and GitHub CLI from installed locations. Restore existing auth and run `pnpm install --frozen-lockfile` if workspace tools are missing. Check remote branches and permissions. Use `pnpm app:release:doctor` to validate all local targets.
- **Missing env files or secrets.** Inspect the caller, primary checkout from `git worktree list --porcelain` and known worktrees of this repo. Match each ignored file to the configured app, `APP_SLUG` and `APP_ENV`. Supply verified paths via `M5KDEV_ENV_DEVELOPMENT`, `M5KDEV_ENV_PRODUCTION` and the corresponding optional names on every subsequent command. Keep values private. Never fill gaps from examples or a different environment.
- **Fly or readiness failure.** Compare the attempted label with `fly machine list -a <app> --json`, checks and recent `fly logs -a <app> --no-tail`. Redact diagnostics. Allow a cold start to settle. If the image landed, resume verification before considering another build. After automatic retries, allow one delayed resume for a confirmed transient fault within budget. Investigate repeated failures before retrying.
- **Promotion.** Inspect the existing PR, head, base, required checks and reviews. Reuse the PR. An empty check list is normal without Actions. Diagnose failed checks, repair their cause and follow them through completion. Resolve mechanical history conflicts only through the normal PR process with proof the tested tree is preserved. Honor required reviews and any restriction on the promotion itself. Never squash promotions, force-push, merge a moving head or bypass reviews.
- **Build, CI, lockfile, hook or startup error.** Reproduce the failure on the failing SHA in an isolated checkout. Make the smallest verified repair, test it and run the relevant repository checks. Open a focused repair PR to `main` under the project's normal rules. Follow required checks, fix new failures, merge when permitted and continue. A local patch cannot reach the runner's remote checkout.

## Continue automatically

- Same release and unchanged inputs → **run `pnpm app:release:resume`**. This applies even when Production failed after the merge. Let the runner revalidate earlier successes and continue. Keep the full request active across tool waits.
- No matching journal after bootstrap, a landed repair, changed recorded env contents or an advanced source → verify the new scope and run **`pnpm app:release:full`** afresh. Verify the new tree in Development before promotion. Never resume a single-environment journal as a full run.
- On quota or billing errors, end hosted attempts and continue local diagnosis. Repeat diagnosis for new evidence. Never loop on an unchanged error. Only report **Blocked** when no authorized fix remains, such as a missing credential, required review, quota, declined migration or unresolved conflict. Give the failed stage, verified environments, PR and live image state, attempted repairs and the specific missing action. Do not roll back, change protections or switch deployment modes.

## Manual releases without the runner

Check each target separately, including Production after the merge. If a workflow exists, check the deploy job for that branch and SHA. If a matching deployment is active, follow it. If the requested image already landed, verify it without redeploying. A successful resolver with skipped deploy jobs means **no workflow deployment**. Existing healthy machines alone do not prove the requested tree shipped.

For an authorized manual release, proceed with the steps below even when the automatic jobs were skipped. Do not retry a held workflow. On continuation, reconstruct progress from remote SHAs, PRs and deployed images. Use the recovery guidance above without invoking missing `app:release:*` commands.

Start with Development from `origin/main`. At each stage pin the fetched remote SHA. In a detached checkout, install frozen dependencies and place only the verified target env file at the path the scripts read, ignored and mode `0600`. Run its `pnpm app:secrets:<environment>` and `pnpm app:deploy:<environment>` once each, accounting for embedded imports. Recover as above, retrying only failed work. Confirm the new image, machine minimum, passing checks and configured readiness within five minutes. Allow stopped machines only with auto-stop and zero minimum. Clean up owned worktrees and temporary credentials.

After each healthy environment, follow the repository's promotion chain. Reuse or create the same-repository PR from the tested branch to the next. Honor required checks and reviews. Merge with a merge commit pinned to the tested head, preserving the source branch. If already promoted, reuse the matching tree. Verify tree equality before deploying the next branch. A skipped automatic deploy after merge still leaves the manual Production deploy to do. Continue through Production and report **Released** only after verifying the promoted image and health.
