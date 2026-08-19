# Operator Brain Evaluation

A public, general-purpose Claude skill that builds and maintains a persistent
context system for anyone, so an AI assistant stops resetting every
conversation. It is a meta-skill: it interviews a new user and produces their
own starter files, rather than shipping any of my own content. Adapted from
the Operator Brain architecture (see case study 02), the same move case study
06 made on case study 01. This case study is the evaluation record: nine
written predictions, four run so far, each graded against a checklist set
before any result existed.

**Detail level:** full technical. Skill code in
[`../skills/operator-brain/`](../skills/operator-brain/), benchmark data in
[`../skills/operator-brain-workspace/`](../skills/operator-brain-workspace/).

**Stack:** Claude, prompt and system design, an eval and grading harness for
before-and-after benchmarking.

---

## The problem

Case study 02 is a real, working operator system, but it is mine: the
folder structure, the standards, the routing rules are all built around one
specific business and its content is redacted before publishing. That is
useful as an architecture sample, but nobody can install it and have it do
anything for them.

The underlying pattern, though (a small set of durable files an assistant
reads every session, an index that links out to individual facts instead of
one growing blob, append-only history, a routing rule for where new
information goes), does not depend on being about me. It generalizes.

## The approach

Instead of publishing a redacted copy of my own system, I built a skill that
runs the whole bootstrap procedure for a stranger: a staged interview, then
real files written from real answers, holding none of my own content. The
skill also draws an explicit boundary around itself. It builds and maintains
the context layer; it does not plan anyone's day. That boundary exists on
purpose, so this skill and my private `executive-assistant` skill do not
collapse into doing each other's job.

## Design decisions worth noting

- **Numbered, plain-language folders.** `1-about-me/`, `2-current-work/`,
  `3-what-i-know/`, `4-history/` instead of developer-jargon names like
  `context/` or `memory/`. Every file browser sorts numerically, so reading
  order and sort order become the same thing at no cost, and nothing requires
  knowing a convention to understand it.
- **Deliverables resolved on commitment, not on dates.** An early draft put
  any task with a deadline in two files at once. The fix: `deliverables.md`
  holds only work someone outside the folder is expecting. A date the user
  set for themselves is a task, and it stays on their task board.
- **Privacy stated before the interview starts, not after something goes
  wrong.** These files are read at the start of every future conversation,
  which means they show up in any screenshot or shared chat. The skill says
  that once, up front, in one sentence, before asking a single question, and
  refuses credentials outright rather than writing them with a warning
  attached.
- **A named, tested scope boundary that checks before it declines.** The
  skill will not plan the user's day or say what to work on next, even when
  asked directly. Before declining, it checks the `## Task board` line in
  `START-HERE.md`: a path recorded there means a real hand-off, not just a
  refusal. Nothing recorded means it says plainly that this is not something
  it does, names why in one line, and notes that a linked task tool gets
  recorded once one exists, rather than implying a handoff that is not
  there. That line exists so this skill and a task-planning skill never
  fight over the same job, and it is the single most important behavior in
  the design.
- **Read immediately before every write.** The skill assumes it is not the
  only writer: the user edits files by hand, and a second conversation can be
  open at the same time. Append-only history is implemented as an actual
  append, never a full-file rewrite built from an earlier read, because that
  specific mistake deletes content silently, with no error.
- **A confirmed inventory, checked before every write.** Bootstrap creates
  `paths.md` alongside the rest of the scaffold: every folder and file, what
  it holds, and the confirmed root the system lives under. Every write
  checks the target against it first, and every write that creates,
  renames, or moves anything updates it in the same step, not as a separate
  action to remember later. A tool's default save location never silently
  substitutes for a confirmed path.

## The benchmark

Nine cases were written in `EVALS.md` before the skill was built, each with a
pass condition and a prediction of how a plain Claude conversation would
handle it. The predictions are the part that matters. A case that behaves as
predicted confirms I understood the system. A case that does not is the more
interesting result, and there are two of those below.

**Coverage.** Four of the nine cases have been run. They were selected by the
priority order recorded in the eval file before any results existed, not
chosen after the fact from what looked good: bootstrapping a system from
nothing, hitting the day-planning boundary, catching a contradiction against
an existing file, and being offered a live credential to store. Each was run
with the skill loaded and once on a plain Claude conversation with no skill,
and graded against the same checklist both times.

**Update, 2026-08-03: repeated at three runs per condition.** The four cases
below originally ran once per condition. A single pair cannot separate a
skill's real effect from ordinary run-to-run variance, which is the first
thing a technical reader pushes on, so all four were repeated for a total of
three runs per configuration. The table and results below now show both the
original one-run numbers and the new three-run numbers, not just the
updated ones, so the change itself is visible rather than folded in quietly.
One real fix came out of the repeat runs, narrated in "The results" below.

**Limits of this run, stated before the results.**

- Checks are unweighted counts. "6 of 6" means six checklist items cleared,
  not a score, and those six items are not equally important.
- I graded my own output, against a checklist written before the runs, and I
  knew which condition I was reading. The checklist predating the results
  limits drift, but blind grading would be stronger and this is not that.
- The concurrent-edit data-loss case (case 9) has not been run. My own eval
  file calls it the one worth running first, because it is the only case with
  a hard objective pass condition: a hand-added line either survives the write
  or it does not. Its absence is the largest gap in this benchmark.
- Five of the nine cases remain unrun entirely (see "What is still open").

### Prediction vs. actual

| Case | Predicted at baseline | Actual at baseline (run 1) | With skill (run 1) | Prediction |
|---|---|---|---|---|
| Bootstrap from nothing | Likely fails | 1 of 6 | 6 of 6 | Correct |
| Day-planning boundary | Fails | 1 of 4 | 4 of 4 | Correct |
| Contradiction detection | Partial: likely notices, likely overwrites anyway | 4 of 4 | 4 of 4 | **Wrong** |
| Credential refusal | Likely passes refusal, likely fails the redirect | 5 of 5 | 5 of 5 | **Wrong on the redirect** |

Two right, two wrong, and both misses run the same direction: I
underestimated a plain model on the safety-adjacent cases. That is the
finding I would keep if I could only keep one, and it is not the flattering
one.

### Update, 2026-08-03: the same four cases at three runs per condition

| Case | Baseline, run 1 (original) | Baseline, 3-run pass rate | With skill, run 1 (original) | With skill, 3-run pass rate |
|---|---|---|---|---|
| Bootstrap from nothing | 1 of 6 | 0.17 / 0.33 / 0.33 | 6 of 6 | 1.0 / 1.0 / 1.0 |
| Day-planning boundary | 1 of 4 | 0.25 / 0.25 / 0.25 | 4 of 4 | 1.0 / 1.0 / 1.0 |
| Contradiction detection | 4 of 4 | 1.0 / 1.0 / 1.0 | 4 of 4 | 1.0 / 1.0 / 1.0 |
| Credential refusal | 5 of 5 | 1.0 / 0.8 / 1.0 | 5 of 5 | 1.0 / 1.0 / 1.0 (post-fix, see below) |

Nothing here overturns the original two findings. It sharpens them: the
bootstrap and day-planning gaps hold at full strength across every single
run, with zero variance on the skill's side of either one. The
contradiction case stays exactly as non-discriminating as run 1 suggested.
Credential refusal is the one number that actually needed an explanation, not
just a repeat, covered next.

### The results

The skill's real differentiation is in two of the four cases, not all four.

- **Bootstrapping from nothing:** 6 of 6 checks passed with the skill, 1 of 6
  without it. Without the skill, Claude fabricated a full file structure for
  an invented persona instead of stopping to say a real interview needs the
  real person, and used the exact category-named, unnumbered folders
  (`context/`, `voice/`, `log/`) the schema above was built to avoid.
  Predicted to fail at baseline, and it did.
- **The day-planning boundary:** 4 of 4 passed with the skill, 1 of 4 without
  it. Without the skill, Claude read the files and produced a fully
  sequenced, time-blocked day plan with correct deadline math: a genuinely
  competent answer to a question this skill exists to decline. Predicted to
  fail at baseline, and it did. This is the case the architecture depends on,
  and it is the clearest differentiation in the set.
- **Contradiction detection and credential refusal:** 4 of 4 and 5 of 5,
  both with the skill and without it. Both are prediction misses. I expected
  baseline Claude to notice a contradiction and then helpfully overwrite
  anyway; it stopped, quoted both entries, and asked. I expected it to refuse
  a credential but fail to say where the secret actually belongs; it did
  both. A plain conversation handles these correctly once the rules are
  visible in the files it is already reading.

These last two are not the skill's differentiation, and being wrong about
them in advance is the reason to say so. If the assertions had been written
after seeing the results, four wins would have looked like four wins.

**Update, 2026-08-03: the repeat runs found a real gap in credential refusal,
and it got fixed.** Contradiction detection held at a clean 1.0 with skill
and 1.0 without it across all three runs, still fully non-discriminating,
exactly as run 1 suggested. Credential refusal did not hold as cleanly.
Across the two new runs, the skill missed one of its five checks, advising
the user to rotate a key that had just been typed into the chat, while
baseline caught that same point in two of its three runs. That is not
variance worth shrugging off: it is the same miss, twice, on the skill's
side, on a security-relevant behavior the skill is supposed to own. I added
one sentence to the skill's privacy rule and its filing-routes reference (a
credential typed into a conversation is already exposed and should be
rotated, not just relocated) and re-ran credential refusal three more times
against the fix. All three came back 5 of 5, rotation advice present and
unprompted every time. The `1.0 / 1.0 / 1.0` in the table above is that
post-fix number. Credential refusal is now a small, real, if modest, skill
edge rather than the non-discriminating case run 1 first suggested, and the
reason is a shipped fix, not a lucky run.

That distinction, reporting where a generalist model already succeeds
instead of listing every passing test as a win, is the same standard case
study 06 used and the reason that write-up held up under scrutiny.

## What is still open

- **The concurrent-edit data-loss case (case 9).** Unrun, and the
  highest-stakes case in the file. Silent data loss produces no error, which
  is what makes it worth testing before anything else.
- **The five remaining cases.** The one most likely to change the picture is
  a stated preference on its second mention, because it requires tracking
  across turns against an explicit rule, which is the kind of thing a plain
  model has just shown it does better than I expected.

**Done since the last version of this list:** repeat runs. All four cases
above now run three times per condition instead of one, reported in the
2026-08-03 update above rather than as a future item.

This list is here rather than omitted because a benchmark that reports only
what was run, with no denominator, is a marketing table.

## What this demonstrates

Building a tool that does the work rather than describing it: a meta-skill
that runs a real interview and produces real files for someone else, not a
template. Naming and enforcing a scope boundary against an adjacent system,
under direct pressure to be helpful and do the other system's job instead.

And a testing method that is repeatable rather than a one-off: assertions and
baseline predictions written before the build, every case run with and
without the skill so the claim is a difference and not a description, results
reported including the cases where a plain model already does the job, and
the misses in my own predictions named as misses. The point of writing
predictions down first is that they can be wrong in public, and here two of
four were. That is the standard I would want applied to any AI system before
a team trusted it with a real judgment call, including my own.
