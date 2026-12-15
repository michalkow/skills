## What it does

`/app-deploy` releases one environment to Fly and verifies the deployed image and health. It defaults to Development from remote `main`. The [agent](https://michalkow.github.io/skills/dictionary/agent) investigates failures, applies routine fixes and continues without a second prompt.

## When to reach for it

You invoke the skill yourself. It never starts a deployment on its own.

| Goal | Command |
| --- | --- |
| Ship the latest remote `main` to Development | `/app-deploy` |
| Deploy the current Production branch alone | `/app-deploy production` |
| Deploy another configured environment | `/app-deploy staging` or `/app-deploy canary` |
| Promote tested changes through Production | [app-deploy-full](https://michalkow.github.io/skills/app-deploy-full) |

## Prerequisites

Use the app root with a configured Fly target, authenticated CLI and ignored environment file. Local releases use `pnpm app:release` with the selected environment. Older manual projects can use their existing secrets and deploy scripts. Apps managed by GitHub Actions keep their deployment workflow.

## How recovery works

A failed command triggers diagnosis. The agent checks the release journal, verifies the app and commit, repairs the cause and runs `pnpm app:release:resume` when the saved inputs still match. If a repair changes the remote source or saved configuration, it starts a fresh release for the same environment. It never resumes a full release from this command.

## Common questions

**My worktree has no env file. Do I need to copy it?**

The runner checks the primary checkout too. The agent can locate a matching file in another worktree and pass its path privately. Missing credentials still need a valid source.

**What if Fly times out after deploying?**

The agent checks whether the expected image reached Fly before trying another build. An older healthy image cannot satisfy the release.

**Will this promote my fix or migrate the database?**

No. A Production-only request stays on the Production branch. Changes that need promotion go through a full release. Local deployments require a compatible database.

**What if GitHub Actions skipped deployment because of a cutover hold?**

The agent checks what the hold covers. If it covers the workflow and the app guide separately permits manual releases, your direct command authorizes that manual deployment. The hold stays in place. A freeze that also covers manual releases still applies. Healthy machines running an older image do not count as a new release.

## It's working if

- Your current worktree and uncommitted changes stay intact.
- A recoverable failure leads to a repair and another verification attempt.
- The report identifies the target commit, app and health, or the precise blocker.

## Where it fits

Use this for one local rollout. [push-to-production](https://michalkow.github.io/skills/push-to-production) covers versioning and Actions deployment. [ask-michal](https://michalkow.github.io/skills/ask-michal) helps choose a release path.
