---
name: code-review
description: Review a PR, branch, revision range or local changes against repository standards and the originating brief. Use for code review, including uncommitted implementation work.
---

Review one snapshot along two independent axes. **Standards** checks repository conventions. **Spec** checks the requested behavior. Keep the review read-only.

## Process

### 1. Pin the scope

Honor the requested scope and base. Otherwise infer them from the caller or checkout. Ask only when plausible choices would change what gets reviewed.

- **Existing PR or committed range.** Pin the actual base and head SHAs. For a PR or branch, use `git diff <base>...<head>` and `git log <base>..<head> --oneline`. Respect an explicitly supplied range. Exclude unrelated checkout edits.
- **Local implementation.** Use the caller's starting SHA and initial dirty state, or HEAD for uncommitted work alone. If the start is unknown and task commits exist, use the branch scope below or resolve the base first. Include task commits since the start. Inspect `git status --short --untracked-files=all`, `git diff --cached` and `git diff`. Compare the working tree to the pinned start with `git diff <start> -- <task paths>` and read relevant untracked files separately. Compare mixed files against the saved pre-task contents, excluding unrelated hunks. Include staged work even when later edits mask it. Never stage or commit just to run review.
- **Branch with local task edits.** Combine its committed range and the selected local changes above, checking their net effect from the merge base. Use the actual target branch or the repository default when unambiguous.

Resolve refs and check the complete selection before dispatch. If empty, say what was checked. Give both reviewers the same scope, commit list and snapshot. Reviewers in another checkout need a reachable commit or the complete sanitized task patch including new files. Do not send secrets. If files change during review, recheck affected changes before reporting.

### 2. Identify the spec source

Use the caller's brief, supplied spec or tickets first. Otherwise follow linked issues or a matching repo spec. Consult the local tracker guide only when needed. A concrete user request is a valid spec. If none is available, report the missing coverage and run Standards alone unless the user specifically requires a spec comparison.

### 3. Identify the standards sources

Anything in the repo that documents how code should be written, such as `CODING_STANDARDS.md` or `CONTRIBUTING.md`.

On top of whatever the repo documents, the Standards axis always carries the **smell baseline** below — a fixed set of Fowler code smells (_Refactoring_, ch.3) that applies even when a repo documents nothing. Two rules bind it:

- **The repo overrides.** A documented repo standard always wins; where it endorses something the baseline would flag, suppress the smell.
- **Always a judgement call.** Each smell is a labelled heuristic ("possible Feature Envy"), never a hard violation — and, like any standard here, skip anything tooling already enforces.

Each smell reads *what it is* → *how to fix*; match it against the diff:

- **Mysterious Name** — a function, variable, or type whose name doesn't reveal what it does or holds. → rename it; if no honest name comes, the design's murky.
- **Duplicated Code** — the same logic shape appears in more than one hunk or file in the change. → extract the shared shape, call it from both.
- **Feature Envy** — a method that reaches into another object's data more than its own. → move the method onto the data it envies.
- **Data Clumps** — the same few fields or params keep travelling together (a type wanting to be born). → bundle them into one type, pass that.
- **Primitive Obsession** — a primitive or string standing in for a domain concept that deserves its own type. → give the concept its own small type.
- **Repeated Switches** — the same `switch`/`if`-cascade on the same type recurs across the change. → replace with polymorphism, or one map both sites share.
- **Shotgun Surgery** — one logical change forces scattered edits across many files in the diff. → gather what changes together into one module.
- **Divergent Change** — one file or module is edited for several unrelated reasons. → split so each module changes for one reason.
- **Speculative Generality** — abstraction, parameters, or hooks added for needs the spec doesn't have. → delete it; inline back until a real need shows.
- **Message Chains** — long `a.b().c().d()` navigation the caller shouldn't depend on. → hide the walk behind one method on the first object.
- **Middle Man** — a class or function that mostly just delegates onward. → cut it, call the real target direct.
- **Refused Bequest** — a subclass or implementer that ignores or overrides most of what it inherits. → drop the inheritance, use composition.

The baseline also carries these **principle checks**, bound by the same two rules. Each line is a complete detector. Before reporting a borderline principle finding, call the Skill tool with the skill named on its line.

- **Inner Guard** — a null check, re-validation, or defensive try/catch on data a boundary already parsed. → delete it; validate at the boundary (`principle-boundary-discipline`).
- **Guard Over a Bad State** — a new check, retry, default, or swallowed error that makes a symptom vanish when the state should never exist. → fix what produced the state (`principle-fix-root-causes`).
- **Leftover Legacy** — a deprecated alias, re-export, adapter, or shim kept after its callers moved, with no ticket scheduled to delete it. → delete it in this change (`principle-migrate-then-delete`).
- **Hollow or Pinned Test** — a test that would still pass if the behavior broke, or would fail if only the internals changed. → rewrite it against the two imagined edits in `tdd`.
- **Synced Flags** — a second boolean or status field that must stay in sync with another, or one more branch on an existing chain; the sharper form of Repeated Switches. → encode the states in one structure (`principle-model-the-domain`).
- **Interchangeable IDs** — two parameters of the same primitive type that mean different things; the sharper form of Primitive Obsession. → brand them (`principle-type-system-discipline`).
- **One-Caller Layer** — a wrapper, adapter, or layer with one caller or one implementation, or module state where a local would do; the sharper form of Middle Man. → inline it, shrink the scope (`principle-minimize-reader-load`).
- **Unsafe Rerun** — a new script, job, migration, or setup step that breaks when run twice or after a crash halfway. → derive each step from the current state (`principle-make-operations-idempotent`).

#### Evidence for LLM changes

When a change affects an LLM workflow, call the Skill tool with `principle-llm-integration`. Trace the changed path through its consumers. Require evidence for each applicable question, even when there is no spec.

- **Dispatch** — Which provider and model actually receive each stage, including fallback and repair? Check the resolved settings, attribution and attempt counts. A configured model name alone cannot establish dispatch.
- **Validation** — What happens to malformed, truncated or plausible but unsupported output? Check provider shape, local invariants and source evidence before downstream use.
- **Failure handling** — Follow refusal, timeout, cancellation and exhausted retries to the caller. Check bounds on time and spend, partial writes and whether failure can appear as an empty success.
- **Recovery** — After interruption or duplicate delivery, what gets reused, repeated or reconciled? Check for duplicate charges and effects, including a lost response after remote acceptance (`principle-make-operations-idempotent`).

Cite the relevant code and supporting test, evaluation or redacted trace for each applicable point. Name what a mock covers and what still lacks runtime evidence. Report gaps separately from demonstrated defects. Keep the review read-only and use existing evidence for live behavior.

### 4. Run independent reviews in parallel

Use one read-only sub-agent per available axis. Tell both to review directly without invoking this workflow again or spawning further agents. If delegation is unavailable, perform separate passes on the same snapshot and disclose that limitation.

For LLM changes, include the evidence questions above in both briefs. Standards covers all applicable checks. Spec checks the requested outcomes against that evidence. Require each reviewer to return citations or explicit gaps within their axis.

**Standards sub-agent prompt** — include:

- The pinned scope, snapshot and commit list from step 1.
- The list of standards-source files you found in step 3, **plus the smell baseline from step 3** pasted in full — the sub-agent has no other access to it.
- The brief: "Report — per file/hunk where relevant — (a) every place the diff violates a documented standard: cite the standard (file + the rule); and (b) any baseline smell you spot: name it and quote the hunk. A principle check names a skill: call the Skill tool with it to confirm a borderline finding before reporting it. Distinguish hard violations from judgement calls — documented-standard breaches can be hard, but baseline smells are always judgement calls, and a documented repo standard overrides the baseline. Skip anything tooling enforces. Under 400 words."

**Spec sub-agent prompt** — include:

- The same pinned scope, snapshot and commit list.
- The brief or the path or fetched contents of the spec.
- The brief: "Report: (a) requirements the spec asked for that are missing or partial; (b) behaviour in the diff that wasn't asked for (scope creep); (c) requirements that look implemented but where the implementation looks wrong. Quote the spec line for each finding. Under 400 words."

If the spec is missing, skip the Spec sub-agent and note this in the final report.

### 5. Aggregate

Keep LLM evidence and verification gaps visible even when there are no findings. Separate actionable defects and hard violations from optional suggestions within each axis. Present the two reports under `## Standards` and `## Spec` headings, verbatim or lightly cleaned. Do **not** merge or rerank findings — the two axes are deliberately separate (see _Why two axes_).

End with a one-line summary: total findings per axis, and the worst issue _within each axis_ (if any). Don't pick a single winner across axes — that's the reranking the separation exists to prevent.

## Why two axes

A change can pass one axis and fail the other:

- Code that follows every standard but implements the wrong thing → **Standards pass, Spec fail.**
- Code that does exactly what the issue asked but breaks the project's conventions → **Spec pass, Standards fail.**

Reporting them separately stops one axis from masking the other.
