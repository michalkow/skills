## What it does

`delete-comment` reads every code comment in the repo and puts each one in one of four places: deleted, an issue for the hack it was covering, or an ADR. It does not fix those hacks. Whatever this change cannot delete stays behind a **ratchet** — a committed baseline an [automated check](https://michalkow.github.io/skills/dictionary/automated-check) fails if a comment count rises.

## When to reach for it

You invoke this by typing `/delete-comment` — the [agent](https://michalkow.github.io/skills/dictionary/agent) won't reach for it on its own. Name a path to limit the inventory; otherwise it is the whole repo.

| Your situation | Reach for |
| --- | --- |
| Comments restate the code, excuse a hack, or record a decision that should outlive the line they sit on | `/delete-comment` |
| A module is shallow and you want it deep | [improve-codebase-architecture](https://michalkow.github.io/skills/improve-codebase-architecture) |
| You are writing a decision down as you make it | [domain-modeling](https://michalkow.github.io/skills/domain-modeling) |

## Prerequisites

An Excuse becomes an issue, so `docs/agents/issue-tracker.md` has to exist. [setup-michalkow-skills](https://michalkow.github.io/skills/setup-michalkow-skills) writes it. A tree with no excuses does not need it. The first decision record creates `docs/adr/` on its own.

## Four comments, one ratchet

| Category | What it is | What happens |
| --- | --- | --- |
| Tautology | Repeats what the code already shows | Deleted |
| Stale | Describes code or behaviour that is no longer true | Deleted |
| Excuse | Lets a hack stay, and the hack is still there | Deleted, and an issue is filed for the hack. A suppression that an existing check still needs stays, with the issue filed anyway |
| Decision Record | An important, non-obvious decision | Moved into an ADR, then deleted |

The ratchet is what makes a partial pass safe. `comment-ratchet.txt` records how many comment lines each file still has. The check fails when that count goes up, or when a file that is not listed gains a comment. A count that fell is written down in the same change, so the baseline only shrinks. License headers, shebangs, and compiler directives are outside the inventory, so they are not swept and not counted.

## Common questions

**Will it delete license headers?**

No. License and SPDX headers, shebangs, and directives the compiler requires stay. So do strings that only look like comments, including Python docstrings.

**Does the lint fail while comments remain?**

No. Remaining comments are the baseline. The check fails a comment that is new, or a file whose comment count went up.

**Does it open the pull request?**

No. The diff stays uncommitted. The issues are filed; the hacks they name are not fixed in this run.

## It's working if

- You typed `/delete-comment`. Mentioning a comment in passing did not start it.
- Tautologies and stale comments are gone from the diff.
- Each excuse names an issue, and the hack is still in the code.
- Each decision record is an ADR, and the comment it came from is gone.
- The check passes. `comment-ratchet.txt` lists what remains.
- The reply states how many lines go if the baseline reaches zero.

## Where it fits

`delete-comment` is codebase upkeep, a reach-for-it-anytime standalone. It sits beside [improve-codebase-architecture](https://michalkow.github.io/skills/improve-codebase-architecture), which looks for shallow modules rather than comments, and [domain-modeling](https://michalkow.github.io/skills/domain-modeling), which is how a decision gets written down while you are still making it. [ask-michal](https://michalkow.github.io/skills/ask-michal) routes you over the whole set.
