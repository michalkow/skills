---
name: council
description: Three flagship models from three providers review the work, iterating until they agree — without letting scope creep.
disable-model-invocation: true
---

# Council

Before an audit, address outstanding PR comments, fix known issues, and run
relevant checks. Give council the updated implementation; do not defer known
fixes until reviews return. If the user wants to discard the implementation
and explore new ideas, skip fixes to code being replaced.

Bring in three delegates to help with the user's request, usually for review
or feedback. Use one strong model from each of three different providers, at
high reasoning effort. If the user's instructions name council members, use
those. Otherwise use Claude Opus 5.5, GPT Sol 6.1, and Grok 4.7.

In T3 Code, use `orchestrator_capabilities` to resolve the models, then
`delegate_task` to start one delegate per model in parallel. Elsewhere, use
the harness's subagent tools. If you cannot reach three providers, or a named
member is unavailable, report it instead of substituting.

Give each delegate the same request and relevant context. Keep reviews and
feedback independent and read-only. Do not share one delegate's conclusions
with the others while they work.

## Code review rounds

1. **Pin the revision.** If the review includes uncommitted changes, capture
   the work in scope in a temporary local commit without moving the user's
   branch or changing their index. Give all three reviewers the same full
   commit SHA and, for a diff, the same base SHA. Ask each to review those
   exact commits, report the reviewed SHA, and score the work out of 10.
   Redo any review that used a different revision.
2. **Consolidate findings.** Wait for all three reviews before editing. Count
   the complete pass as one round. Merge duplicates into one list, keeping
   distinct issues even if only one reviewer raised them. Record disagreements
   and accept only justified fixes within the original scope. Stop when all
   three reviewers are satisfied.
3. **Fix and test.** Run targeted tests as you fix each accepted finding.
   Reserve full verification for the coordinator once all fixes are in place.
4. **Verify once per corrected revision.** Pin the combined fixes to a new
   commit and run the project's full checks once on that SHA. If a check
   fails, fix the failure, run targeted tests, and verify the new revision.
   Reuse passing results while the revision is unchanged.
5. **Start a fresh round.** Give the verified SHA to fresh delegates from
   all three providers. Have each independently review the entire change,
   including areas beyond the previous findings.

## Reporting

Summarize the consolidated findings, disagreements, and recommended next steps.
If the work ends in a pull request, put the results in the PR description.
Put this section before the model and harness line at the end:

```markdown
## Council review

Rounds: 2

| Delegate | Round 1 | Round 2 |
| --- | --- | --- |
| Claude Opus | 7/10 | 9/10 |
| GPT Sol | 8/10 | 10/10 |
| Grok | 7/10 | 9/10 |
```

If a delegate gives no score, write `no score`. Do not invent one.
If the PR is open, edit the description. Do not post a comment for this.
If there is no PR, put the same results in the final reply only.
