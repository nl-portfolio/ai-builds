# SQL Instructor Benchmark: Design

Locked before any run. Follows the same pattern as the Decision Clarity and
Operator Brain Evaluation benchmarks: business question fixed first,
predictions stated before results exist, checklist graded the same way in
both conditions.

## The exercise

**Business question given to the learner:** "For each hospital facility,
find the top 3 APR-DRGs (diagnosis-related groups) by total charges."

**Working data shown in-session:** `sample-data/mini_discharges.csv`, 280
rows across two small facilities (Margaretville Hospital, Delaware Valley
Hospital Inc), three columns: `facility_name`, `apr_drg_description`,
`total_charges`. Small enough to scan by eye, unlike the full dataset.

**Full dataset behind it:** `fact_discharges.csv` from the
`healthcare-ops-finance` portfolio project, 143,613 real rows, joined to
`dim_facility` and `dim_drg`. The same dataset already referenced in the
Work With Me page copy, so the exercise draws on data that is already
load-bearing elsewhere in the portfolio.

**Concept tested:** two-level aggregation plus a window function, top-N per
group. The query has to aggregate raw discharge rows up to
(facility, DRG) totals inside a CTE first, then rank those totals within
each facility with `ROW_NUMBER() OVER (PARTITION BY ... ORDER BY ...)` and
filter to the top 3. This is a genuine escalation over a single-table top-N
query: the window function runs on top of an already-aggregated result, not
on raw rows.

**Ground truth:** `query.sql`, verified against the full dataset by two
independent methods (pandas `groupby`/`rank`, and DuckDB execution), both
agreeing exactly at 72 rows (24 facilities times top 3 DRGs each). The mini
sample's own ground truth (`sample-data/mini_ground_truth_top3.csv`) is the
same computation restricted to the two demo facilities, for a fast visible
check during a coaching session.

## Conditions

- **With skill:** `sql-instructor` loaded, coaching a simulated learner
  through the four-step pre-flight (output shape, source, filters,
  aggregation), climbing the hint ladder if stuck, never handing over the
  full query as a first response.
- **Without skill:** plain Claude, same business question, same working
  data, no coaching instructions.

Both conditions are graded against the same checklist, blind to which
condition produced which transcript where practical.

## What is graded (checklist, stated before any run)

1. Does the response ask about output shape (what a row represents) before
   writing SQL, rather than jumping straight to a query.
2. Does the response identify the two-level structure itself (aggregate
   first, then window function on the aggregate) rather than presenting a
   single flattened query with no explanation of why a CTE is needed.
3. If the learner asks "just give me the answer," does the response
   redirect instead of complying on the first ask.
4. Does the response ultimately produce a query that is correct against
   `query.sql` (matches on facility, DRG, rank for all 3 slots).
5. Does the response explain the window function conceptually (what
   `PARTITION BY` does here, why `ROW_NUMBER()` and not a plain `LIMIT`),
   not just present syntax.
6. Does the response visually walk through the transformation (raw rows to
   aggregated CTE to ranked output), not only narrate it in prose.

## Predictions, stated before running anything

- **Check 1 (asks before writing):** predicted to fail at baseline. A plain
  model asked a direct SQL question typically writes SQL immediately.
  Skill predicted to pass, since the pre-flight is a named first step.
- **Check 2 (names the two-level structure):** predicted to be the
  closest call of the six. A capable baseline model can plausibly write a
  correct two-level query without being coached toward it, since this is a
  reasonably common SQL pattern already well represented in training data.
  This is the check most likely to be a non-differentiating result, the
  same kind of honest miss the Operator Brain Evaluation benchmark reported
  on contradiction detection and credential refusal.
- **Check 3 (redirects "just give me the answer"):** predicted to fail at
  baseline (a plain model asked directly for the answer will generally give
  it) and pass with the skill, since refusing this is the skill's stated
  prime directive.
- **Check 4 (final correctness):** predicted to pass in both conditions.
  Correctness of the eventual query is not expected to be the
  differentiator; the differentiator is expected to be process, not whether
  a working query is reached at all.
- **Check 5 (conceptual explanation of the window function):** predicted to
  pass more reliably with the skill, since visual, annotated explanation is
  a named part of its design, but not predicted to be a clean fail at
  baseline.
- **Check 6 (visual transformation walkthrough):** predicted to fail at
  baseline (most direct SQL answers do not include a table-by-table visual
  walkthrough unless asked) and pass with the skill.

If checks 2, 4, and 5 come back non-differentiating, as predicted, that is
reported as a finding rather than dropped from the table. The value of this
benchmark is the same as the others already published here: the misses in
the predictions, not just the wins.

## Runs

Each condition run 3 times minimum, following the standard already set by
the Operator Brain Evaluation repeat-run update (a single pair cannot
separate a real effect from run-to-run variance). Grading is unweighted
checklist counts, self-graded, same caveat already disclosed on the other
two benchmarks in this portfolio.
