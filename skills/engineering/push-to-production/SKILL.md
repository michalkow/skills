---
name: push-to-production
description: Version with Changesets, verify the exact main revision locally before merging to production, watch its deployment and confirm Fly health.
disable-model-invocation: true
---

# Push to Production

The release is not done when a pull request opens, or when the GitHub Actions run exits 0. It is done when the deploy finishes without errors and Fly reports the production app **healthy**.

Typing `/push-to-production` is the go-ahead, including the merge onto `main` and the merge into `production`. Do not ask again.

Keep the caller on the current branch and worktree. The local verification script checks out the pinned candidate in a separate temporary directory and removes it on exit.

The release pull request is from `main` to `production`. Nothing else targets `production`. The version commit lands on `main` before that pull request exists.

## Steps

1. **Preconditions.** `gh auth status` succeeds. `fly` (or `flyctl`) is on `PATH`, and `fly auth whoami` succeeds. The Fly config is `apps/shared/fly.production.toml` when that file exists, otherwise `apps/shared/fly.toml`. The root `package.json` lists `@changesets/cli` under `devDependencies`, and `.changeset/config.json` exists. Done when all of these hold. Stop and name whichever is missing. Do not install `fly`, log in, create an app, add the dependency, or run `pnpm dlx`.

2. **Main.** `git fetch origin main production`. Needs network. Non-zero: show the output and stop. `origin/production` missing: stop. Current branch is `git rev-parse --abbrev-ref HEAD`. Detached HEAD: stop. A dirty tree that blocks a pull or merge: stop and name it. Do not stash.

   Up to date means `origin/main` is an ancestor of `HEAD` (`git merge-base --is-ancestor origin/main HEAD`). Already true: continue.

   On `main` and behind: `git pull --ff-only origin main`. Done when it exits 0. Non-zero: show the output and stop. Do not merge, rebase, or reset `main`.

   On any other branch and behind: `git merge origin/main`. Done when it exits 0 and `origin/main` is an ancestor of `HEAD`. Conflicts or any other non-zero: show the output and stop.

3. **Version.** From the repo root, run the installed binary: `CI=true` and the repo's package manager `exec changeset version` (`pnpm exec` when `packageManager` or the lockfile is pnpm). Needs network only if the package manager itself does. Do not run a script that calls `pnpm dlx`. Do not pass `--snapshot`.

   `CI=true` applies the pending changesets without a prompt. The bump is whatever those files say. Done when the command exits 0. Non-zero: show the output and stop. Still waiting on input: stop. Do not open a pull request.

   If versioning changed manifests, refresh the lockfile with the project package manager (`pnpm install --lockfile-only` for pnpm). Stop on failure. Commit only the versioning changes and their lockfile updates. Message `Version packages`. A dirty path the command did not change: stop and name it. It changed nothing: no commit. Either way, this step is done before any pull request.

4. **Land on main.** The version commit, and the branch it sits on, are on `origin/main` before the release pull request.

   On `main`: `git push`. Needs network. Done when `origin/main` is this commit. Non-zero: show the output and stop.

   On any other branch, `HEAD` is already an ancestor of `origin/main`: this step is done. Otherwise `git push -u origin HEAD`. An open pull request into `main`: use it. Else `gh pr create --base main --head <branch> --title "Version packages"`. The body is the version commit's summary. Inspect the PR checks as described below. Once any reported checks pass, merge with `gh pr merge <number> --merge --match-head-commit <HEAD-sha>`. Stop on failure. Do not squash, rebase or delete the head branch. Then `git fetch origin main`.

   Only a merged PR starts Development in merge-triggered repositories. Do not wait for Development as a substitute for local checks.

   Done when `git merge-base --is-ancestor HEAD origin/main` (on `main`, `HEAD` is `origin/main`). The release pull request does not exist yet.

5. **Release PR.** Head is `main`. Base is `production`. Read the app deployment workflow and any promotion rules. Stop if they require a different source branch or do not deploy production. Do not open the pull request from the worktree's branch.

   `origin/main` is already an ancestor of `origin/production`: nothing to release. Match the deployment of the current production commit as in step 8. If it is `queued` or `in_progress`, `gh run watch` that run. `failure` or `cancelled`: `gh run view <id> --log-failed`, report **Deploy failed**, and stop. For a completed run verify the actual deploy job as in step 8 before step 9. With no matching run, report **No deploy**. **Healthy** → report **Already promoted**. Otherwise report **Unhealthy**. This step is done. Do not open a pull request.

   Otherwise, an open pull request from `main` into `production`: use it. Else `gh pr create --base production --head main --title "Release main to production"`. The body is the version this run committed, then `git log --oneline origin/production..origin/main`. Done when the pull request URL exists.

6. **Verify locally before promotion.** Read the open PR with `gh pr view <number> --json state,isDraft,isCrossRepository,headRefName,headRefOid,baseRefName,baseRefOid,statusCheckRollup`. Require a ready, same-repository PR from `main` to `production`. Record the full head and base SHAs.

   From the product root, run `bash "<skill-directory>/check-release.sh" "<headRefOid>" "<baseRefOid>"` using the helper beside this SKILL.md. It checks both remote refs and the prospective merge tree, rejects a cutover hold, installs frozen dependencies in a disposable checkout, runs the repository's `pnpm run check:release`, and checks the refs again. Use the project's documented local prerequisites. Never use hosted data or deployment secrets for tests.

   A missing script, failed install, skipped or failed suite, dirty tracked result, changed ref, conflicting merge or any nonzero exit means **Stopped**. Report the failing command and relevant output. Never substitute a GitHub result for this step. If a revision changes, repeat the complete verification on the new pair before merging.

   **PR checks for both merges.** A successful PR query with an empty `statusCheckRollup` is normal in deploy-only repositories. Continue without polling for nonexistent jobs. Wait for any checks that do exist to finish and require success. Stop on query errors, failed checks or unmet merge requirements. Never bypass repository rules.

7. **Merge.** Immediately re-read the PR fields from step 6. Require the same repository, branches and verified pair of SHAs, a ready open PR and successful reported checks. Merge only with `gh pr merge <number> --merge --match-head-commit <verified-head-sha>`. Stop if it fails or the PR did not merge. Never force, squash, rebase or delete `main`.

8. **Deploy.** Read the production merge SHA with `gh pr view <number> --json mergeCommit --jq .mergeCommit.oid`. Find the app deployment workflow for that merge, usually `deploy-app.yml`. It may run on a closed, merged PR or a production push. Match the exact merge SHA. Ignore other releases, Development and landing runs.

   Use `gh run list --workflow <file> --limit 50 --json databaseId,status,conclusion,url,displayTitle,event,headSha`. For merged-PR triggers require event `pull_request` and the exact run title `Deploy production at <merge-sha>`. For push triggers match `headSha` to the merge SHA. Allow up to five minutes for the run to appear. If absent, report **No deploy** with the merge SHA and relevant trigger filters. Watch the matching run with `gh run watch <id> --exit-status`. On failure or cancellation, inspect `gh run view <id> --log-failed`, report **Deploy failed** and stop. Never rerun or deploy manually.

   Inspect `gh run view <id> --json jobs` and require that the actual app deployment job ran successfully. A held or skipped deployment means **No deploy**, even if the workflow is green. Only then verify Fly.

9. **Health check.** Use `fly` against the config from step 1 (`-c` that file, or `-a` from its `app` field). Unfamiliar flag → `fly <cmd> --help`, never invent one. Run:

   - `fly status -c <config>`
   - `fly checks list -c <config>`
   - `fly machine list -c <config>`

   **Healthy** means every listed machine is `started`, and every health check is `passing`. No checks configured is fine if every machine is `started`. A machine still `starting`: wait and re-check. `failed`, `crashed`, or a check in `warning`/`critical` is not healthy.

   `min_machines_running` of 1 or more: at least that many machines are `started`. A fully stopped app is not healthy.

   `auto_stop_machines` without that minimum: a `stopped` machine is expected. Healthy then means no `failed`/`crashed` machines, and every machine that is `started` has passing checks. Do not start a stopped machine just to probe it.

   If not healthy: fetch recent logs without following, then report. Do not redeploy, roll back, or diagnose unless asked.

10. **Report** exactly one of:

   - **Released** — version, pull request into `main` if there was one, release pull request URL, merge SHA, workflow run URL, app name, hostname, machine count, check summary.
   - **Already promoted** — `production` already contained `main`, plus the health summary.
   - **No deploy** — merge SHA, and why deployment was skipped or absent.
   - **Deploy failed** — run URL and the failed log excerpt.
   - **Unhealthy** — which machines or checks failed, plus the log excerpt.
   - **Stopped** — which step, and the output.
