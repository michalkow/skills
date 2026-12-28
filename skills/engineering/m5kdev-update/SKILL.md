---
name: m5kdev-update
description: Update an enrolled app to m5kdev@latest, or to a version the user named, finish migration guides and recover incomplete updates.
disable-model-invocation: true
---

# m5kdev Update

Finish the original version jump, including saved customizations, migration guides and verification. The CLI can write the target version before installation or verification fails.

The invocation authorizes the update and the conflict-resolution commit in step 5. Keep separate database and environment permissions intact.

**Version.** `latest`, unless the user named one. The npm package is `create-m5kdev`; the bin is `m5kdev`. Invoke `pnpm dlx create-m5kdev@<version>`.

## Migration docs

Migration steps come from the m5kdev docs. Read them here, in this order:

1. `~/Projects/m5kdev/apps/docs`
2. `https://github.com/michalkow/m5kdev/tree/main/apps/docs` when that folder is missing, or when it has no guide for the target version.

Guides are `docs/guides/*migration*.md`. A guide is in the jump when its frontmatter `migration.target_version` is greater than the current template version and less than or equal to the target. `docs/packages/cli.md` lists the order. A guide whose `migration.id` is already in `.m5kdev.json` `appliedMigrations` is already applied.

## Steps

1. **Preconditions.** Work in an enrolled consumer app with `.m5kdev.json`, Node 24+ and pnpm. Report missing prerequisites. Never run `init` or install Node or pnpm. Use a private scratchpad in the worktree-specific Git directory at `$(git rev-parse --absolute-git-dir)/m5kdev-update`, outside the tracked tree. Keep a progress file there and retire it on successful completion. Locate any unfinished run from the conversation or its saved progress first.
2. **Target and resume.** For a new run read `template.version` and pin the requested version or resolve `npm view create-m5kdev version` once. For a continuation retain the original start and target. Match the repo, worktree, branch, revision and changed paths against the saved plan. Check pending restoration, guides, installation and diagnostics even if the version already matches. If applied, resume the first unfinished task without invoking update again. If already at target with no unfinished run, go straight to verification in step 8. If an earlier unfinished run targets another version, finish or reconcile it before planning a new jump. If history is unclear, inspect the state diff, commit history and outstanding diagnostics before deciding. Never replay a possibly applied migration on guesswork.
3. **Record the jump.** Read the guides above. Save the original version, pinned target, checkout identity, starting commit, guide IDs and status, planned paths and pointer to the reapply list in the scratchpad. Update progress after each stage. Keep credentials out of the record. Use the pinned CLI's `doctor --json` to identify existing issues. Check its documented local configuration paths, including the Development fallback when supported. Resolve missing prerequisites before writing where possible.
4. **Clean tree.** A new write needs a clean `git status --porcelain`. Preserve unrelated edits. Never stash or discard user work. Expected edits from an applied update are inputs to recovery. Reconcile only those edits and pause on overlapping unknown changes.
5. **Preview.** Run `pnpm dlx create-m5kdev@<version> update --dry-run`. Resolve conflicts per [CONFLICTS.md](CONFLICTS.md), committing only those resolutions. Record the new commit and saved customizations, then preview again. Respect its Block cases and two-pass limit. Proceed only with a clean plan. Save the sanitized plan before applying.
6. **Apply once.** Run `pnpm dlx create-m5kdev@<version> update`. Pass `--yes`, `--platform` or `--skip-install` only when requested. Inspect the application result, changed paths and written state even after interruption or nonzero exit. If nothing was applied, correct a recoverable prerequisite and repeat preview before writing. If applied, record it immediately and use recovery below for outstanding work. If partially applied or uncertain, diagnose before any retry.
7. **Reapply.** Restore outstanding customizations from `<scratchpad>/m5kdev-reapply/LIST.md` alongside the new template changes. Check for an already restored edit before merging it again. Record each result or why it no longer applies.
8. **Guides and verification.** Check the updated `appliedMigrations` and saved progress against the original jump. Complete remaining guides in order, recording explicit exclusions. Respect local database ownership, environment and authorization rules. Run the pinned CLI's `doctor --full` and required project checks after repairs and guides. Honor an explicit skip-install request and disclose any resulting verification gap. Confirm the target, restored customizations and resolved diagnostics before marking progress complete.

## Recover and continue

- For failed installation, inspect the catalog, workspace and install diagnostics. Correct task-owned mistakes and run `pnpm install` when needed and allowed. For missing ignored configuration, look for the matching app's approved local or Development file in its primary checkout. Use the documented fallback or an authorized ignored local path. Verify app and environment without exposing values. Never copy Production credentials or overwrite existing configuration.
- Repair only within scope. Recheck the failed prerequisite or verification after a concrete change. Continue independent restoration and guide work when safe. Never loop on an unchanged error, silently remove a required check or rerun a completed write to obtain a zero exit.
- Report **Updated** with the version jump, conflicts, repairs, restoration decisions, guides and check results. **Already current** requires matching versions, no unfinished work and successful verification. **Blocked** names the applied state, sanitized failure, unfinished items and exact resume point, including the scratchpad location. Keep recovery material until completion. Remove only this run’s scratch files after verification.
