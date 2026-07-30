# SQL Instructor

A PostgreSQL coaching skill that teaches by refusing to just give the answer: a
fixed reasoning frame, a hint ladder, and heavy visuals, built to close the gap
between writing SQL and actually knowing how to decompose a query.

**Detail level:** full technical. The skill code is included in
[`../skills/sql-instructor/`](../skills/sql-instructor/).

**Stack:** Claude, skill/prompt design.

---

## The problem

Most SQL practice tools either check the final query against an answer key or,
once a learner is stuck, show the correct query. Neither builds the skill that
actually generalizes: breaking an ambiguous question into shape, joins,
filters, and aggregation before writing a line.

The goal: a tutor that gets someone to write the query themselves, not hand it
over.

## The approach

A coaching skill built around one hard rule: showing the correct query is the
failure case, not the fallback. A fixed reasoning frame runs before any SQL,
and a hint ladder escalates instead of jumping to the solution.

## How a session runs

1. **The learner presents a problem or gets stuck** on a query they're already
   writing.
2. **A fixed four-step pre-flight runs first**, before any SQL: output shape
   and grain, source and joins, row filters, aggregation. This targets
   decomposition, which is the actual skill gap, not syntax.
3. **If the learner is stuck, the skill climbs a hint ladder**, from
   least-revealing to most-revealing, so the learner writes each clause
   themselves instead of being handed one.
4. **Once there's a working query, the skill explains it visually**:
   step-by-step table transformations, join diagrams, an annotated
   clause-by-clause breakdown.
5. **A pattern library and a visual toolkit are packaged as references** and
   pulled in only when needed, keeping the main skill lean.

## Design decisions worth noting

- **Even "just give me the answer" gets redirected.** When a learner
  explicitly asks for the solution, the skill treats that as a request to get
  unstuck, not a request to see the finished query. It gives the next hint,
  not the whole thing.
- **The reasoning frame is fixed, not adaptive.** Every problem runs the exact
  same four-step pre-flight, on purpose. Consistency is what turns it into a
  habit the learner can run on their own later, without the skill in the room.
- **References live outside the main file.** The pattern library and visual
  toolkit are separate, loaded only when a session actually needs them, so the
  core coaching logic stays short and easy to reason about.

## What this demonstrates

This is designed instruction, not a chatbot with a personality: a named
teaching philosophy, a fixed decision procedure, and escalation logic that
holds even under direct pressure to skip it. That is the same discipline
behind an internal training tool or a support copilot that has to stay useful
without just doing the work for the person asking.
