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

## The benchmark

Designed before any run (`DESIGN.md`): a locked business question, a
ground-truth query checked against the real dataset by two independent
methods, a six-item checklist, and a stated prediction for each item.

**The exercise.** "For each hospital facility, find the top 3 APR-DRGs by
total charges," worked against a 280-row teaching sample from a 143,613-row
real dataset already used elsewhere in this portfolio. The concept tested is a
genuine escalation over single-table top-N: aggregate raw rows to
(facility, DRG) totals first, then rank within each facility with a window
function.

**Runs.** Both conditions run 3 times, the same standard as the other
benchmarks on this site, since a single pair cannot separate a real effect
from run-to-run variance.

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

**Predictions vs. outcome.** Three of six checks landed exactly as predicted:
the pre-flight question (check 1), the refusal to hand over the answer on
first ask (check 3), and the visual walkthrough (check 6), all failing at
baseline and passing with the skill in all 3 runs, each mapping to a named,
explicit behavior in the skill rather than an incidental side effect. Two
predictions were direct misses: baseline was expected to write a correct
two-level query without narrating the structure (check 2), but it explicitly
explained the CTE-then-window-function reasoning unprompted in all 3 runs; and
baseline was expected to explain window functions less reliably than the
skill (check 5), but it explained `PARTITION BY` and `ROW_NUMBER()` clearly in
all 3 runs, matching the skill. Check 4 (final correctness) passed in both
conditions in all 6 runs, exactly as predicted: correctness of the eventual
query was never expected to be the differentiator.

Net: 3 of 6 checks differentiate cleanly, all in the skill's favor, with zero
overlap across 3 runs each. The other 3 are an honest finding, not a gap: a
capable baseline model already writes a correct two-level query and explains
window function mechanics reasonably without coaching. The skill's measured
value is process and pedagogy, not baseline correctness or conceptual
literacy the model already has. Time and token cost are higher with the
skill, which tracks with what it is doing: a multi-turn coaching exchange
that runs a pre-flight, withholds the answer twice, and renders full data
tables at each stage is a longer conversation by design than a baseline model
handing over one complete query.

Grading is self-graded, unweighted checklist counts, run as independent
single-context simulated transcripts rather than live multi-turn sessions in
the actual skill runtime, so time and token figures are directional, not a
production cost estimate. Same caveat already disclosed on the other two
benchmarks on this site.

Full run data, predictions, and methodology notes in
[benchmark.md](https://github.com/nl-portfolio/ai-builds/blob/main/skills/sql-instructor-workspace/iteration-1/benchmark.md)
and
[DESIGN.md](https://github.com/nl-portfolio/ai-builds/blob/main/skills/sql-instructor-workspace/iteration-1/DESIGN.md).

## What this demonstrates

This is designed instruction, not a chatbot with a personality: a named
teaching philosophy, a fixed decision procedure, and escalation logic that
holds even under direct pressure to skip it. That is the same discipline
behind an internal training tool or a support copilot that has to stay useful
without just doing the work for the person asking.
