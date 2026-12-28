## What it does

`fix-pr` takes a problem you described and **opens** a pull request with the fix. You tell it what is wrong — a symptom, a broken path, a wrong result — and it reproduces it, traces it to its **root cause**, applies the smallest change at that cause, typechecks as it goes, runs [code-review](https://michalkow.github.io/skills/code-review) at the end, commits, then opens a PR whose body is shaped by [pr](https://michalkow.github.io/skills/pr).

It does not implement a feature from a [ticket](https://michalkow.github.io/skills/dictionary/ticket) or a [spec](https://michalkow.github.io/skills/dictionary/spec), and it does not drive [tdd](https://michalkow.github.io/skills/tdd). The description of the problem is the input; the run is done when the PR contains every task-related change and its remote head matches local `HEAD`.

## When to reach for it

You invoke this by typing `/fix-pr` — the [agent](https://michalkow.github.io/skills/dictionary/agent) won't reach for it on its own.

| The work is… | Reach for |
| --- | --- |
| A problem you can describe, and it should go up as a PR | `/fix-pr` |
| A ticket or spec that should go up as a PR | [implement-pr](https://michalkow.github.io/skills/implement-pr) |
| A hard bug that resists a first glance | [diagnosing-bugs](https://michalkow.github.io/skills/diagnosing-bugs) |
| The code is already committed, and you only need a body | [pr](https://michalkow.github.io/skills/pr) |

## Prerequisites

`fix-pr` opens a PR from the branch you are on. Be on the branch you want reviewed before you start. If you are on the default branch, the run creates a branch first rather than opening a PR from `main`.

## Root cause, then the smallest change

The work is a **fix**, not a feature. Reproduce the problem, trace it back to the first place the system went wrong (through [diagnosing-bugs](https://michalkow.github.io/skills/diagnosing-bugs) when the repro doesn't make the cause obvious), and change only what the fix needs at that place. `principle-fix-root-causes` decides where that is: a guard where the symptom surfaced is the fix only when the state that triggered it is legitimate. The root cause is stated in the commit message and the PR body. Adjacent cleanup, a neighbouring refactor, a nicer API — none of that is the job.

The extra step, the same one [implement-pr](https://michalkow.github.io/skills/implement-pr) adds to [implement](https://michalkow.github.io/skills/implement), is that the run **opens** a pull request instead of leaving the commit sitting on the branch.

After testing and review fixes, [prove-it](https://michalkow.github.io/skills/prove-it) checks the final change. It repeats the original failure on the patched build and compares the results. [pr](https://michalkow.github.io/skills/pr) puts that evidence between the summary and the merge risk assessment.

[open-pr](https://michalkow.github.io/skills/open-pr) checks the existing branch and PR, prepares or reuses required release metadata and verifies the published diff. After a nested skill returns, the parent workflow resumes and includes its task-related outputs, even when the nested skill leaves them uncommitted. Documentation, generated artifacts, and review fixes belong in that same delivery; unrelated pre-existing changes are preserved.

The run creates or updates a draft PR, verifies its remote head against local `HEAD`, checks its diff and remaining task-related changes, confirms the evidence links work, then marks it ready. An existing PR alone is not the completion criterion.

## Common questions

**Does a repair require PostHog?**

No. When trace access is available and the error would benefit from live evidence, [investigate-traces](https://michalkow.github.io/skills/investigate-traces) can narrow the failure. Local diagnosis continues if the project is ambiguous or the data is missing.

**How is this different from `/implement-pr`?**

`implement-pr` builds a ticket or spec, driving `/tdd` at the seams. `fix-pr` takes a described problem, finds its root cause, and fixes it there. Both review, commit, and open a PR with a body shaped by `/pr`.

**How is this different from `/diagnosing-bugs`?**

`diagnosing-bugs` is the hard-bug loop: a tight red feedback loop before any theory. Reach for it when you do not yet know why it is broken. `fix-pr` is for when you already know the problem and want the fix shipped as a pull request; it calls `diagnosing-bugs` itself when the cause is not obvious from the repro.

**Does this open the PR, or does `/pr`?**

This workflow uses `/open-pr` to publish. `/pr` only shapes the body.

**What if I am on `main`?**

The run creates a branch first, then opens the PR from that branch. Prefer starting on the branch you want reviewed.

## It's working if

- The [session](https://michalkow.github.io/skills/dictionary/session) opens by restating the problem you described, rather than asking what to build.
- You can see Skill tool calls for `principle-fix-root-causes`, `code-review` and `pr`, and none for `tdd`.
- The diff is the smallest change at the root cause, and the PR body names that cause.
- The run reaches a commit without you prompting it to carry on, then a pull request exists with a Summary / Evidence / Merge Danger body.
- You get a PR URL back, not just a commit hash.
- The PR contains required release metadata, documentation, generated artifacts, and review fixes, with no task-related changes left outside it.
- Its remote head matches local `HEAD` before it is marked ready.

## Where it fits

`fix-pr` is a **reach-for-it-anytime standalone** on the "something's broken" on-ramp: the problem is already described, and it should ship as a pull request.

Its neighbours are [implement-pr](https://michalkow.github.io/skills/implement-pr), the same close-out for a ticket rather than a described problem; [diagnosing-bugs](https://michalkow.github.io/skills/diagnosing-bugs), the hard-bug loop when you do not yet know why it is broken; and [pr](https://michalkow.github.io/skills/pr), the body format it uses when it opens.

[ask-michal](https://michalkow.github.io/skills/ask-michal) is the router over the whole set when you are not sure which flow you are in.
