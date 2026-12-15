---
name: app-deploy
description: Deploy one Fly environment, fix recoverable failures and continue until healthy. Defaults to Development.
disable-model-invocation: true
---

# App Deploy

Own the requested deployment through verified health. A direct `/app-deploy` request explicitly authorizes a manual app deployment and routine repairs for the selected environment only. Diagnose and fix failures as they occur. Continue without waiting for "fix and continue".

## Check what a hold covers

Read the target repo's current deployment guide, hold text and workflow conditions. A workflow file alone does not establish who deploys. A hold on **automatic delivery and manual workflow dispatch** covers GitHub Actions. When the guide separately permits explicitly requested manual Fly deployments, **leave that hold intact and proceed manually**. The direct skill invocation supplies that instruction. Do not require evidence for retiring the hold to run a separately permitted deployment.

For example, TypeOrb's `docs/deployment.md` under **Integration cutover hold** separates manual app releases from held Actions jobs. Keep `.github/integration-cutover-hold.md` in place. Check schema compatibility and all manual release prerequisites. Never infer permission from a skipped job or historical exception. If the repository requires Actions exclusively, follow the matching run and never substitute a manual deploy. Respect freezes on manual releases, required approvals and unresolved safety conditions. Never run migrations, change deployment mode or bypass a failed runner.

## Run one release

1. From the app root, read `package.json`, the deployment instructions and `.m5kdev.json` when present. Default to `development` on `main`. Other environments use their own branch. Accept only one configured environment with both corresponding `app:secrets:*` and `app:deploy:*` scripts. List the valid names on bad input. Never forward arbitrary arguments, including `full` or `resume`.
2. If the runner is absent, use **Manual releases without the runner** below, including for continuations. For an interrupted runner release, go to **Recover and continue** first. Otherwise run `pnpm app:release` for Development or `pnpm app:release production` for Production, substituting the validated name for another target. Use the runner from a checkout with the committed local configuration if the caller's scripts are stale. Leave dirty files and occupied branches alone. The runner fetches the remote commit, prepares a detached checkout, stages secrets and verifies the tagged rollout.
3. Wait for completion. On failure or interruption, **recover below and continue**.
4. Report **Healthy** for a runner release only on a successful exit with `stage: complete`, the requested `mode` and that deployment's health result. Include the branch, SHA, Fly app, machine and check counts and any recovery. Describe an intentionally sleeping app as such.

## Recover and continue

Read the error's `stage`, `category` and `message`. Run `pnpm app:release:status` and check `mode`, `source`, app, image label and failure against this request. A bootstrap failure may leave an older journal. Never resume a different environment, a full release or another operator's run.

| Evidence | Action |
| --- | --- |
| Missing binary, dependencies or stale links | Restore the project's Node and pnpm on PATH. Use `pnpm install --frozen-lockfile` for missing workspace tools. Check installed Fly CLI locations and existing authentication before requesting access. |
| Missing or rejected env inputs | Check the calling checkout, then the primary checkout from `git worktree list --porcelain` and other known checkouts of this repo. Verify the file's `APP_ENV`, `APP_SLUG` and target config without printing secrets. Supply a uniquely verified file via e.g. `M5KDEV_ENV_DEVELOPMENT=/absolute/path/.env.development` on every relevant command. Never guess values or substitute local, example or another environment's credentials. `pnpm app:release:doctor` checks **all** environments. An unrelated missing file cannot block this request. |
| Lock or interruption | Follow the active process. Clear only a confirmed stale runner lock after verifying the recorded PID and absence of an active release. |
| Transport, startup, readiness or health failure | Check the recorded label against `fly machine list -a <app> --json`, Fly checks and recent `fly logs -a <app> --no-tail`. Keep diagnostics redacted. If the image landed, verify it through the runner. For a confirmed transient fault, allow one delayed resume after the runner's retries within the service budget. Investigate persistent failures before any further attempt. |
| Build, lockfile, hook or runtime failure | Reproduce on the pinned source in an isolated checkout. Fix the smallest demonstrated cause, test the failed path and run relevant checks. For Development, open and follow a focused repair PR to `main` under the repo's normal rules. Resolve failing checks and merge when permitted. Never push fixes straight to a release branch or expand a single target into a promotion. |

After each repair, **run** `pnpm app:release:resume` for the matching interrupted release with unchanged inputs. Start the original single command when bootstrap left no matching journal or the source or recorded env contents changed. Verify the new commit is in scope. Reuse path overrides. A local edit alone cannot repair a remote deployment.

## Manual releases without the runner

If a workflow exists, check the deploy job for this branch and SHA. If a matching deployment is active, follow it. If the requested image already landed, verify it without redeploying. A successful resolver with skipped deploy jobs means **no workflow deployment**. Proceed with the authorized manual deployment below. On continuation, use the remote SHA and Fly image to identify completed work. Use the recovery guidance above without invoking missing `app:release:*` commands.

For a legacy manual app, fetch the target branch and use a clean, detached worktree at its remote SHA. Install frozen dependencies. Place the verified target env file at the path the scripts read, ignored and mode `0600`. Run `pnpm app:secrets:<environment>` then `pnpm app:deploy:<environment>`, respecting scripts that already import secrets. Retry only the failed step after repair. If Fly accepted the image, recheck that image before rebuilding. Verify Fly status, machines, checks and configured readiness for up to five minutes. Require the configured minimum and passing checks on started machines. Only allow stopped machines with auto-stop and zero minimum. Remove temporary secret copies and owned worktrees on exit. Report **Healthy** only for the verified target image.

## When intervention is necessary

Preserve required reviews, credentials and usage caps. On a quota or billing error, end hosted attempts and continue local diagnosis. No migrations, rollback or mode changes. Investigate unknown failures and try independent safe fixes first. If access, a required promotion, schema work, a product decision or an unresolved fault still prevents progress, report **Blocked** with the exact stage, evidence, work completed, live release state and smallest missing action. Never claim success on an old healthy image.
