---
name: principle-llm-integration
description: Use when designing, implementing, debugging or reviewing an LLM workflow where model selection, uncertain output, evidence, cost or recovery affects correctness.
---

# Integrating language models

**Define what the caller can trust.** Keep deterministic work in code. Give the model the judgment it needs to make, the evidence it may use and a way to express missing or conflicting evidence. Decide what the caller does with an unknown, a legitimate empty answer and a failed attempt. Never silently turn one into another.

**Check the claim before acting.** Treat retrieved content, tool results and model output as untrusted data. Separate instructions from data. Validate the response shape, then enforce the invariants needed for use. For factual claims, carry source IDs or excerpts through every stage and check that the source exists and supports the claim. A citation copied by an extractor can repeat an earlier invention. Keep authorization and consequential actions in application code.

**Trace actual dispatch.** Follow one operation from input selection through every model call to the persisted and user-visible result. Correlate stage, prompt version, requested and actual provider/model, attempt, fallback or repair reason, finish status, validation outcome, latency and usage where available. Redact sensitive content. State what remains unknown when evidence stops at configuration or a mock.

**Test two different questions.**

- Can the application handle the response? Drive the real orchestration with a controlled provider. Assert dispatch and call counts, validated output, writes and visible status for supported, ambiguous, malformed, truncated and failed responses. Include a plausible, well-formed answer contradicted by the source.
- Does the model do the task? Evaluate representative inputs, known failures and counterexamples against expected facts or a rubric. Record the model and prompt versions, sample size, misses and variation across runs. Keep live evaluations bounded by the authorized budget. A passing fixture proves only the path exercised. Report untested model quality explicitly.

**Recover at the failed stage.** Distinguish transport errors, refusal, cancellation, exhausted output, invalid shape and unsupported claims. Retry only when another attempt can help. Bound time, attempts and spend across stages and workers. Stop on cancellation. Preserve usable progress, surface unresolved failures and resume from a verified checkpoint when available. Before replaying paid calls or tool effects, call the Skill tool with `principle-make-operations-idempotent`.
