## What it does

`analyze-video` turns recorded app feedback into a short explanation of what you want changed and a plan for checking the result. It matches the narration to the frames around each action so you can jump to the moment behind an interpretation.

## When to reach for it

Attach a walkthrough and type `/analyze-video`, or ask what the developer wants changed in the recording. You can point to a specific time range if only part of the recording matters.

## Prerequisites

Provide a playable recording or accessible link. Captions or a transcript help when the audio is hard to hear.

## What a timestamp can settle

Suppose you say “keep this selected” while pointing at **Assigned to me**. You open an issue, go back, and the list shows **All**. A useful reply could read like this.

> At 00:03, **Assigned to me** is selected. At 00:07, returning from the issue resets the filter to **All**. I understand you want the list to keep its filter when you go back.
>
> I'd reproduce that round trip, check how the list restores its filter, then test that both the selection and the visible issues survive the return.

## Common questions

**Can I send a silent recording?**

Yes. The reply explains what the frames show and flags any guess about what you meant. If two outcomes look plausible, you'll get a focused question.

**Will this change the app?**

The skill stops at the plan unless you also ask for implementation.

## It's working if

- The timestamps take you to the actions that explain the request.
- The plan respects corrections you made later in the recording.
- You can repeat the recorded steps and tell whether the proposed change worked.

## Where it fits

Use it on its own to clarify a request. [diagnosing-bugs](https://michalkow.github.io/skills/diagnosing-bugs) can investigate a symptom once you know what to reproduce. [prove-it](https://michalkow.github.io/skills/prove-it) checks the result after a change. See [ask-michal](https://michalkow.github.io/skills/ask-michal) for the full map.
