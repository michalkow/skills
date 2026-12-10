## What it does

`app-deploy` puts one Deployment environment on Fly.io. With no argument that environment is always **development**, from `main`. Production runs only when you pass `production`, and then the tree is the `production` branch.

It imports that environment's secrets before the deploy. A zero exit from the deploy command is not success. The run is done when Fly reports the app **healthy** — machines in the expected state, health checks passing — or when it can name why that is not true.

## When to reach for it

You invoke this by typing `/app-deploy` — the [agent](https://michalkow.github.io/skills/dictionary/agent) won't reach for it on its own. Typing it is the go-ahead; it will not ask again. An argument names the environment: `/app-deploy production` deploys Production.

| Your situation | Reach for |
| --- | --- |
| Latest `main` should be what Development is running | `/app-deploy` |
| The `production` branch should go up by a deploy you run yourself | `/app-deploy production` |
| Development on `main` should go up, then that `main` should be merged to `production` and Production deployed the same way | [app-deploy-full](https://michalkow.github.io/skills/app-deploy-full) |
| You are on a feature branch you want live | Land it on that environment's branch first |
| `main` should become what Production is running, and CI migrates and deploys | [push-to-production](https://michalkow.github.io/skills/push-to-production) |
| Fly is not installed, you are not logged in, or the app has never been created | [wizard](https://michalkow.github.io/skills/wizard), or do that setup yourself |
| The deploy came back unhealthy, and you want to know why | [diagnosing-bugs](https://michalkow.github.io/skills/diagnosing-bugs) |
| The code is not built yet | [implement](https://michalkow.github.io/skills/implement) or [implement-spec](https://michalkow.github.io/skills/implement-spec) first |

## Prerequisites

The branch check always runs first. Development checks out `main`. Every other environment checks out the branch of the same name, then `git pull --ff-only`. Already up to date still continues. A dirty tree stops the run before any deploy.

The root `package.json` must define `app:secrets:<environment>` and `app:deploy:<environment>`. `fly` must be on your `PATH` and authenticated (`fly auth whoami`). The env file and Fly config those scripts name must already exist. If any of those are missing it stops and names which, rather than installing the CLI, logging you in, creating an app, or copying an env example.

## Secrets, then the deploy

Every environment gets its secrets imported before its image goes up, so the new release boots with that environment's current runtime values. The scripts are `pnpm app:secrets:<environment>` and then `pnpm app:deploy:<environment>`. The bare `app:deploy` script only prints the environment names and exits.

A **repair** is a lint, type, or compile error in the repo. The fix touches only the files the diagnostic names, leaves behavior unchanged apart from making that diagnostic pass, and the failed command runs again. Secrets that already succeeded stay as they are. The repair stays uncommitted, and the report names it.

**Serious** is everything else: missing or rejected secrets, auth, a missing Fly app, a lockfile failure, a migration the new code needs, or a fix that would change behavior. The run stops and tells you. This deploy does not migrate. Schema changes go through the Deploy app workflow, or through [push-to-production](https://michalkow.github.io/skills/push-to-production) when the target is Production.

## Healthy is the done signal

The deploy command returning 0 means Fly accepted the release, not that the process is serving traffic. After that, `fly status`, `checks list`, and `machine list` run against the config the deploy script names. **Healthy** is those three agreeing that the machines are up and the checks pass.

A machine still `starting` is waited out and re-checked. `failed`, `crashed`, or a check in `warning` / `critical` is **Unhealthy**, and the report includes a recent log excerpt. An unhealthy app is serious: the release stays where it is.

Scale-to-zero apps are still healthy when `auto_stop_machines` is on and `min_machines_running` is 0. A `stopped` machine is expected then, and the skill leaves it stopped.

## Common questions

**Which environment does `/app-deploy` deploy?**

Development, from `main`. Production runs when the argument is `production`, from the `production` branch. Any other name deploys only when the repo has both scripts for it (`staging`, `canary`). A name the scripts do not list stops the run.

**Does a successful deploy command mean the app is up?**

The run reports **Healthy** only after `fly` says so. The command can exit 0 while a machine is still `starting`, a check is `critical`, or the process crashed on boot.

**Will it deploy the branch I'm on?**

It deploys the environment's branch after a fast-forward pull. A feature-branch checkout is not what Fly gets. Development is `main`. Production is `production`.

**Will it fix a failed build?**

A lint, type, or compile error in this repo is a repair: it fixes that diagnostic and reruns the command that failed. Missing secrets, a bad login, a migration, or a change in behavior is serious, and the run stops and tells you.

**Will it create a Fly app, or migrate the database?**

Neither. It deploys the app the environment's Fly config already names, and it imports secrets from the env file that already exists. Migrations stay on the Deploy app workflow.

## It's working if

- You typed `/app-deploy`. It did not fire because you mentioned Fly in passing.
- With no argument it checked out `main`. With `production` it checked out `production`. Already up to date still continues.
- `pnpm app:secrets:<environment>` finished before `pnpm app:deploy:<environment>` started.
- A lint or build error was fixed in the named files, and the failed command ran again. The report lists that repair as uncommitted.
- A missing secret, auth failure, or migration stopped the run with a report, and nothing was migrated.
- After the deploy succeeds, it still runs `fly status` / `checks list` / `machine list` before claiming success.
- **Healthy** only appears when the machines are in the expected state and every check is `passing`.

## Where it fits

`app-deploy` is a reach-for-it-anytime standalone. It sits after the code is on the environment's branch, not inside the build chain.

Its neighbours are [app-deploy-full](https://michalkow.github.io/skills/app-deploy-full), which runs this skill on `main`, merges `main` into `production`, then runs it again as production; [push-to-production](https://michalkow.github.io/skills/push-to-production), which promotes `main` to `production` and watches the GitHub Actions deploy (that workflow migrates); [implement](https://michalkow.github.io/skills/implement) / [implement-spec](https://michalkow.github.io/skills/implement-spec), which produce that code; [wizard](https://michalkow.github.io/skills/wizard), which is how Fly gets set up when the preconditions are missing; and [diagnosing-bugs](https://michalkow.github.io/skills/diagnosing-bugs), which is the next move when the check comes back unhealthy. [ask-michal](https://michalkow.github.io/skills/ask-michal) routes you over the whole set.
