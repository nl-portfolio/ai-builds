# Executive Assistant

A task-tracking skill that runs off a single living board instead of a chat
thread, so what's next, what's done, and what slipped survive past the end of
any one conversation.

**Detail level:** architecture. Genericized skeleton published in
[`../skills/executive-assistant/`](../skills/executive-assistant/); the live
version reads a private task board, which stays personal.

**Stack:** Claude Code / skills.

---

## The problem

A task list that only lives inside a chat thread disappears the moment that
conversation ends. Nothing carries forward: what's next, what's already done,
what quietly slipped, all of it has to be reconstructed from memory or
re-explained from scratch at the start of every new session.

The goal: task tracking that survives the conversation it started in, so
picking work back up doesn't require a re-brief first.

## The approach

Built the skill around one file: a living task board that gets read and
updated every time the skill runs, with a status marker per task and an
append-only log, so state lives in a file instead of a transcript that
eventually scrolls out of reach.

## How it works

1. **The skill triggers on natural cues** &mdash; "what's next," "where am I,"
   "keep me on track" &mdash; not only when it's explicitly named.
2. **It finds the board without being told twice.** If a `START-HERE.md`
   file exists in a connected folder, it marks a companion operator-brain
   context system; the skill reads that file's `## Task board` line and
   follows the pointer to the board's real location, writing the location
   back if it was just discovered so the next session doesn't need to be
   told again.
3. **It reads the current board first** to get real state: what's pending, in
   progress, or done, before saying anything.
4. **It updates status markers as tasks move**, and appends a dated log entry
   for anything worth remembering later, rather than editing over the old
   note.
5. **The published skeleton documents the structure and the operating
   rules**; the actual board content is personal and stays private.

## Design decisions worth noting

- **One source of truth.** The skill reads and updates a single board file.
  History is never overwritten; a change adds a new dated entry instead of
  erasing the old one, so the board doubles as a record of how a task
  actually moved, not just its current state.
- **Continuity across sessions.** Because state lives in the file and not the
  chat, the assistant behaves like the same teammate every time, even across
  conversations that share no history.
- **Trigger-based invocation.** It activates on natural phrasing instead of
  requiring the task board to be named directly, so picking the thread back
  up doesn't need a specific command remembered in advance.
- **A test for where a decision belongs, not just a rule.** When a
  companion operator-brain system is present, identity- and business-level
  decisions and task-level decisions can look alike. The split test: would
  this decision still matter if every task on today's board were
  forgotten? Yes, it belongs in operator-brain's history; no, it stays
  here. A rule alone invites edge-case guessing; a test resolves them.
- **Keeps the other system's inventory current, not just its own.** If
  this skill creates a file inside a companion operator-brain system, most
  often the task board itself when none existed yet, it updates that
  system's `paths.md` in the same turn. The confirmed inventory only
  stays accurate if every writer in the system keeps it current, not
  operator-brain alone.

## How this connects to the rest of the portfolio

This skill is built to run alongside a companion context-and-memory system
(see case study 02, Operator Brain, and its public counterpart, case study
07, Operator Brain Evaluation): that system holds identity, business
context, and standards; this skill holds what to work on today and reads
the other system's files rather than duplicating them. The `START-HERE.md`
pointer above is the one wire between the two, kept deliberately thin so
neither system can silently take over the other's job.

## What this demonstrates

A reusable tool with encoded judgment, not just a to-do list wrapper: a single
source of truth, an append-only audit trail, and trigger-based invocation that
survives across sessions. That is the same persistence model behind an
internal agent or copilot a team actually relies on to track real work, not
just answer questions about it.
