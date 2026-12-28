## What it does

`investigate-traces` follows a real request through PostHog to find where an error, delay or missing workflow step first appears. It reads telemetry without changing the app or the PostHog project.

## When to reach for it

Type `/investigate-traces` or ask the agent to investigate a live incident in PostHog. Include the environment and approximate time, plus a trace link or request ID if available. For example, “Check why the Development import timed out around 14:10 Warsaw time today.”

## Prerequisites

The agent needs read access to the correct PostHog project and traces from the affected service.

## Common questions

**What if the connection opens on another app?**

The agent checks the project mapping before querying. If it cannot identify the project, a direct investigation asks for a link. An optional lookup during a fix returns to local diagnosis.

**Does an empty result mean the request succeeded?**

No. The agent checks service coverage in the same window and reports whether it could identify the request at all.

## It's working if

- You can locate the incident from a safe reference and UTC window.
- The report distinguishes the failing operation from downstream errors, retries and missing evidence.
- Raw request data stays out of the report.

## Where it fits

Use it alone for diagnosis. [fix-pr](https://michalkow.github.io/skills/fix-pr) can use its findings during a repair. [ask-michal](https://michalkow.github.io/skills/ask-michal) covers the other workflows.
