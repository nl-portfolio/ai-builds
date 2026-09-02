# my-brain

This folder is your persistent context. It exists so you stop re-explaining your
business, your goals, and your writing preferences at the start of every chat.

Point Claude at this folder and it reads itself in.

---

## How it works

There is no magic memory. What makes this work is that the facts live in files
instead of in a conversation that disappears. Every new chat starts by reading
`CLAUDE.md`, which is an index that tells Claude what to load and when.

Three rules keep it from rotting:

1. Facts live in exactly one file. No duplicating the same fact in two places.
2. Anything that changes over time gets a date on it.
3. Corrections are appended, never silently rewritten, so you can see what changed.

---

## How to wire it up

**If you use Claude Code or Cowork:** keep `CLAUDE.md` at the root of this folder
and attach `my-brain` to the session. It loads automatically.

**If you use claude.ai Projects:** paste the contents of `CLAUDE.md` into the
project's custom instructions, and upload the files in `context/` and `voice/`
to the project knowledge.

**If you use plain chat:** start the conversation with
`Read my-brain/CLAUDE.md and follow it before answering anything.`

---

## The file tree

```
my-brain/
|- README.md                     you are here
|- CLAUDE.md                     the entry point Claude reads first
|- maintenance.md                how to keep this current
|- context/
|  |- business.md                what the business is, how it makes money
|  |- offers.md                  services, pricing, delivery, what is retired
|  |- audience.md                who you serve, who you decline
|  |- goals.md                   current targets, dated
|  |- stack.md                   tools, where things live
|  \- people.md                  who is involved and what they own
|- voice/
|  |- writing-style.md           voice rules, banned words, formatting
|  \- snippets.md                reusable copy that should not be rewritten
|- log/
|  |- decisions.md               append-only record of choices and why
|  |- changelog.md               what changed in this folder, dated
|  \- open-questions.md          things Claude should ask you about
\- intake/
   \- onboarding-interview.md    the questions this was built from
```

---

## What goes where

| If it is... | Put it in... |
|---|---|
| A durable fact about the business | `context/` |
| A rule about how words get written | `voice/` |
| A choice you made and might second-guess later | `log/decisions.md` |
| A number that will be wrong in three months | `context/goals.md`, with a date |
| A thing Claude keeps guessing wrong | `log/open-questions.md` |

Notes from a single working session do not go in here. This folder holds what is
still true next quarter.
