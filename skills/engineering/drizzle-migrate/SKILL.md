---
name: drizzle-migrate
description: Generate and apply Drizzle migrations using the repository's permitted workflow and verified database target.
disable-model-invocation: true
---

# Drizzle Migrate

## Check policy before writing

Read the applicable root and package instructions, referenced migration guide, package scripts and Drizzle config. Resolve who may generate, who may apply, which environments are allowed and whether SQL edits or rename decisions are permitted. Follow project restrictions throughout, including recovery. When generation belongs to the user and a file is needed, give the exact local command and wait for their result before continuing. Never generate on their behalf.

Use the documented workspace scripts, normally `drizzle:generate` and `drizzle:migrate` in the server package. Prefer an explicit project alias when prescribed. Verify the actual database and environment behind the selected scripts without printing secrets. A direct request covers permitted generation and migration for the intended target. Never infer Production consent from a default configuration or a PR request. Require explicit authorization for Production or a shared Production database. Resolve ambiguity before running migration commands. Stop with the missing prerequisite if an allowed script or target cannot be established. Never override connection settings to bypass policy.

## Steps

1. **Generate.** Run the allowed generator once when needed. For a rename prompt follow the project's decision rule. Ask when required or intent is unclear, explaining the data consequences. On failure stop before applying. Inspect generated changes and all pending migrations for the selected target, even when generation reports no schema changes. Get approval for unapproved destructive or irreversible operations before executing them.
2. **Apply.** Reconfirm the script and target, then run the allowed migration command. Verify migration status with the project's checks. Never substitute raw SQL, a schema push or a different database.
3. **Recover.** For connection, credentials or config errors, diagnose the prerequisite without editing SQL. For SQL errors, check applied history and partial execution first. Never edit applied or shared history, snapshots or journal entries. When SQL edits are forbidden, follow the documented recovery workflow or report the blocker. Only when policy allows edits and the failed migration is confirmed wholly unapplied and private, consult [sql-fixes.md](sql-fixes.md). Review the proposed change, get approval for irreversible steps and retry migration only after a concrete repair. Stop on repeat failure.
4. **Report.** Give the verified environment, files generated and applied, verification result and any pending work. For a blocker identify the precise policy, missing permission or sanitized error and the next safe step.
