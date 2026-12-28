---
name: research-feature
description: Research how other products handle a proposed feature before building it. Use when asked who has built it already, how open-source projects implement it, or how competitors handle the same workflow.
---

# Research a feature

## Define the comparison

Use the feature description supplied with the call. Fill gaps from the current thread, using the latest decisions and dropping abandoned ideas. With no description, recover the feature from the discussion. If the target is missing or several interpretations would lead to different searches, ask one focused question.

Read the project's product notes and relevant code or tests when available. Identify the user, what they do, the expected result, what already works here and the decision still open. Pick a tricky case that distinguishes a real match from a feature with the same name. For example, can someone still use an invitation link after the owner revokes it?

## Find and verify precedents

Search public repositories and the web using the user-facing task, alternate product terms and underlying mechanisms. Keep private project details out of queries. Prioritize working open-source implementations. Also look for direct competitors serving the same users, including proprietary products. Compare each against the same scenario.

- **Open source.** Open the relevant files. Trace the action from the entry point through the code that decides the outcome to the resulting state. Check tests, issues or change history for the tricky case and limitations. Verify which version or edition contains the behavior. Link to the decisive symbols and tests at a pinned revision where possible. Check the license before suggesting code reuse.
- **Competitors.** Look for current first-party help pages, demos, release notes and API docs. Reconstruct the steps, defaults, limits and recovery behavior users can see. Cite the pages or demo timestamps. Treat internal mechanisms as unknown unless the vendor documents them.

Use search results and feature lists as leads. Check for contrary evidence, especially shipped behavior versus proposals and paid features missing from a public repository. If exact matches are scarce, search for the underlying operation in adjacent products and identify precisely where the analogy breaks.

Finish when each decision has evidence or a named gap and further searches repeat the same examples. If access or coverage is limited, say what you checked and what remains unverified. An unsuccessful search cannot establish that nobody has built it.

## Report before building

Lead with the feature as understood and the approach you recommend for this project. Even in a short answer, cover both the strongest open-source code path and the closest proprietary competitor's workflow. For either missing match, name what you checked and the gap. Link each finding to its evidence and label your inferences.

Explain what to reuse, adapt or avoid, the trade-off that matters here and the smallest test or prototype that could change the recommendation.

Return the findings in the conversation unless another format was requested. Start implementation only if the user also asked for it.
