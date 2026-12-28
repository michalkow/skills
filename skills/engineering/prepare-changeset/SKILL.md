---
name: prepare-changeset
description: Prepare or reuse pending Changesets for a requested release note or an authorized PR workflow in a Changesets repository. Return paths and skipped packages to the caller.
---

## Resolve policy before writing

Confirm the repo uses Changesets before writing. Otherwise return the missing prerequisite without initializing anything. Read the target repository's applicable instructions, local Changeset skill or guide, pending files (including untracked entries), configuration and package manifests. Apply the project's required generator, package grouping, bump and empty-entry rules first. If a distinct project-local `changeset-add` owns the procedure, check first for an existing task entry, follow that local procedure once and verify the result below. A symlink or copy of the shared wrapper is not a local override. Never invoke the global wrapper recursively.

Use the caller's scope. For a PR include the complete change against its actual base, review fixes, and outstanding task edits. For an explicit range use just that range. For a thread include its edits and related user changes, excluding unrelated earlier work. Respect an explicit bump allowed by the repo. Otherwise use the caller's requested default or patch.

## Reconcile pending entries

- Skip an empty scope. Identify versioned, non-ignored packages with changes their consumers will notice. For internal-only work, reuse or generate one empty entry when required by local policy. Otherwise return the reason to skip.
- Compare behaviors with all pending entries. Reuse an existing entry for this task, completing missing behavior or packages in place. Preserve unrelated notes. When a behavior is already covered elsewhere, return that path without duplicating it. Remove a reverted note only when ownership and the reversal are clear. Never delete unrelated notes.
- Use the repository generator when required. Otherwise choose a unique three-word lowercase hyphenated filename under `.changeset/` for a new entry. Use exact manifest names, one line per affected package, and one sentence per distinct consumer-facing change.

```markdown
---
"package-name": patch
---

Improved authentication error handling.
```

Check the actual file, package names, bumps, summary and any required local validation. Return paths created, reused, modified or removed and reasons for skips. Leave files uncommitted. The parent includes task changes in delivery. Never version, publish or update changelogs here.
