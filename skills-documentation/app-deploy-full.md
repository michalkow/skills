## What it does

`/app-deploy-full` runs `pnpm app:release:full` to deploy remote `main` to Development and promote the verified tree through every configured environment. The [agent](https://michalkow.github.io/skills/dictionary/agent) owns recovery through Production health. Each environment must pass before the next promotion.

## When to reach for it

You invoke this skill yourself. One invocation covers the deployments, promotion PRs and routine recovery.

| Goal | Skill |
| --- | --- |
| Release through Production using the local runner | `/app-deploy-full` |
| Deploy one branch as it stands | [app-deploy](https://michalkow.github.io/skills/app-deploy) |
| Version the app and deploy through GitHub Actions | [push-to-production](https://michalkow.github.io/skills/push-to-production) |

## Prerequisites

Configure the Fly apps, ignored env files, remote branches and authenticated Fly and GitHub CLIs. Allow merge commits. The default chain goes from Development to Production. Staging and Canary join the chain when configured. Canary shares Production data. The release leaves versions unchanged. Database migrations require separate approval.

## How recovery works

The runner records each stage across worktrees. After a failure the agent checks `pnpm app:release:status`, fixes the cause and resumes the same full release. If a code fix lands on `main`, the new commit goes through Development again. Required reviews, branch protections and restrictions on manual releases still apply.

## Common questions

**What if the release needs database migrations?**

The agent checks each database and asks once for permission to run the pending migrations in the affected environments. If you already approved them for this release, it proceeds without asking again. It verifies each schema and continues automatically. If you decline, it stops before deploying incompatible code.

**If Development fails, do I have to tell it to continue?**

The agent investigates and retries automatically. A cold start may only need another readiness check. Production waits for verified Development health.

**What if the Production PR already merged?**

The runner verifies the merged tree and reuses completed work. An interrupted Production rollout can continue without another merge.

**Do I need Actions minutes?**

The local runner uses GitHub for PRs. It accepts a project with no checks and respects checks the repository requires. It leaves existing workflows alone. Older manual apps can use their existing deployment scripts.

**What if GitHub Actions skipped deployment because of a cutover hold?**

The agent checks what the hold covers. If it covers the workflow and the app guide separately permits manual releases, your direct command authorizes that manual deployment. The hold stays in place. A freeze that also covers manual releases still applies. Healthy machines running an older image do not count as a new release.

## It's working if

- You see the tested commit and health for each environment.
- A recoverable failure leads to another attempt without a follow-up prompt.
- The final report confirms Production health or names the remaining blocker and what is already live.

## Where it fits

Use this after the intended work reaches `main`. [ask-michal](https://michalkow.github.io/skills/ask-michal) can help choose between a single deployment, local promotion and an Actions release.
