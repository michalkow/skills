## What it does

`spec-to-feature` turns the current conversation into a [spec](https://michalkow.github.io/skills/dictionary/spec) and linked [tickets](https://michalkow.github.io/skills/dictionary/ticket), then implements them in dependency order. The whole feature stays in the worktree and on the branch where you started.

## When to reach for it

Type `/spec-to-feature` when you want to go from a discussion through implementation and review to a pull request. Only you can start it. If the tickets are already written, [implement-pr](https://michalkow.github.io/skills/implement-pr) can start from them directly.

## Prerequisites

Start in the intended worktree with an issue tracker configured through [setup-michalkow-skills](https://michalkow.github.io/skills/setup-michalkow-skills).

## One screen across several tickets

A filter, bulk actions and a new status column might each fit on their own. Together they can change how people scan a list. Before implementation, [frontend-design](https://michalkow.github.io/skills/frontend-design) assesses the combined change so the tickets share one layout decision.

## It's working if

- Each ticket starts after its blockers are resolved.
- The review covers the whole feature, including how the tickets work together.
- The pull request links the work and shows evidence from the integrated result.

## Where it fits

This workflow carries the discussion through to delivery. [prove-it](https://michalkow.github.io/skills/prove-it) verifies the final result before [open-pr](https://michalkow.github.io/skills/open-pr) publishes it. [ask-michal](https://michalkow.github.io/skills/ask-michal) helps you choose a starting point.
