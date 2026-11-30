---
name: app-deploy
description: Import one environment's Fly secrets and deploy it — development when none is named, otherwise the named one (production deploys Production) — then confirm that app is healthy.
disable-model-invocation: true
---

# App Deploy

Deploy is not done when `pnpm app:deploy:<environment>` exits 0. It is done when Fly reports that environment's app **healthy**.

Typing `/app-deploy` is the go-ahead for **development**. Typing `/app-deploy <environment>` is the go-ahead for that environment. Do not ask again.

This run imports that environment's secrets, then deploys its branch. It does not migrate the database.

## Environment

Read the root `package.json` scripts. They are the commands.

No argument → `development`. An argument is that environment's name (`production` deploys Production). Done when both `app:secrets:<environment>` and `app:deploy:<environment>` exist. Any other argument: stop and list the `app:deploy:*` names. Leave every other environment undeployed.

The unsuffixed `app:deploy` and `app:secrets` scripts print those names and exit 1. They are not a deploy.

**Branch.** `development` is `main`. Every other environment is the git branch of the same name. The tree that goes up is that branch.

## Prerequisite

Always, before any other step. Working directory is the repo root. The tree is clean. A dirty tree: stop and name it.

Current branch is the environment's branch. If it is not: `git checkout <branch>`. Then `git pull --ff-only`. Needs network. Done when `git pull` exits 0 — already up to date, or a fast-forward. Only then continue. Non-zero: show the output and stop. Do not stash, merge, rebase, or deploy from another branch.

## Steps

1. **Preconditions.** `fly` is on `PATH`, and `fly auth whoami` succeeds. The `--config` and `--env` paths named by `app:secrets:<environment>` and by `app:deploy:<environment>` exist. Done when all of these hold. Stop and name whichever is missing. Do not install `fly`, log in, create an app, or copy an env example.

2. **Secrets.** From the repo root, run `pnpm app:secrets:<environment>`. Needs network. Done when it exits 0. On failure, apply a **repair** or stop as **serious** (below). Leave deploy unstarted until this exits 0.

3. **Deploy.** From the repo root, run `pnpm app:deploy:<environment>`. Wait — deploys take minutes, and this needs network. Done when it exits 0. On failure, apply a **repair** or stop as **serious**. When secrets already exited 0, rerun deploy only. Run that script. Do not substitute `fly deploy`.

4. **Health check.** Use `fly` against the `--config` from `app:deploy:<environment>` (`-c` that file, or `-a` from its `app` field). Unfamiliar flag → `fly <cmd> --help`. Run:

   - `fly status -c <config>`
   - `fly checks list -c <config>`
   - `fly machine list -c <config>`

   **Healthy** means every listed machine is `started`, and every health check is `passing`. No checks configured is fine if every machine is `started`. A machine still `starting`: wait and re-check. `failed`, `crashed`, or a check in `warning`/`critical` is not healthy.

   `min_machines_running` of 1 or more: at least that many machines are `started`. A fully stopped app is not healthy.

   `auto_stop_machines` without that minimum: a `stopped` machine is expected. Healthy then means no `failed`/`crashed` machines, and every machine that is `started` has passing checks. Leave a stopped machine stopped.

   If not healthy: fetch recent logs without following, then report. An unhealthy app is **serious**. Leave that release in place.

5. **Report** exactly one of:

   - **Healthy** — environment, branch, SHA, app name, hostname, machine count, check summary, and any repair (files changed, still uncommitted).
   - **Failed** — which command, and why it was serious.
   - **Unhealthy** — which machines or checks failed, plus the log excerpt.
   - **Stopped** — which step, and the output.

## Repair

A **repair** is a lint, type, or compile error in this repo. The fix is local, touches only the files the diagnostic names, and leaves behavior unchanged apart from making that diagnostic pass. Apply it, then rerun the command that failed. Skip the prerequisite. Secrets already exited 0: rerun deploy only. The same diagnostic after a repair is **serious**.

**Serious** means anything else: missing or rejected secrets, auth, a missing Fly app, a lockfile or dependency failure, a migration the new code needs, an unclear cause, or a fix that would change behavior. Stop and report it to the user. Leave the database, the Fly release, and the git history as they are. A repair already applied stays uncommitted in the working tree.
