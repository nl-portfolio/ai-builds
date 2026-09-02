# Executive Assistant

A task-tracking skill built around one living file instead of a chat
thread, so what's next, what's done, and what slipped survive past the end
of any single conversation.

**Detail level:** Architecture. Genericized skeleton published in
[skills/executive-assistant/](https://github.com/nl-portfolio/ai-builds/tree/main/skills/executive-assistant/);
the live version reads a private task board, which stays personal.

**Stack:** Claude Code / skills.

---

## The problem

A task that isn't urgent can quietly slip when it only lives inside a chat
thread. The conversation ends, and what's next, what's already done, and
what got dropped along the way all have to be reconstructed from memory or
re-explained from scratch the next time you pick it up.

Checking status the obvious way, opening your phone, risks derailing into
everything else waiting there before you've even found the task list.

The goal: task tracking that survives the conversation it started in, so
picking work back up doesn't require a re-brief first, and "what's next"
has a real answer without opening anything at all.

## The approach

The goal is state that outlives any single chat: one living board file,
read and updated every time the skill runs, instead of a status held only
in a transcript that eventually scrolls out of reach.

Picture a ledger rather than a conversation: a correction is a new dated
line added to the bottom, never an old line crossed out and rewritten.

The skill reads that ledger before it says anything, so the board itself
decides what happens next, not your memory of the last conversation.

## How it works

Five things happen every time the skill runs:

1. **It triggers on natural cues**, "what's next," "where am I," "keep me
   on track," not only when you name the board directly.
2. **It finds the board without being told twice.** A `START-HERE.md` file
   in a connected folder marks a companion operator-brain context system;
   the skill follows its `## Task board` pointer to the board's real
   location, writing the location back if it was just discovered, so the
   next session doesn't need to be told again.
3. **It reads the current board first**, to get real state (what's
   pending, in progress, or done) before saying anything back to you.
4. **It updates status markers as tasks move**, and appends a dated ledger
   entry for anything worth remembering later, instead of editing over the
   note that was already there.
5. **The published skeleton documents structure and rules only.** The
   actual board content, real tasks and real notes, is personal and stays
   private; a stranger installing this gets the mechanism, not your data.

## Design decisions worth noting

- **One source of truth, ledger-style.** The skill reads and updates a
  single board file, and history is never overwritten. A change adds a new
  dated entry instead of erasing the old one, so the board doubles as a
  record of how a task actually moved, not just its current state.
- **Continuity across sessions.** Because state lives in the file and not
  the chat, the assistant behaves like the same teammate every time, even
  across conversations that share no history with each other.
- **Trigger-based invocation.** It activates on natural phrasing instead of
  requiring the board to be named directly, so picking the thread back up
  doesn't depend on remembering a specific command in advance.
- **A test for where a decision belongs, not just a rule.** When a
  companion operator-brain system is present, would this decision still
  matter if every task on today's board were forgotten? Yes, it belongs in
  operator-brain's history; no, it stays here. A test resolves the
  edge cases a rule alone would invite guessing on.
- **Keeps the other system's inventory current, not just its own.** If
  this skill creates a file inside a companion operator-brain system,
  most often the task board itself when none existed yet, it updates that
  system's `paths.md` in the same turn. The confirmed inventory only
  stays accurate if every writer in the system keeps it current.

## How this connects to the rest of the portfolio

This skill is built to run alongside a companion context-and-memory system
(case study 02, Operator Brain, and its public counterpart, case study 07,
Operator Brain Evaluation): that system holds identity and standards, this
skill holds what to work on today and reads the other system's files
rather than duplicating them. The `START-HERE.md` pointer above is the one
wire between the two, kept deliberately thin so neither system can
silently take over the other's job.

## What this demonstrates

This is a reusable tool with encoded judgment, not a to-do list wrapper: a
single source of truth, a ledger-style audit trail that's never
overwritten, and trigger-based invocation that survives across sessions
with no shared history.

That's the same persistence model behind an internal agent or copilot a
team actually relies on to track real work, not just answer questions
about it.

Using this, you can build the same pattern into anything that needs to
remember state across sessions with no memory of each other: a support
tool that shouldn't lose a ticket's history between shifts, or an
onboarding tracker that actually remembers what happened last time.
