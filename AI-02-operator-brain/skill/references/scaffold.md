# Scaffold Templates

Every file bootstrap creates. All markdown, all plain relative paths, no import
syntax.

Fill from the interview answers. Where an answer was thin, write the section
with a `[to fill]` marker rather than inventing content. An invented fact is
worse than a visible gap.

Size budgets for every file are in `maintenance.md`, check 7. The one to hold
in mind while writing: `START-HERE.md` plus the four `1-about-me/` files plus
`3-what-i-know/index.md` must total under 2,000 words, because that set is read
at the start of every session forever.

```
START-HERE.md
paths.md
1-about-me/
    who-i-am.md
    my-work.md
    my-goals.md
    how-i-want-things-written.md
2-current-work/
    deliverables.md
3-what-i-know/
    index.md
    notes/
4-history/
    decisions.md
    progress.md
old-versions/
```

---

## `paths.md`

Created at bootstrap, alongside `START-HERE.md`. Updated in the same turn as
any create, rename, or move, not as an afterthought. Checked against the
write target before every write (operating rule 11): a tool's default save
location never silently substitutes for a confirmed path.

```markdown
# Paths

The confirmed root this system lives under, and where everything is. Updated
every time something is created, renamed, or moved. If this file and what is
actually on disk disagree, say so before writing anything.

**Root:** [confirmed folder path, set during bootstrap]

## Files and folders

| Path | Holds | Since |
|---|---|---|
| `START-HERE.md` | Entry point, operating priority, filing rules | [date] |
| `1-about-me/` | Identity, work, goals, standards | [date] |
| `2-current-work/deliverables.md` | Externally committed work | [date] |
| `3-what-i-know/` | Durable facts, indexed | [date] |
| `4-history/` | Decisions and progress, append-only | [date] |
| `old-versions/` | Superseded material, never deleted | [date] |
```

---

## `START-HERE.md`

```markdown
# Start here

This folder is my operator brain. Read this file first, then read the files it
points to. Read them, do not assume the contents.

**System version:** 1.0
**Set up:** [date]

**Operating priority:** [the one thing this system exists to serve, from stage 3]

## Read these every session

- `1-about-me/who-i-am.md`
- `1-about-me/my-work.md`
- `1-about-me/my-goals.md`
- `1-about-me/how-i-want-things-written.md`
- `3-what-i-know/index.md`

The index is a list of notes. Read the index every time. Open a note in
`3-what-i-know/notes/` only when it is relevant to what I am asking.

## Read these when relevant

- `2-current-work/deliverables.md`: what I owe other people, and when
- `4-history/decisions.md`: what I already decided and why. Do not reopen a
  settled decision without saying that is what you are doing
- `4-history/progress.md`: what has moved recently

## Task board

[path to the task board, or "none"]

## Filing rules

Low stakes (deliverable status, progress lines): write it, then tell me in one
line what you wrote.

High stakes (anything in `1-about-me/`, `3-what-i-know/`, or
`4-history/decisions.md`): show me the exact entry and where it goes, then wait.

Never: credentials of any kind. Sensitive detail without warning me first that
it will load into every future conversation.

Nothing gets deleted. Superseded material moves to `old-versions/` with a dated
note.
```

---

## `1-about-me/who-i-am.md`

```markdown
# Who I am

*Last updated: [date]*

## The short version
[name, role, background, what they are known for]

## How I work
[available time, how they want to be addressed, what makes a session useful]

## My constraints
[non-negotiables only. Things that cannot change, not things they would prefer]

## My preferences
[preferences, kept clearly separate from constraints]
```

---

## `1-about-me/my-work.md`

```markdown
# My work

*Last updated: [date]*

## What this is
[the business or role, specifically. Not a category]

## Who it serves
[the audience or customer, specifically]

## What success looks like
[revenue, outcome, or the user's own definition]

## People involved
[roles, not names, unless the user asked for names]

## What already exists
[files, tools, connected accounts, prior work worth reusing]
```

---

## `1-about-me/my-goals.md`

```markdown
# My goals

*Period: [period]. Last updated: [date].*

## Goals for this period
1. [goal]
2. [goal]

## Top priority right now
[the one that moves if only one can]

## Deliberately not doing
[what was named as out of scope. This field is what prevents drift]
```

---

## `1-about-me/how-i-want-things-written.md`

```markdown
# How I want things written

Applies to all output unless a specific task overrides it.

## Voice
[from stage 4. Include the liked example and the disliked example, quoted]

## Never
[words, constructions, formats, behaviors to avoid]

## Format
[length, structure, list and heading preferences]

## Done means
[the user's own definition of finished versus almost finished]

## When you are unsure
Ask before building anything that would be expensive to redo.
```

---

## `2-current-work/deliverables.md`

```markdown
# Deliverables

Work I have committed to someone else, with the date they are expecting it.

If nobody outside this folder knows the date, it is not a deliverable. It is a
task, and it belongs on the task board.

*Last updated: [date]*

## Active

| # | Deliverable | Owed to | Date | Status |
|---|---|---|---|---|

## Delivered

| Deliverable | Owed to | Delivered |
|---|---|---|
```

---

## `3-what-i-know/index.md`

```markdown
# What I know

One line per note. Read this list every session. Open a note only when it is
relevant.

Each note holds exactly one durable fact. Keep each summary under 15 words:
this file is read every time, so every word here is a recurring cost.

- [Short title](notes/note-filename.md): one-sentence summary of the fact.
```

---

## `3-what-i-know/notes/[note-name].md`

One fact per file. If the fact needs the word "and," it is two notes.

```markdown
# [Short title]

**Type:** [fact | preference | project | feedback]
**Added:** [date]
**Supersedes:** [filename, or "nothing"]

**The fact:** [one sentence, present tense, no hedging]

**What it changes:** [the behavior this should change. Not a description of
the fact restated]
```

---

## `4-history/decisions.md`

```markdown
# Decisions

Append-only, newest last. Never rewrite an entry. A decision that changes gets a
new dated entry saying it supersedes the old one.

All three fields are required. A choice with no reasoning is a preference, and
it belongs in `3-what-i-know/notes/` instead.

Format: [YYYY-MM-DD] DECISION: ... | REASONING: ... | CONTEXT: ...

---
```

---

## `4-history/progress.md`

```markdown
# Progress

Your assistant adds a dated line here whenever something moves. You do not need
to write in this file.

### [YYYY-MM-DD]
- [what moved, one line each]
```

---

## `old-versions/`

Created empty, with a single `README.md`:

```markdown
# Old versions

Nothing is deleted from this system. When a file is replaced or merged into
another one, the old copy lands here with the date and a note saying what
replaced it.

You can delete things from this folder yourself. Your assistant will not.
```

---

## `3-what-i-know/notes/` when empty

Created with a single `README.md` so the folder is not bare:

```markdown
# Notes

One file per durable fact. Your assistant creates these and links them from
`../index.md`. Read the index first; these are the detail behind it.
```
