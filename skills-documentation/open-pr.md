## What it does

`open-pr` publishes existing work to one pull request. It checks the complete change, reuses current verification and confirms that the intended files reached the remote branch. It leaves merging to you.

## When to reach for it

Type `/open-pr` or ask the agent to open or update a PR. Say “as a draft” to keep it in draft. For a description alone use [pr](https://michalkow.github.io/skills/pr).

## Prerequisites

You need a Git repository, work to publish and permission to push the branch and manage the PR.

## Common questions

**Will it commit my other changes?**

It checks both staged and unstaged work and isolates the requested files and hunks. When scope is unclear, it asks before publishing.

**What if a PR is already open?**

It checks the repository and both branches, updates the matching PR and preserves existing human edits. Repeating the request should leave one PR and one set of release notes.

## It's working if

- You get the PR URL, verified head, draft status and check results.
- The published diff includes new task files and required release metadata.
- Any missing evidence is explained before readiness is claimed.

## Where it fits

[implement-pr](https://michalkow.github.io/skills/implement-pr) and [fix-pr](https://michalkow.github.io/skills/fix-pr) hand their completed changes to this step. [ask-michal](https://michalkow.github.io/skills/ask-michal) helps choose the starting point.
