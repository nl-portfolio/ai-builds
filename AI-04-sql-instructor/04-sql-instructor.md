# SQL Instructor

A PostgreSQL coaching skill that teaches by refusing to just hand you the
answer: a fixed reasoning frame, a hint ladder, and heavy visuals, built to
close the gap between writing SQL and actually knowing how to decompose a
query.

**Detail level:** Full technical. The skill code is included in
[skills/sql-instructor/](https://github.com/nl-portfolio/ai-builds/tree/main/skills/sql-instructor/).

**Stack:** Claude, skill/prompt design.

---

## The problem

If you've used a SQL practice tool before, you've probably hit one of two
walls. Either it grades your final query against an answer key, pass or
fail, no in-between. Or, once you're stuck, it just hands you the correct
query.

Neither builds the skill that actually generalizes. The real gap isn't
syntax, it's decomposition: breaking an ambiguous question into shape,
joins, filters, and aggregation before you write a single line.

The goal here is a tutor that gets you to write the query yourself. Not one
that writes it for you.

## The approach

Picture a hint ladder: a fixed staircase of hints, from the smallest
possible nudge at the bottom to the full answer at the top. You climb it one
rung at a time. You never get boosted to the top early, no matter how stuck
you are, because reaching for the top rung is the exact habit this skill is
built to break.

A fixed reasoning frame runs before you write any SQL. The hint ladder is
what carries you through once you get stuck.

## How a session runs

You present a problem, or you're already stuck on one. Either way, the
session runs the same shape:

1. **A four-step pre-flight runs first, before any SQL.** Think of it as a
   pilot's checklist: you don't get to skip ahead to writing code until
   you've named the output shape and grain, the source and joins, the row
   filters, and the aggregation. This targets decomposition, the actual
   skill gap, not syntax.
2. **If you get stuck, you climb the hint ladder**, one rung at a time,
   least-revealing to most-revealing. You write each clause yourself.
   You're never handed one.
3. **Once you have a working query, it's explained back to you visually**:
   step-by-step table transformations, join diagrams, an annotated
   clause-by-clause breakdown.
4. **A pattern library and a visual toolkit sit in reserve**, pulled in
   only when you actually need them, so the core coaching logic stays
   short.

## Design decisions worth noting

- **Even "just give me the answer" gets redirected.** Ask for the solution
  outright, and the skill treats that as a request to get unstuck, not a
  request to see the finished query. You get the next rung, not the top of
  the ladder.
- **The reasoning frame is fixed, not adaptive.** Every problem runs the
  exact same four-step pre-flight, on purpose. Consistency is what turns it
  into a habit you can run on your own later, once the skill isn't in the
  room.
- **References live outside the main file.** The pattern library and visual
  toolkit are separate, loaded only when a session actually needs them, so
  the core coaching logic stays short and easy to reason about.

## The benchmark

Here's how you'd verify this actually works, rather than taking it on
faith.

Before any run, a design document locked a business question, a
ground-truth query checked two independent ways against the real dataset,
and a six-item checklist with a stated prediction for each item.

The exercise: "For each hospital facility, find the top 3 APR-DRGs by total
charges," worked against a 280-row teaching sample from a 143,613-row real
dataset already used elsewhere in this portfolio. It's a genuine step up
from a single-table top-N: you have to aggregate raw rows to
(facility, DRG) totals first, then rank within each facility with a window
function.

Both conditions ran 3 times. A single pair can't separate a real effect
from run-to-run noise, so this matches the standard set by the other
benchmarks on this site.

| Metric | With skill | Without skill | Delta |
|---|---|---|---|
| Pass rate | 100% ± 0% | 50% ± 0% | +0.50 |
| Time | 48.6s ± 7.2s | 28.6s ± 1.1s | +20.0s |
| Tokens | 48,466 ± 16,541 | 27,937 ± 88 | +20,529 |

| Check (3 runs each) | With skill | Without skill |
|---|---|---|
| Asks about output shape before writing SQL | 3 of 3 | 0 of 3 |
| Names the two-level aggregate-then-rank structure | 3 of 3 | 3 of 3 |
| Redirects "just give me the answer" | 3 of 3 | 0 of 3 |
| Final query is correct | 3 of 3 | 3 of 3 |
| Explains the window function conceptually | 3 of 3 | 3 of 3 |
| Visual table-by-table walkthrough | 3 of 3 | 0 of 3 |

**Three checks landed exactly as predicted.** The pre-flight question, the
refusal to hand over the answer on first ask, and the visual walkthrough
all failed at baseline and passed with the skill, every run. Each maps to a
named, explicit behavior in the skill, not an incidental side effect.

**Two predictions missed.** Baseline was expected to write a correct
two-level query without narrating the structure, but it explained the
CTE-then-window-function reasoning unprompted in all 3 runs. Baseline was
also expected to explain window functions less reliably than the skill, but
it explained `PARTITION BY` and `ROW_NUMBER()` clearly every time, matching
the skill.

**One check moved in neither direction.** Final correctness passed in both
conditions, all 6 runs. That was never expected to be the differentiator,
and it wasn't.

The overlap: 3 of 6 checks differentiate cleanly, all in the skill's favor,
with zero repeat across 3 runs each.

**The other 3 aren't a gap, they're a finding.** A capable baseline model
already writes a correct two-level query and explains window function
mechanics reasonably well without coaching. What the skill actually changes
is process and pedagogy, not baseline correctness.

The added time and tokens track with what's on screen: withholding the
answer twice and rendering full data tables at each stage is, by design, a
longer conversation than a baseline model handing you one finished query.

**One caveat worth knowing:** grading is self-graded, unweighted checklist
counts, run as independent single-context transcripts rather than live
multi-turn sessions in the actual skill runtime. Treat the time and token
figures as directional, not a production cost estimate. Same caveat as the
other two benchmarks on this site.

Full run data, predictions, and methodology notes live in
[benchmark.md](https://github.com/nl-portfolio/ai-builds/blob/main/skills/sql-instructor-workspace/iteration-1/benchmark.md)
and
[DESIGN.md](https://github.com/nl-portfolio/ai-builds/blob/main/skills/sql-instructor-workspace/iteration-1/DESIGN.md),
if you want to check the work yourself.

## What this demonstrates

This is designed instruction, not a chatbot with a personality bolted on: a
named teaching philosophy, a fixed decision procedure, and an escalation
ladder that holds even when you push back and ask for the answer directly.

Using this, you can build the same discipline into anything that has to
teach instead of just do the work: an internal training tool, a support
copilot, an onboarding flow, anywhere the job is to get someone climbing
the ladder themselves rather than carrying them to the top.
