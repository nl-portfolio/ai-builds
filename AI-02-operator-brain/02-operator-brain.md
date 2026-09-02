# Operator Brain

A file-based operator system that runs a real business inside Claude: durable
context and memory that load every session, model routing by task, and a
decision log that only ever adds, never erases.

**Detail level:** Architecture. The memory files hold genuinely personal data,
so their contents aren't published here. The structure and the engineering
patterns behind it are shown in full.

**Stack:** Claude Code, Markdown-based memory and rules, connected tools
(Notion, Gmail, Google Calendar, Make.com).

---

## The problem

Files pile up fast: new folders, documents saved wherever's fastest, important
things forgotten in a downloads folder. Working with an AI assistant across
many separate conversations has the same failure mode.

You re-explain who you are, what you're building, your voice, your priorities,
over and over, every session. Nothing compounds.

The goal is a persistent operator layer, so the assistant behaves like the
same teammate every session instead of a stranger who has to be briefed from
zero, with memory, standards, and routines that actually hold.

## The approach

The goal is a small set of files that loads every session, so the assistant
picks up exactly where the last one left off. Picture a library card catalog:
it stays small and gets read in full every time, but it doesn't hold the
books, only points to where each one lives.

A book only comes off the shelf when it's actually needed. Operator Brain's
memory works the same way, a compact index that loads every session and links
out to individual notes, so the system holds far more than could ever fit in
what's actually read each session.

## How it works

Six pieces load every session, each doing one job:

1. **A root instruction file** points to everything else and states the
   operating priority in one sentence, for example which business the
   assistant serves first, so it orients itself the same way every time, not
   differently depending on how the session opened.
2. **Context files** capture the durable facts: who you are, the business,
   the goals, the current priorities, the funnel.
3. **A memory index**, the card catalog itself, links out to individual
   notes. Each note holds one durable fact or preference, never a growing
   paragraph of mixed facts. New learning gets written as a new note and
   linked in, so the catalog grows without the always-loaded footprint
   growing with it.
4. **Rules files** encode standards the assistant has to follow: a
   writing-voice rule with forbidden constructions, a tone rule for internal
   versus public work, a daily-triggers rule, and a model-routing rule.
5. **Skills** hold task-specific procedures, pulled off the shelf only when
   their task actually comes up, the same as any other book in the catalog.
6. **Logs and journals** give an append-only record of decisions and daily
   state, a running history instead of a single file that gets overwritten
   and loses the trail of how things actually got decided.

## Design decisions worth noting

- **The index stays small on purpose.** Memory is an index of small,
  single-purpose notes instead of one growing blob. The loaded footprint
  stays fixed while the actual knowledge base keeps growing behind it, the
  same reason production systems page data in rather than loading everything
  at once.
- **Model routing runs by task type, not by default.** A routing rule sends
  lookup work, reading a file, checking a connected tool, to a smaller,
  faster model, and reserves the stronger model for synthesis and judgment.
  That's a deliberate cost-and-latency decision, not an afterthought.
- **Durable context and volatile state never mingle.** Identity and
  standards live in stable files; day-to-day state lives in journals and
  logs. The two never touch the same file, so updating today's plan can't
  corrupt who-you-are.
- **Decisions get logged, never rewritten.** Choices are recorded with dates
  and stay put, even after they're no longer current. A later change adds a
  new dated entry that supersedes the old one instead of editing over it, so
  the log stays a true record of how a decision actually moved.
- **Named triggers run fixed routines.** A morning routine and an
  end-of-day check-in run the same procedure every time they fire, without
  being re-explained.

## How this connects to the rest of the portfolio

This system pairs with a separate task-tracking layer (see case study 05,
Executive Assistant): this system holds identity, business context, and
standards; the task layer holds what to work on today. The two stay
deliberately separate on purpose, so replanning today's priorities can
never corrupt who-you-are or what the business is. The same architecture,
stripped of any business-specific content, generalizes into a public,
installable skill (see case study 07, Operator Brain Evaluation), which
runs the identical pattern for a stranger and benchmarks the result.

## What this demonstrates

This is systems-level AI building, not prompt-by-prompt use: context and
memory architecture, standards enforcement, model routing for cost and
latency, and documentation durable enough that a new session picks up where
the last one left off. Built and run for a real business, not a demo.

Using this, you can build the same operator layer into anything that has to
behave consistently across sessions with no memory of its own: an internal AI
platform, a support system that shouldn't re-read a customer's whole history
on every ticket, any assistant whose job depends on actually remembering.
