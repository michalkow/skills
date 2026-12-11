---
name: docs-first
description: Write the finished customer-facing docs for a future feature from a spec or this conversation, including the API reference, without changing application code.
disable-model-invocation: true
---

# Docs first

Write the product's **as-shipped** documentation for a change that is not in the code yet. As-shipped means the public pages read as the finished product: present tense, full navigation, the same depth as the guides already published. Application code stays as it is.

The run is done when the new and updated pages would pass as the help site after the spec ships, every operation in the known API shape has a lookup entry, and the only files changed are documentation.

## 1. Take the spec

The spec is the behavior the pages will describe.

| What you were given | What is the spec |
| --- | --- |
| A file, issue, or pasted spec | That document. The conversation fills only what it leaves open. |
| No separate spec, but the thread already decided the change | The decisions in this thread. Synthesize them. Do not open an interview. |
| The two disagree | The pointed-at spec wins where it speaks. Say what you dropped. |
| Neither | Stop. Name what is missing: the reader tasks, or the API shape. |

Pull the **API shape** out of the spec and the thread: operation names, who can call them, inputs, outputs, defaults, errors, auth, and examples already stated. A shape that will be implemented later is enough. An operation nobody stated stays out.

A hole the page cannot ship without — no task a reader could follow, or an API page with no way to authenticate — gets one short question. Carry forward answers already in the thread. Everything else the spec leaves unnamed stays out of the public pages and goes in the report.

Done when you can list the reader tasks, the API shape, and what is out of scope.

## 2. Match the pages that already exist

Read the repo's product-documentation rules (`docs/agents/product-documentation.md`, or the file `AGENTS.md` points at). Read `PROJECT.md`, `GLOSSARY.md`, and the ADRs that name the feature's terms. Then read the guide that will sit beside the new one, and the API reference that will sit beside the new one.

The customer-facing guide matches those product guides: audience, voice, headings, frontmatter, sidebar, locales, and the bottom FAQ when the siblings have one. In an app, organize around the reader's task and the screens they already use. Cover purpose, who can use it, prerequisites, numbered steps, expected result, limits, and recovery.

The API reference matches the fullest API reference already published in the repo, at that same level. In an app, that is the product's API guide: how to connect, authentication and permissions, one worked path, then each operation. When the published docs are framework module pages, follow `guides/module-documentation.md` and the closest `modules/<name>/api.md` — one path a caller can copy, then a lookup entry per public call. A sketch is not done.

Use the project's glossary terms and the labels the spec gives. Keep source paths and working notes out of the public pages.

Done when you can name the sibling pages and the directory the new pages belong in.

## 3. Write the as-shipped pages

Write into the public docs tree, in every locale that tree already maintains, the way a sibling guide is maintained. Match the translation voice of that sibling in each locale.

**Task guide.** Open with the outcome. Say when to use it, who can use it, and any prerequisite. Number the steps with the labels the spec gives. State the expected result, the limits, and web or mobile differences the spec includes. Link related guides instead of repeating them. Finish with the FAQ shape the sibling uses. For an error the spec names, say what the reader sees, what it usually means, what they can do, and when to contact support along the route the existing guides use.

**API reference**, when the shape has operations. Keep it on its own page, with its own navigation entry, separate from the screen walkthrough. Explain how to connect, authentication, and permissions. Open with one path that completes the reader's task, including a request and response taken from the shape. Then give every operation in the shape a lookup entry: exact name, caller, required and optional inputs, defaults and units, success shape, and errors the caller can act on. When two transports expose one operation, show how they correspond. Link back to the task guide.

Present tense throughout. The pages read as the product a customer has today.

Leave application code, tests, schemas, migrations, and config alone. A docs build that fails because it compares pages to code is reported; it is not fixed by implementing the feature.

Done when a reader of only these pages can follow the task and look up every operation in the shape, and the diff is documentation only.

## 4. Check the pages against the spec

Every sentence a reader could act on traces to the spec or the API shape. Where the shape is silent — a label, a code, a limit, a recovery — leave it out of the public page and name it in the report. Do not add an endpoint, an error code, or an empty reference section to look complete.

Run the repo's documentation build and the checks it prescribes for links, navigation, and locales. Fix failures that are about the pages themselves.

Report the pages written, the siblings they match, the operations covered, the holes left out of the public docs, and the check result. State that the application code was not changed.
