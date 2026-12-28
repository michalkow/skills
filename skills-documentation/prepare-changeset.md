## What it does

`prepare-changeset` checks a change against local release policy and pending entries. It returns paths for the caller to include in delivery or explains why no entry is needed.

## When to reach for it

Agents use this step during authorized PR work. Type `/prepare-changeset` to run it directly or use [changeset-add](https://michalkow.github.io/skills/changeset-add) to specify a range and bump.

## Common questions

**What about a PR with no package changes?**

A project may require an empty Changeset for internal work. The agent reuses the task's entry if present and creates one only when required. An unrelated empty file stays untouched.

## It's working if

- A second run for the same change adds no duplicate entry.
- The caller receives the pending paths and can verify them in the PR.
- Versions and changelogs stay unchanged.

## Where it fits

[open-pr](https://michalkow.github.io/skills/open-pr) handles publication. [ask-michal](https://michalkow.github.io/skills/ask-michal) lists the surrounding workflows.
