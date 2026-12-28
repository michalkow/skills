---
name: asking-with-docs
description: A short alignment pass on a change in a repo. Check the request against the docs, code, and ADRs, ask only the gaps, record decisions and optionally continue to an explicitly requested next step.
disable-model-invocation: true
---

The change is already describable. Check it against this repo, ask only the gaps, and leave a paper trail for whatever actually settled. Default to alignment only. Remember any explicit next action from the original request across question rounds. For example, “/asking-with-docs then /implement-pr” asks for implementation and a PR after alignment. “/asking-with-docs then /spec-to-feature” requests the full spec and ticket workflow. A feature description alone selects neither.

Call the Skill tool with "asking" for alignment only. Defer any continuation until the documentation step is complete. Before the round, read this repo's glossary, ADRs, docs, and the code the request touches — those are the sources a contradiction is judged against.

Call the Skill tool with "domain-modeling" for the paper trail. Record a term when one gets resolved, and offer an ADR only when its three gates all hold. Skip the scenario stress-test: this pass does not invent edge cases to interview. If the round settled nothing that belongs in `GLOSSARY.md` or an ADR, write nothing.

Restate the agreed brief and record any earned documentation before starting further work. With no requested next action, stop. Approving a recommendation does not expand scope.

If the user explicitly requested a next step and material questions are resolved, continue once, including after a zero-question round. Carry forward the brief, constraints, relevant sources and decisions without repeating the interview. Honor a later change or cancellation. Follow a user-named workflow as their explicit invocation. Never select an explicit-only command on the user's behalf. For a plain request to implement, do only the requested work. Creating tickets or publishing a PR requires that scope.
