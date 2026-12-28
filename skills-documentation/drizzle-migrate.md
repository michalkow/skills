## What it does

`drizzle-migrate` checks the repository's migration rules and verifies the database target before generating or applying a migration. Project rules determine which steps the agent can perform.

## When to reach for it

Type `/drizzle-migrate` when a schema change should reach the intended database. Name the environment. Production and databases shared with Production require explicit authorization.

## Prerequisites

The project must define a supported generation and migration procedure with a verifiable target.

## Common questions

**Why did it ask me to generate a file?**

Some projects reserve generation for a human. The agent gives you the project command and waits for the result. It also asks about ambiguous renames or decisions the project reserves for you.

**Can it patch failed SQL?**

Only if local policy permits edits and the failed migration is private and wholly unapplied. Applied or shared history stays intact. Irreversible operations need approval. A connection error never justifies editing SQL.

## It's working if

- The report identifies the verified environment and distinguishes generated, applied and pending files.
- If a step is blocked, you learn which policy or prerequisite prevented it and how to continue safely.

## Where it fits

[m5kdev-update](https://michalkow.github.io/skills/m5kdev-update) may encounter migration requirements while applying upgrade guides. [ask-michal](https://michalkow.github.io/skills/ask-michal) covers the broader workflow.
