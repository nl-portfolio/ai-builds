# Prompt-Instruction Evaluation

**Evaluation Methodology, case study 09**

A controlled A/B test of a one-line prompt instruction, run the same way I test
a shipped skill: baseline predictions written before any data existed, a
locked corpus, and a result reported honestly whichever way it landed.

**Detail level:** shown in full. No personal or client data involved; the
subject is a prompt instruction, and the full design, corpus, and results are
published as-is, including the parts that didn't go as predicted.
**Stack:** Claude (subagent runs via the Claude Agent SDK), plain markdown
for the design doc, corpus, and results.

## The problem

I append a standing instruction to most of my own prompts: "ask me clarifying
questions until you are 95% certain of what you are doing." It's meant to
stop Claude from guessing on ambiguous requests. But I'd never actually
checked whether the 95% is doing anything, or whether it's a number I made up
that happens to feel rigorous. The same line is also baked into a shipped
skill I built (`operator-brain`), so getting this wrong isn't a private habit,
it's a published artifact.

## The approach

The goal was to find out whether a specific, checkable replacement line
outperforms the original, without deciding the answer before the data existed.
I wrote a design document first: two conditions (the original 95%-certain
line, and a proposed replacement, "ask me clarifying questions, only ones
where a different answer changes what you make, then tell me what you're
assuming before you start"), three measurable metrics, and a written
prediction for each, before running a single trial.

## Architecture / process

1. **Locked the design before any run** (`DESIGN.md`): which metrics to keep,
   which to drop and why, the grading protocol, and a stated prediction for
   each metric.
2. **Built a 20-request corpus** (`corpus.md`), 5 requests each across
   writing, designing, building, and deciding, drawn from real ambiguous asks
   rather than invented prompts. Each request carries a pre-written note on
   which of its ambiguities would actually change the deliverable versus which
   are cosmetic.
3. **Ran 20 paired trials, 40 generations total.** Each request was answered
   under both conditions in fully separate, fresh sessions with no memory of
   each other, so neither response could leak into the other.
4. **Scored three metrics per trial**: question count, the share of questions
   that pass a "would a different answer change the deliverable" filter, and
   whether assumptions were stated before proceeding.
5. **Wrote the results after grading, not before** (`RESULTS.md`), including a
   metric dropped in advance (correction rounds to an acceptable deliverable,
   which needs a multi-turn user simulation out of scope for this pass) and a
   grading gap found only after the fact.

## Design decisions worth noting

- **Predictions were written and locked before any trial ran.** This is the
  part that can't be reconstructed after seeing results, and it's what makes
  the eventual result checkable rather than a story fit to the data.
- **One metric was cut from the original four-candidate list, on purpose.**
  "Correction rounds to an acceptable deliverable" needs a simulated user
  reacting across turns, the same machinery a separate eval (`operator-brain`
  bootstrap) needed. Building that for 20 requests was out of scope, and the
  decision to drop it is recorded in the design doc, not discovered as an
  excuse afterward.
- **Grading was not independently blinded, and a spot-check surfaced a real
  gap versus the stated protocol.** The design called for the orchestrating
  session to grade each question against the corpus's pre-written notes.
  In practice, each trial self-reported its own filter judgment. A 4-trial
  spot-check found the self-grading reasonable, but the full 300-question set
  was never independently re-scored. Recorded as a limitation, not smoothed
  over.
- **The corpus notes assumed more context than the trials had.** Some
  pre-written notes referenced my specific situation (which of two career
  lanes to lead with); the trials ran as fresh, context-free sessions, which
  is how these lines are actually used. A fresh session generalized those
  notes into broader questions rather than the exact framing anticipated,
  a real and useful thing to have found by checking rather than assuming.

## What this demonstrates

Question count dropped from 12.4 to 2.6 per trial, the filter pass rate went
from 71% to 100%, and stated assumptions went from 0% to 100%, across all
four domains, with no domain where the two lines behaved the same. But the
number isn't the point of this case study, the discipline that produced it
is: writing a prediction before you have a result, naming what you didn't
measure, and catching your own protocol drift instead of publishing past it.
That's the same standard applied to two other builds on this site
([Decision Clarity](06-decision-clarity.md),
[Operator Brain Evaluation](07-operator-brain-evaluation.md)), three instances
of the same method, not one lucky number.
