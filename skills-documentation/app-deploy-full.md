## What it does

`app-deploy-full` deploys development from `main`, merges `main` into `production`, then deploys production from the `production` branch. Both deploys are [app-deploy](https://michalkow.github.io/skills/app-deploy).

Development **healthy** is the gate. The merge starts only after that report, and the production deploy starts only after `production` contains `main`. The run is done when production is **healthy** on the far side of that merge.

## When to reach for it

You invoke this by typing `/app-deploy-full` — the [agent](https://michalkow.github.io/skills/dictionary/agent) won't reach for it on its own. Typing it is the go-ahead for both deploys and the merge; it will not ask again.

| Your situation | Reach for |
| --- | --- |
| Latest `main` should be Development, then that same `main` should be what Production is running, deployed by hand | `/app-deploy-full` |
| One environment only — Development, or the `production` branch as it already is | [app-deploy](https://michalkow.github.io/skills/app-deploy) |
| Packages should be versioned, and CI should deploy Production | [push-to-production](https://michalkow.github.io/skills/push-to-production) |
| `fly` or `gh` is missing, or the app has never been created | [wizard](https://michalkow.github.io/skills/wizard), or do that setup yourself |
| A deploy came back unhealthy, and you want to know why | [diagnosing-bugs](https://michalkow.github.io/skills/diagnosing-bugs) |

## Prerequisites

Each deploy needs what [app-deploy](https://michalkow.github.io/skills/app-deploy) needs for that environment: a clean tree at the start, `fly` authenticated, and both `app:secrets:<environment>` and `app:deploy:<environment>` in the root `package.json`.

The merge also needs `gh` authenticated and `origin/production`. When `.github/workflows/promotion.yml` exists, it must name `main` as the head that `production` accepts.

## The gate

**Healthy** on development is the gate in front of `production`. A development deploy that fails, or a repair still sitting uncommitted, leaves `production` untouched. The merge is a pull request from `main` to `production`, merged with a merge commit — or a no-op when `production` already contains `main`. Then `/app-deploy production` runs with the checkout on `production`.

Packages stay at their current versions. A version bump, and a production deploy that GitHub Actions runs, are [push-to-production](https://michalkow.github.io/skills/push-to-production).

## Common questions

**How is this different from `/push-to-production`?**

`/push-to-production` runs `changeset version`, merges `main` into `production`, and watches the GitHub Actions deploy. `/app-deploy-full` deploys development with `/app-deploy` first, merges the same way, then deploys production with `/app-deploy production`. It leaves versions where they are.

**How is this different from `/app-deploy production`?**

`/app-deploy production` deploys the `production` branch as it already is. It does not merge `main` into that branch, and it does not deploy development first. `/app-deploy-full` does both before that production deploy.

**Will it migrate the database?**

Neither deploy migrates. Schema changes stay on the Deploy app workflow. When the release has to migrate, use [push-to-production](https://michalkow.github.io/skills/push-to-production).

## It's working if

- You typed `/app-deploy-full`. It did not fire because you mentioned production in passing.
- Development was reported **Healthy**, from `main`, before anything merged into `production`.
- A development failure left `production` unmerged.
- The merge was a pull request from `main` to `production` with a merge commit, or `production` already contained `main`.
- The production deploy ran as `/app-deploy production` with the checkout on `production`, and **Healthy** is the last word.

## Where it fits

`app-deploy-full` is a reach-for-it-anytime standalone. It sits after the commits are on `main`, not inside the build chain.

Its neighbours are [app-deploy](https://michalkow.github.io/skills/app-deploy), which deploys one environment and stops, and [push-to-production](https://michalkow.github.io/skills/push-to-production), which versions and lets CI deploy Production. [ask-michal](https://michalkow.github.io/skills/ask-michal) routes you over the whole set.
