---
name: changeset-add
description: Prepare pending Changesets for this thread or a named Git range under the project’s release policy.
disable-model-invocation: true
---

Call the Skill tool with `prepare-changeset` for the specified Git range or, by default, this thread. Pass the requested bump (patch by default, minor or major when named). If there is no Skill tool, read that installed skill directly.

Report the returned paths or reason to skip, then stop. Leave the file uncommitted. This command never versions or publishes packages.
