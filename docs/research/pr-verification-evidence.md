# PR verification and reviewer evidence

Reviewed on 2026-12-22. Links pin the upstream revisions inspected. This review covers the instructions, without running the workflows.

**The best match for video evidence is pstack’s Benny automation.** Its bug-fix workflow requires recordings and screenshots before and after the fix. For everyday PRs, tstack has a concise reporting rule. Neither project supplies a general-purpose GitHub media uploader in the workflows reviewed here.

## What to borrow from Benny

[Benny](https://github.com/cursor/plugins/blob/559923e0c8236ab1ca43d0ccf56a634248053548/pstack/automations/benny/README.md#L1-L5) is a separately configured Cursor automation for Slack bug reports. Its instructions are outside the slash skills. These steps also work as a pattern for an ordinary PR.

1. **Define what the reviewer must see.** The [feature map](https://github.com/cursor/plugins/blob/559923e0c8236ab1ca43d0ccf56a634248053548/pstack/automations/benny/skills/reproduce-and-fix-issues/references/feature-map.example.md#L40-L52) names the screenshot, the interaction to record and an independent read-only check for the same outcome.
2. **Capture the failure before editing.** [Reproduce and review](https://github.com/cursor/plugins/blob/559923e0c8236ab1ca43d0ccf56a634248053548/pstack/automations/benny/skills/reproduce-and-fix-issues/SKILL.md#L163-L198) calls for two independent reproductions, a recording through the failure, a still of the broken state and exact steps. A separate reviewer checks that the failure is visible. Ambiguous footage leaves the bug unconfirmed.
3. **Repeat the same journey on the patch.** [Prove the fix and open a draft PR](https://github.com/cursor/plugins/blob/559923e0c8236ab1ca43d0ccf56a634248053548/pstack/automations/benny/skills/reproduce-and-fix-issues/SKILL.md#L267-L295) requires fresh media and the same underlying state check. The draft includes both sets of evidence, reproduction steps, cause, tests and checks for nearby regressions. [Capture files stay out of git](https://github.com/cursor/plugins/blob/559923e0c8236ab1ca43d0ccf56a634248053548/pstack/automations/benny/skills/reproduce-and-fix-issues/SKILL.md#L25-L30).
4. **If a PR already exists**, [verify the existing fix](https://github.com/cursor/plugins/blob/559923e0c8236ab1ca43d0ccf56a634248053548/pstack/automations/benny/skills/reproduce-and-fix-issues/references/verify-existing-fix.md#L32-L65) compares its base and patched build using the same environment and data. This also gives an agent a way to recover a missing baseline.

## How pstack verifies behavior

- **Choose the comparison that fits the change.** The [bug-fix playbook](https://github.com/cursor/plugins/blob/559923e0c8236ab1ca43d0ccf56a634248053548/pstack/skills/poteto-mode/playbooks/bug-fix.md#L7-L15) reruns the original reproduction in the affected interface and reports the failing and passing output. For a migration that should look identical, [visual parity](https://github.com/cursor/plugins/blob/559923e0c8236ab1ca43d0ccf56a634248053548/pstack/skills/poteto-mode/playbooks/visual-parity.md#L3-L11) locks baseline screenshots and checks pixel differences. The standard [PR playbook](https://github.com/cursor/plugins/blob/559923e0c8236ab1ca43d0ccf56a634248053548/pstack/skills/poteto-mode/playbooks/opening-a-pr.md#L5-L9) lists Verification among the headings and allows empty sections to be dropped.
- **Exercise the real path.** Start a usable app, drive it through the interface a user touches, capture the action and resulting state, and check side effects such as saved rows or written files. Keep the evidence through teardown and confirm it still exists. [create-verification-skill](https://github.com/cursor/plugins/blob/559923e0c8236ab1ca43d0ccf56a634248053548/pstack/skills/create-verification-skill/SKILL.md#L25-L40).
- **Check the evidence itself.** Prefer a repeatable comparison. For longer runs, record the decision, result and a pointer to a screenshot, trace or other artifact. Open each pointer and check that it supports the claim. The log stays local by default. [principle-prove-it-works](https://github.com/cursor/plugins/blob/559923e0c8236ab1ca43d0ccf56a634248053548/pstack/skills/principle-prove-it-works/SKILL.md#L9-L11) and [show-me-your-work](https://github.com/cursor/plugins/blob/559923e0c8236ab1ca43d0ccf56a634248053548/pstack/skills/show-me-your-work/SKILL.md#L44-L63).
- **Distinguish a recap from a recording.** [ketchup](https://github.com/cursor/plugins/blob/559923e0c8236ab1ca43d0ccf56a634248053548/pstack/skills/ketchup/SKILL.md#L37-L43) embeds existing screenshots and videos in the user update and flags missing captures. [ketchup-video](https://github.com/cursor/plugins/blob/559923e0c8236ab1ca43d0ccf56a634248053548/pstack/skills/ketchup-video/SKILL.md#L9-L29) turns existing evidence into a subtitled slideshow. Neither step publishes a recording of the interaction to GitHub.

## What tstack puts in the PR

- **Lead with the problem and fix.** Include a short Verification section with reproduction output, a temporary test result, a scenario run or before/after captures. If no permanent test qualifies, write `Tests kept: none` and show how the change was proved. Check the text and attachments for private details before submission. [file-pr](https://github.com/t3dotgg/tstack/blob/b4260d887cf22bd26617cdf86847138577d46414/skills/file-pr/SKILL.md#L24-L51).
- **Run the app for UI or runtime changes.** Attach screenshots when useful and upload is available. Verify review fixes before pushing. [full-stop](https://github.com/t3dotgg/tstack/blob/b4260d887cf22bd26617cdf86847138577d46414/skills/full-stop/SKILL.md#L22-L37) leaves the PR open for the user. [full-send](https://github.com/t3dotgg/tstack/blob/b4260d887cf22bd26617cdf86847138577d46414/skills/full-send/SKILL.md#L22-L48) checks that proof covers the latest diff and calls for re-verification after a rebase.

## Where this fits in this repository

The local [verification generator](../../skills/engineering/create-verification-skill/SKILL.md#L25-L40) already matches pstack’s instructions for collecting and preserving evidence. The [verification principle](../../skills/principles/principle-prove-it-works/SKILL.md#L8-L17) requires a direct check. The [PR template](../../skills/engineering/pr/SKILL.md#L158-L164) asks for before and after evidence. The missing step is deciding when to capture it and confirming reviewers can see it.

Capture the baseline during [fix-pr’s reproduction](../../skills/engineering/fix-pr/SKILL.md#L9-L13) or before changing existing behavior in [implement-pr](../../skills/engineering/implement-pr/SKILL.md#L7-L17). Both workflows allow review fixes after the initial check. Refresh affected evidence after those edits, before marking the PR ready. Keep temporary media outside the checkout so the broad commit steps in [fix-pr](../../skills/engineering/fix-pr/SKILL.md#L25-L29) and [implement-pr](../../skills/engineering/implement-pr/SKILL.md#L23-L27) leave it alone.

## Suggested instruction for an agent

> Before editing, name the observable result that separates success from failure. Capture the old behavior when it exists. Run the same steps on the final change with matching data and viewport.
>
> Use paired screenshots for layout. Record the action through the outcome when order, motion or timing matters. For a save, reopen the item and check the stored value. For nonvisual changes, include the command and relevant output. For a new flow, demonstrate the full path and state what you expected.
>
> Inspect the media. Replace any clip that misses the decisive moment. Check for private data. In the PR’s Evidence section, give the steps, observed results and links reviewers can open. Use the project’s approved upload destination and check the published links. If sharing is unavailable, report that gap and provide reproducible steps. If the behavior itself could not be checked, mark it unverified.

For example, a screenshot of a card in its new column proves its position at that instant. To demonstrate that moving it persists, record the drag, reload the board and show the card still in the new column. A useful PR caption would read “Before, reloading moved the card back to Inbox. After, it stays in Done.”
