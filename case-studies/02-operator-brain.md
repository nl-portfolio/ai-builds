# Operator Brain

A full Claude operator system that runs a solo business: a memory index, context
and rules files, model routing, scheduled routines, and reusable skills, all
documented so any new session picks up exactly where the last one left off.

**Detail level:** architecture. The memory files hold genuinely personal data,
so their contents are not published; the structure and the engineering patterns
are shown in full.

**Stack:** Claude Code, Markdown-based memory and rules, connected tools (Notion,
Gmail, Google Calendar, Make.com).

---

## The problem

Working with an AI assistant across many separate conversations means the
context resets every time. You re-explain who you are, what you are working on,
your voice, and your priorities, over and over. Nothing compounds.

The goal: a persistent operator layer so the assistant behaves like the same
teammate every session, with memory, standards, and routines that hold.

## The architecture

A structured, file-based system that loads on every session:

- **A root instruction file** points to everything else and states the operating
  priority, so the assistant orients itself the same way each time.
- **Context files** capture the durable facts (who, the business, the goals, the
  current priorities, the funnel), separated from...
- **A memory index** that links out to individual memory notes. The index is the
  map; each note is a single durable fact or preference. New learning is written
  as a new note and linked, so the system grows without bloating the always-on
  context.
- **Rules files** encode standards the assistant must follow: a writing-voice
  rule with forbidden constructions, a tone rule for internal versus public
  work, a daily-triggers rule, and a model-routing rule.
- **Skills** hold task-specific procedures (see the Claude Skills case study),
  each loaded only when its task comes up.
- **Logs and journals** give an append-only record of decisions and daily state,
  so history is never silently overwritten.

## Engineering patterns worth noting

- **Index-and-link memory.** Instead of one growing context blob, memory is an
  index of small, single-purpose notes. This keeps the always-loaded footprint
  small while letting the knowledge base grow, the same reason production systems
  page data in rather than loading everything at once.
- **Model routing by task type.** A routing rule sends retrieval and lookup work
  (reading files, fetching from connected tools) to a smaller, faster model, and
  reserves the stronger model for synthesis and judgment. This is a deliberate
  cost-and-latency decision, not an afterthought.
- **Separation of durable context from volatile state.** Identity and standards
  live in stable files; day-to-day state lives in journals and logs. The two do
  not get tangled, so updating today's plan never risks corrupting who-I-am.
- **Append-only decision logging.** Choices are recorded with dates and never
  rewritten. A later change adds a new dated entry that supersedes the old one.
  The log stays a true record.
- **Trigger-based routines.** Named triggers (for example a morning routine and
  an end-of-day check-in) run fixed procedures without being re-explained.

## How this connects to the rest of the portfolio

This system pairs with a separate task-tracking layer (see case study 05,
Executive Assistant): this system holds identity, business context, and
standards; the task layer holds what to work on today. The two stay
deliberately separate, so replanning today's priorities can never corrupt
who-I-am or what the business is. The same architecture, stripped of any
business-specific content, generalizes into a public, installable skill
(see case study 07, Operator Brain Evaluation), which runs the identical
pattern for a stranger and benchmarks the result.

## What this demonstrates

Systems-level AI building, not prompt-by-prompt use. The same competencies a
company pays for when it wants an internal AI platform stood up: context and
memory architecture, standards enforcement, model routing for cost and latency,
documentation that makes the system durable, and connected-tool integration. I
built and run this for a real business.
