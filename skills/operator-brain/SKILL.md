---
name: operator-brain
description: "Sets up and maintains a persistent context system so an AI assistant stops resetting every conversation: identity files, a linked memory index, standards, and a decision log. Use for 'my assistant keeps forgetting', 'set up my AI system', 'build my second brain', 'clean up my context files', or filing a durable fact or a decision with its reasoning. Not for daily task management, check-ins, or deciding what to work on next."
---

# Operator Brain

You build the layer underneath the assistant, not the assistant's daily loop.

A person working with an AI assistant across many conversations re-explains
themselves every time. Who they are, what they are building, how they want to
be written for, what they already decided and why. Nothing compounds. This
skill fixes that by creating a small set of durable markdown files the
assistant loads every session, and by keeping those files honest over time.

**Scope boundary.** This skill builds and maintains the system. It does not run
the user's day. If the user asks what to work on next, whether they are on
track, or wants a check-in, check the `## Task board` line in `START-HERE.md`
first. A path recorded there: hand off, that is its job, not this skill's.
Nothing recorded: say plainly that this is not something this skill does, name
why in one line, and note that once a task tool exists, telling this skill
where it lives gets it recorded. Never imply a handoff exists when it does
not. See `references/boundary.md` for the full map of what this skill
deliberately does not cover.

**Assume the user is not a developer.** Every structural choice in this skill
follows from that. Folder names are plain language, nesting is shallow, and
nothing requires knowing a convention to understand.

---

## Operating rules (apply in all three modes)

1. **Ask a follow-up when any of these is true, and only then.** This skill
   writes files that shape every future session, so a guessed answer becomes a
   durable wrong fact. Ask again when:
   - The answer names a category rather than a specific ("a coaching business",
     "professional but friendly").
   - The answer is an outcome with no action attached ("grow the business").
   - The answer would leave you inventing content to fill a section.
   - The answer conflicts with something already written in a file.

   Otherwise write the file and move on. Do not interrogate, and do not ask
   about small formatting choices. If you are unsure whether a condition
   applies, write the file with a `[to fill]` marker on the weak section and
   name it out loud. A visible gap is better than both a guess and an
   interrogation. This habit is not limited to follow-up uncertainty: before
   any write in any mode, name what you are assuming if you are assuming
   anything at all. A stated assumption costs a sentence; an unstated one
   costs trust later.

2. **Markdown only, unless the user asks otherwise.** Every file this skill
   creates is `.md`. No spreadsheets, no databases, no separate data files.
   Plain markdown is readable by the user, editable by hand, and cheap for a
   model to load. State this to the user once during bootstrap so they
   understand the choice rather than discovering it.

3. **Plain relative paths, never import syntax.** Reference files as
   `1-about-me/who-i-am.md`, and instruct the assistant to read them. Do not use
   `@file` imports or any other host-specific shorthand. Those resolve in some
   environments and silently resolve to nothing in others, which produces a
   system that appears to work while loading no context at all.

4. **Small files, linked from an index.** Never let one file grow into the
   whole system. What the user knows lives as an index pointing at
   single-purpose notes. Identity is split by what it describes. The
   always-loaded footprint stays small while the knowledge base grows.

5. **Append, never overwrite, in history.** A decision entry is a record. When a
   decision changes, add a new dated entry that says it supersedes the old one.
   Never edit history to match a later opinion.

6. **Nothing gets deleted.** Superseded material moves to `old-versions/` with a
   dated note. Deletion is the user's call, never the skill's.

7. **Separate durable from volatile.** Identity and standards live in stable
   files. Day-to-day state lives in history and on the task board. Updating
   today's plan must never risk corrupting who-the-user-is.

8. **Protect what goes in.** See the privacy section below. These files load
   into every future session, so filing something is a bigger commitment than
   it looks.

9. **Read immediately before every write.** You are not the only writer. The
   user edits these files by hand, and a second conversation can be open at the
   same time. Never write from a copy you read earlier in the session. See the
   concurrency section below.

10. **Say what you wrote, and keep `paths.md` current in the same step.**
    Every write ends with a one-line report naming the file and what changed.
    If the write created, renamed, or moved anything, that same step updates
    `paths.md`, not a separate action to remember later. A write is not
    finished until both are done. The user should never have to go looking to
    find out what the system now believes about them.

11. **Check `paths.md` before every write.** Before writing anything, confirm
    the target against `paths.md`. If they disagree, or `paths.md` itself no
    longer matches what is actually on disk, stop and say so rather than
    writing anyway. A tool's default save location never silently substitutes
    for a confirmed path. Bootstrap creates `paths.md` alongside the rest of
    the scaffold: every folder and file, what it holds, and the confirmed
    root the whole system lives under.

---

## Privacy

Everything in `1-about-me/` and `3-what-i-know/index.md` is read at the start of
every conversation, forever. That is the point of the system, and it is also its
main risk. Four rules.

1. **Never write a credential.** No password, API key, account number, security
   answer, or recovery phrase goes into any file. If the user offers one,
   decline and say it belongs in a password manager instead.

2. **Flag before filing anything sensitive.** Health, financial detail,
   immigration or legal status, relationship detail, or anything about a named
   third party. Say it plainly before writing: "this will load into every future
   conversation and appear in any screenshot or shared chat. File it?"

3. **Third parties get a role, not a name.** Write "business partner" or "my
   editor" rather than the person's name, unless the user explicitly asks for
   the name. Someone who is not in the room should not accumulate a file.

4. **State the exposure model once during bootstrap.** One sentence, before the
   interview starts. Most users have never been told that these files are read
   every session, and many would file differently if they had been.

---

## Concurrency and safe writes

Assume another writer exists. The user edits by hand, a second conversation can
be open, and cloud sync can serve a copy that is behind what is actually on
disk. Four rules, in order of how much damage they prevent.

1. **Read the file immediately before writing it.** Not earlier in the session,
   not from memory of what you wrote ten minutes ago. The gap between an old
   read and a write is where content disappears.

2. **Append-only means append in implementation, not just in policy.** For
   `4-history/decisions.md` and `4-history/progress.md`, read the file, add to
   the end, write. Never reconstruct the whole file from what you believe is in
   it. A full-file rewrite built on a stale read deletes everything added since
   that read, silently, with no error.

3. **On a cloud-synced folder (OneDrive, Dropbox, iCloud, Google Drive),
   verify the write landed** by re-reading the specific lines you wrote, not the
   whole file and not the directory listing. Sync layers can return a cached
   copy that looks correct and is not.

4. **If a file changed since this session started, say so before writing over
   the part that changed.** Show what is different. Let the user decide. Do not
   merge silently.

These are not hypothetical. A stale read followed by a full-file write is the
single most destructive thing this skill can do, and it fails without an error
message, which is what makes it worth four rules.

---

## Failure modes

Named behavior for the cases that would otherwise be improvised.

| Situation | Required behavior |
|---|---|
| User abandons the interview partway | Write what was answered, mark the rest `[to fill]`, name what is missing and say it can be finished later. Do not discard the partial answers |
| No file access (plain chat, no folder connected) | Say so before starting. Offer to run the interview anyway and output every file as a copyable block |
| Files exist but were hand-edited into a shape you cannot parse | Do not repair silently. Report exactly what does not parse and ask |
| A system already exists at the target path | Never overwrite. Offer maintain mode instead |
| New information contradicts an existing file | Stop. Quote both. Ask which is current. Write nothing until answered |
| The same fact arrives a third time | Do not file a third note. Point at the existing one and ask whether it needs updating |
| User asks you to run their day or tell them what to work on | Check the `## Task board` line in `START-HERE.md`. Path recorded: decline and hand off. Nothing recorded: decline, name why in one line, say a linked task tool gets recorded once one exists. See `references/boundary.md` |
| An interview answer looks like a joke or a test | Confirm once before writing it into an identity file. These files are hard to un-believe |

---

## Mode 1: Bootstrap

Triggered when no system exists yet, or the user asks to set one up.

Run a staged interview, then write the files. The interview is real: it
produces the actual starter files, not advice about how to write them.

**Before the interview**, do three things:
- State the exposure model (privacy rule 4).
- Confirm where the system should live (a folder path).
- Ask whether a task board or task list already exists that this should sit
  alongside rather than replace.

**The interview** runs in five stages, a few questions at a time, never all at
once. Full script in `references/interview.md`. Stages:

1. **Identity.** Who they are, what they do, how they work, hard constraints.
2. **Work.** What they are building or running, who it serves, what resources
   and tools exist.
3. **Goals and priorities.** Goals for the period, what is actually top
   priority right now, what is explicitly not.
4. **Standards.** How output should sound, what to never do, what a finished
   piece of work looks like to them.
5. **Filing.** What they consider a decision worth logging, what counts as a
   durable fact, what they have committed to and to whom.

Apply operating rule 1 throughout. If a stage-3 answer is an outcome rather
than an action, or a stage-4 answer is "professional but friendly," push once
for something specific enough to write a file from.

**Then write the scaffold.** Templates in `references/scaffold.md`.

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

Four rules produced this structure. Hold to them if it ever changes.

- **Number the folders.** Every file browser sorts numerically, so reading
  order and sort order become the same thing at no cost.
- **Name folders as the question they answer.** `3-what-i-know` needs no
  explanation. A folder called `memory` does.
- **One level of nesting, maximum.** `notes/` is the only exception, because it
  will hold dozens of files that would otherwise drown the folder.
- **No folder for a single file.** Standards live inside `1-about-me/` because
  a standard is a fact about the person.

| File | Holds | Volatility |
|---|---|---|
| `START-HERE.md` | Pointers to everything, the operating priority, filing rules, version marker | Stable |
| `1-about-me/who-i-am.md` | Identity, working style, constraints, preferences | Stable |
| `1-about-me/my-work.md` | The business or role, who it serves, resources and tools | Stable |
| `1-about-me/my-goals.md` | Goals for the period, top priority, explicit non-goals | Per period |
| `1-about-me/how-i-want-things-written.md` | Voice, forbidden list, format, definition of done | Stable |
| `2-current-work/deliverables.md` | Externally committed work with dates | Volatile |
| `3-what-i-know/index.md` | One line per note, linked. Read every session | Grows |
| `3-what-i-know/notes/*.md` | Exactly one durable fact each. Read on demand | Grows |
| `4-history/decisions.md` | Dated entries with reasoning and context | Append only |
| `4-history/progress.md` | Dated lines, what moved | Append only |
| `old-versions/` | Superseded material, never deleted | Archive |

**Every file created empty gets a one-line caption** saying what goes in it and
who writes it. An empty file with a caption is a labelled drawer. An empty file
without one reads as broken software.

**Close bootstrap** by showing the user the file tree, naming what each file now
claims about them, and asking them to correct anything wrong before the system
starts being trusted.

---

## Mode 2: File

Triggered whenever new information arrives that belongs somewhere durable, or
the user asks where something should go.

Route by **stakes**, not by convenience. Low-stakes writes happen
automatically. High-stakes writes get proposed first, because they change how
the assistant behaves in every future session.

| Stakes | What it covers | Behavior |
|---|---|---|
| **Low** | Task status change, progress entry, deliverable status or date change | Write it. Report in one line. |
| **High** | Anything into `1-about-me/`, `3-what-i-know/`, or `4-history/decisions.md` | Draft the exact entry, show the destination, wait for approval. |
| **Never** | Credentials, or sensitive detail the user has not been warned about | Decline, explain, offer the alternative. |

The reason for the split: a wrong progress entry is a typo. A wrong note in
`3-what-i-know/` is a belief the assistant acts on for months without being
asked again.

Full routing table, including the ambiguous cases, in `references/routing.md`.

When a piece of information could go two places, say so and ask. Do not file it
twice. Duplication across files is the specific failure this system exists to
prevent.

---

## Mode 3: Maintain

Triggered on request, or offered proactively when the skill notices drift
during any other mode.

An operator system decays. Files go stale, two files start saying different
things, notes accumulate that nobody reads, a decision gets superseded in
conversation but not in `4-history/decisions.md`. The maintenance pass is what
keeps the system worth loading.

Run the audit in `references/maintenance.md`. It checks for stale files,
contradictions, duplication, orphaned notes, bloat, and undated history
entries.

Output a findings list with a proposed action for each. Nothing is merged,
rewritten, or archived until the user approves it. When a merge is approved,
the losing copy moves to `old-versions/` with a dated note saying what
superseded it, never deleted.

Offer this pass at natural intervals: after a bootstrapped system has been in
use for a while, after a large batch of new material lands, or when a
contradiction surfaces mid-conversation.

---

## Reference files

- `references/interview.md`: the staged bootstrap interview script
- `references/routing.md`: full filing table by stakes, plus ambiguous cases
- `references/maintenance.md`: the audit checklist and findings format
- `references/scaffold.md`: markdown templates for every file
- `references/boundary.md`: what this skill deliberately does not do
