## What it does

`prove-it` checks the final change and collects **evidence** a reviewer can inspect. It pairs an action with an observable result. A new feature gets a demonstration against the expected outcome. A fix gets the same reproduction before and after the patch.

## When to reach for it

Type `/prove-it` to verify existing work. The [agent](https://michalkow.github.io/skills/dictionary/agent) can also invoke it automatically. Implementation and fix workflows call it after testing and review fixes, before opening a PR. It works without a PR too.

## What counts as evidence

| Change | Evidence |
| --- | --- |
| Layout | Full-page screenshots at matching viewport sizes and states |
| Interaction | A short recording through the result, such as dragging a card and reloading the board |
| CLI | Command, output, exit status and any files the command produced |
| API | Sanitized request, response and relevant state changes |
| Background job | A controlled input and an independent read of the outcome |
| Performance | Comparable measurements on the same workload |

For example, a CSV exporter printed `Exported 3 rows` and exited successfully both before and after a fix. Reading the file back showed the difference. The old version split `Portland, OR` into two fields. The new version preserved the city as one field.

## What a full-page check catches

An expanded error report can push the retry button behind a sticky footer. For UI changes, the check covers the whole page at each affected size with realistic data volumes, relevant sections expanded and failure states exercised. Independently scrolling lists get separate views when the full-page image misses their contents.

## It's working if

- You can repeat the check and tell which observation would expose a regression.
- The evidence shows what happens below the fold and identifies any state that could not be checked.
- The recording shows the decisive action and its outcome, or the execution output answers the question directly.
- A missing attachment is disclosed separately from an unverified claim. Local paths stay out of the PR.

## Where it fits

[create-verification-skill](https://michalkow.github.io/skills/create-verification-skill) teaches an agent how to drive a particular app. `prove-it` uses that knowledge when available and hands evidence to [pr](https://michalkow.github.io/skills/pr) for the description. [ask-michal](https://michalkow.github.io/skills/ask-michal) helps choose the surrounding workflow.
