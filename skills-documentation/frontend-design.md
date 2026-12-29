## What it does

`frontend-design` helps you decide what people should see first. On an existing screen it starts with the task and the information people need to complete it. On a brand-led page it develops a visual direction from the subject and audience.

## When to reach for it

Type `/frontend-design` or let the [agent](https://michalkow.github.io/skills/dictionary/agent) invoke it when designing a page or changing how a screen works. Use [prototype](https://michalkow.github.io/skills/prototype) when you want to try several alternatives before choosing one.

## Progressive disclosure in practice

Imagine adding error reports to an import history. People scanning the list need the file name, failure count and retry action together. They need individual row errors only when investigating a file. An expandable row keeps those details nearby and leaves room to compare files. If a retry is blocked, the reason stays visible even when the row is closed.

## It's working if

- You can find the primary action and compare records without opening each one.
- You can expand details and still tell which record they belong to.
- The new controls look and behave like the rest of the product.

## Where it fits

[spec-to-feature](https://michalkow.github.io/skills/spec-to-feature) and [implement-pr](https://michalkow.github.io/skills/implement-pr) use this assessment before substantial changes to existing screens. [prove-it](https://michalkow.github.io/skills/prove-it) checks the result in the running product. [ask-michal](https://michalkow.github.io/skills/ask-michal) helps you choose a workflow.
