## What it does

`changeset-add` uses [prepare-changeset](https://michalkow.github.io/skills/prepare-changeset) to write or reuse pending release notes under the project’s rules. It leaves them uncommitted.

The bump is patch unless you name `minor` or `major`. The scope is this [session](https://michalkow.github.io/skills/dictionary/session) unless you name a git range. Both can appear together. `changeset version` is later. [push-to-production](https://michalkow.github.io/skills/push-to-production) runs it and ships. This skill does not. That command combines every pending file into one release and takes the highest bump.

## When to reach for it

You invoke this by typing `/changeset-add` — the [agent](https://michalkow.github.io/skills/dictionary/agent) won't reach for it on its own.

| Your situation | Reach for |
| --- | --- |
| This thread (or a named range) changed something a package consumer would notice | `/changeset-add` |
| You want a minor or major instead of patch | `/changeset-add` and name the bump |
| The existing work should go up as a PR | [open-pr](https://michalkow.github.io/skills/open-pr) prepares the entry during publication |
| You want CHANGELOG.md updated and versions bumped | [push-to-production](https://michalkow.github.io/skills/push-to-production) |

## Prerequisites

The repo must already use Changesets: `.changeset/config.json` exists. The [skill](https://michalkow.github.io/skills/dictionary/skill) will not initialise Changesets, invent ignored-package rules, or run `changeset version`.

## One pending file

The leading idea is **pending**. Each file in `.changeset/` is a claim about one consumer-facing behaviour. Version later folds those claims into a release; this skill only adds a claim, or refuses to.

The agent checks existing entries before writing. It records consumer-facing changes to versioned packages and follows local rules for empty entries on internal PRs. When a change reverts a pending note, the agent removes only a clearly matched note owned by the task.

## Common questions

**Does it update CHANGELOG.md or bump versions?**

No. It writes `.changeset/<id>.md` and stops. [push-to-production](https://michalkow.github.io/skills/push-to-production) runs `changeset version` later; that command combines pending files, takes the highest bump, and writes the changelog.

**Will it commit the file?**

No. The file is left uncommitted so you can review it, include it in a PR, or discard it.

**What is "this thread"?**

The files the agent changed in this session, plus edits you clearly made as part of it. Earlier commits on the branch and dirty files that predate the thread are ignored unless you name a git range.

## It's working if

- You typed `/changeset-add`. It did not fire because you mentioned a changelog in passing.
- The report names each pending file and its intended packages, or explains why no entry applies.
- CHANGELOG.md was not edited.
- Repeating the request for unchanged work creates no duplicate file.

## Where it fits

`changeset-add` is a reach-for-it-anytime standalone. It sits after the code is the code you want released, not inside the build chain.

Its neighbours are [push-to-production](https://michalkow.github.io/skills/push-to-production), which runs `changeset version` and ships; [implement](https://michalkow.github.io/skills/implement) / [implement-pr](https://michalkow.github.io/skills/implement-pr) / [fix-pr](https://michalkow.github.io/skills/fix-pr), which produce that code; and [pr](https://michalkow.github.io/skills/pr), which is the body of the PR that can carry the pending file. [ask-michal](https://michalkow.github.io/skills/ask-michal) routes you over the whole set.
