---
name: app-deploy-full
description: Deploy development from main, merge main into production once that deploy is healthy, then deploy production from the production branch.
disable-model-invocation: true
---

# App Deploy Full

The run is not done when development is healthy, or when `main` is on `production`. It is done when production is **healthy** after that merge.

Typing `/app-deploy-full` is the go-ahead for the development deploy, the merge of `main` into `production`, and the production deploy. Do not ask again.

Ship the commits already on `main`. Version bumps stay on `/push-to-production`.

Both deploys are the `app-deploy` skill, including secrets, the deploy command, and the health check. The production deploy is the second of those calls.

## Steps

1. **Development.** Call the Skill tool with `app-deploy` and no environment argument. That is `/app-deploy`: **development** from `main`. Wait until that run finishes. Done when it reports **Healthy**, the branch was `main`, and the working tree is clean. **Failed**, **Unhealthy**, or **Stopped**: report that outcome and stop. An uncommitted repair: stop and name the files. Leave `production` unmerged.

2. **Merge.** Merge `main` into `production`.

   `git fetch origin main production`. Needs network. Non-zero: show the output and stop. `origin/production` missing: stop.

   Read `.github/workflows/promotion.yml` when it exists. Its promotion chain must name `main` as the only head for `production`, from this repository. A different required head: stop and name the rule.

   `origin/main` is already an ancestor of `origin/production`: this step is done.

   Otherwise, an open pull request from `main` into `production`: use it. Else `gh pr create --base production --head main --title "Release main to production"`. The body is `git log --oneline origin/production..origin/main`.

   `gh pr checks <number> --watch`. No checks reported yet: wait and run it again. Done when every check passes. A failure: show the output and stop. Leave the pull request unmerged.

   `gh pr merge <number> --merge`. A merge commit. Leave `main` in place. Do not squash, rebase, or delete `main`. Done when the pull request is merged and `origin/main` is an ancestor of `origin/production`.

3. **Production.** Check out `production` and `git pull --ff-only`. Needs network. Done when that exits 0 and `HEAD` is `production`. Non-zero: show the output and stop.

   Then call the Skill tool with `app-deploy` and the argument `production`. That is `/app-deploy production`, from the `production` branch. Wait until that run finishes. Done when it reports **Healthy**.

4. **Report** exactly one of:

   - **Released** — development health summary, the release pull request URL when this run opened or merged one (or that `production` already contained `main`), and the production health summary.
   - **Failed**, **Unhealthy**, or **Stopped** — which step, and the outcome from that step.
