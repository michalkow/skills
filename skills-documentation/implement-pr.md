## What it does

`implement-pr` builds from a [ticket](https://michalkow.github.io/skills/dictionary/ticket), a [spec](https://michalkow.github.io/skills/dictionary/spec), or an agreed plan and opens a pull request. It uses [tdd](https://michalkow.github.io/skills/tdd), checks types as it goes and runs [code-review](https://michalkow.github.io/skills/code-review) on the complete change.

When the feature materially changes an existing screen, [frontend-design](https://michalkow.github.io/skills/frontend-design) reassesses the whole screen before implementation. The scope stays fixed. The assessment identifies the primary task and which controls or details should stay visible.

## When to reach for it

You invoke this by typing `/implement-pr` — the [agent](https://michalkow.github.io/skills/dictionary/agent) won't reach for it on its own.

| The work is… | Reach for |
| --- | --- |
| A ticket (or a small spec) that should go up as a PR | `/implement-pr` |
| A problem you can describe, and it should go up as a PR | [fix-pr](https://michalkow.github.io/skills/fix-pr) |
| The same work, and a commit on the current branch is enough | [implement](https://michalkow.github.io/skills/implement) |
| A whole spec, tickets with blocking edges, one integration branch | [implement-spec](https://michalkow.github.io/skills/implement-spec) |
| The code is already committed, and you only need a body | [pr](https://michalkow.github.io/skills/pr) |
| One concrete behaviour, test-first, with no spec | [tdd](https://michalkow.github.io/skills/tdd) directly |

## Prerequisites

`implement-pr` opens a PR from the branch you are on. Be on the branch you want reviewed before you start. If you are on the default branch, the run creates a branch first rather than opening a PR from `main`.

If the tickets came from [to-tickets](https://michalkow.github.io/skills/to-tickets), the tracker they live on was configured by [setup-michalkow-skills](https://michalkow.github.io/skills/setup-michalkow-skills).

## From review to pull request

After testing and review fixes, [prove-it](https://michalkow.github.io/skills/prove-it) checks the final change. It demonstrates a new feature against its expected outcome or compares existing behavior before and after the change. [pr](https://michalkow.github.io/skills/pr) puts that evidence between the summary and the merge risk assessment.

[open-pr](https://michalkow.github.io/skills/open-pr) checks the existing branch and PR, prepares or reuses required release metadata and verifies the published diff. After a nested skill returns, the parent workflow resumes and includes its task-related outputs, even when the nested skill leaves them uncommitted. Documentation, generated artifacts, and review fixes belong in that same delivery; unrelated pre-existing changes are preserved.

The run creates or updates a draft PR, verifies its remote head against local `HEAD`, checks its diff and remaining task-related changes, confirms the evidence links work, then marks it ready. An existing PR alone is not the completion criterion.

## Common questions

**How is this different from `/implement`?**

`implement` ends at a commit on the current branch. `implement-pr` also reassesses substantial screen changes and publishes the work for review.

**Does this open the PR, or does `/pr`?**

This workflow uses `/open-pr` to publish. `/pr` only shapes the body. After `/implement` you still have to ask for a PR (and the agent will reach for `/pr` when it writes the body). After `/implement-pr` the PR is already open.

**What if I am on `main`?**

The run creates a branch first, then opens the PR from that branch. Prefer starting on the branch you want reviewed, the same as with `implement`.

## It's working if

- The [session](https://michalkow.github.io/skills/dictionary/session) opens by reading the ticket or spec and restating what it will build, rather than asking you what to build.
- You can see Skill tool calls for `tdd`, `code-review`, and `pr`.
- The run reaches a commit without you prompting it to carry on, then a pull request exists with a Summary / Evidence / Merge Danger body.
- You get a PR URL back, not just a commit hash.
- The PR contains required release metadata, documentation, generated artifacts, and review fixes, with no task-related changes left outside it.
- Its remote head matches local `HEAD` before it is marked ready.

## Where it fits

`implement-pr` is the build step of the main chain when the work should ship as a pull request:

```txt
grill-with-docs → to-spec → to-tickets → implement-pr → retro
```

[spec-to-feature](https://michalkow.github.io/skills/spec-to-feature) also creates the spec and tickets when you start from a conversation.

[ask-michal](https://michalkow.github.io/skills/ask-michal) is the router over the whole set when you are not sure which flow you are in.
