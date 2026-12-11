## What it does

`docs-first` writes the customer-facing help for a feature that is not in the code yet, as the pages will read once the [spec](https://michalkow.github.io/skills/dictionary/spec) has shipped. Guides and the API reference land in the product's real docs tree, in the voice and at the depth of the pages already there.

The pages are present tense and complete, including a lookup entry for every operation in the API shape you already have. Application code is left untouched. The report back to you is where anything the spec never stated is named.

## When to reach for it

You invoke this by typing `/docs-first` — the [agent](https://michalkow.github.io/skills/dictionary/agent) won't reach for it on its own.

| Where you are | What to run |
| --- | --- |
| You have a spec, or the thread has already settled the change, and you want the finished help and API reference before any code | `/docs-first` |
| The help site is missing or still describes the starter, and the behavior is already in the app | [m5kdev-setup-documentation](https://michalkow.github.io/skills/m5kdev-setup-documentation) |
| A shipped feature changed and the guides should follow it | The project's own documentation rules |

## Prerequisites

A product repo whose public docs already show the voice to match: task guides and, when the feature has an API, an API reference. The skill reads the repo's [AGENTS.md](https://michalkow.github.io/skills/dictionary/agents-md) and its product-documentation rules, then writes into that docs tree and its existing locales.

It also needs a spec. Point it at a file or an issue, or invoke it in the thread where the change was decided. With neither, it stops and says what is missing.

## As-shipped

The word for the output is **as-shipped**. A reader of the help site cannot tell the feature is still ahead of the code. There is no planned-work banner, no empty API section, and no operation invented to fill a gap in the shape.

A task guide follows the product's existing guides: when to use it, who can, the steps with the labels from the spec, the result, the limits, and the same FAQ shape as the page beside it. The API reference follows the fullest reference already published — in an app, the product's API guide; in the framework repo, the module pages — one worked path, then a lookup entry per call in the shape you supplied.

## Common questions

**Will it implement the feature while it writes the docs?**

The diff is documentation only. Tests, schemas, and application code stay as they are. A docs check that fails because the feature is not in the code yet is reported, and the feature is not built to make the check pass.

**The public pages will describe something the app cannot do yet. Is that intended?**

Yes. That is the point of writing them first: you read the finished help, including the API reference, and the implementation follows those pages later. Say so in review. The pages themselves read as the current product.

## It's working if

- The new pages sit in the same navigation, voice, and locales as the guides already published.
- A reader can follow the task and look up every operation you had already specified.
- Nothing in the public docs was filled in from a guess.
- Application code is unchanged.

## Where it fits

A step on the main flow, after the change is decided and before [implement](https://michalkow.github.io/skills/implement), when the help site should show the feature first. [to-spec](https://michalkow.github.io/skills/to-spec) is the spec it can take; it can also take the thread itself. [m5kdev-setup-documentation](https://michalkow.github.io/skills/m5kdev-setup-documentation) is the other docs skill: first guides from behavior the app already has. [ask-michal](https://michalkow.github.io/skills/ask-michal) maps the available skills.
