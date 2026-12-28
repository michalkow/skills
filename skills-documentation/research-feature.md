## What it does

`research-feature` looks for products that already solve the problem you're working on. It follows open-source code to the decision that controls the behavior and checks how competitors handle the same case. You get a recommendation for your project with links you can inspect before building.

## When to reach for it

Type `/research-feature` or ask how other apps handle a feature you're considering.

- Start with a description, such as `/research-feature revoking an invitation after the recipient has opened the link`.
- If you've already settled the feature in this thread, type `/research-feature` on its own.

## Prerequisites

The comparison needs access to public source repositories and the web. Project code and product notes help narrow the search to relevant competitors.

## Compare the same action

“Supports invitations” tells you little about revocation. What happens if a recipient opens an invitation, the owner revokes it, and the recipient then clicks Accept?

An open-source project's acceptance handler and tests can show where it checks for revocation. A competitor's help page might only describe the error the recipient sees. The report tells you which parts each source establishes and what to test in your own app.

## Common questions

**What if only proprietary products have the feature?**

You'll get the documented workflow and its limits. The report can suggest a way to implement it here while leaving the competitor's private design unknown.

## It's working if

- You can follow a link to the code, test or product documentation behind each important claim.
- You know which part of an existing solution fits your project and which assumption to test first.

## Where it fits

Use this before deciding how to build a feature. [research](https://michalkow.github.io/skills/research) covers broader questions that need a written research note. [prototype](https://michalkow.github.io/skills/prototype) tests a design choice in working code. See [ask-michal](https://michalkow.github.io/skills/ask-michal) for the full map.
