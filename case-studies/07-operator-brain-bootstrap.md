# Operator Brain Bootstrap

A public, general-purpose Claude skill that builds and maintains a persistent
context system for anyone, so an AI assistant stops resetting every
conversation. It is a meta-skill: it interviews a new user and produces their
own starter files, rather than shipping any of my own content. Adapted from
the Operator Brain architecture (see case study 02), the same move case study
06 made on case study 01.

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
- **A named, tested scope boundary.** The skill will not plan the user's day
  or say what to work on next, even when asked directly. That line exists so
  this skill and a task-planning skill never fight over the same job, and it
  is the single most important behavior in the design.
- **Read immediately before every write.** The skill assumes it is not the
  only writer: the user edits files by hand, and a second conversation can be
  open at the same time. Append-only history is implemented as an actual
  append, never a full-file rewrite built from an earlier read, because that
  specific mistake deletes content silently, with no error.

## The benchmark

Four scenarios, each run twice (once with the skill loaded, once on a plain
Claude conversation with no skill) and graded against the same checklist both
times: bootstrapping a system from nothing, hitting the day-planning
boundary, catching a contradiction against an existing file, and being
offered a live credential to store.

The honest result: the skill's real differentiation is in two of the four
cases, not all four.

- **Bootstrapping from nothing:** 6 of 6 checks passed with the skill, 1 of 6
  without it. Without the skill, Claude fabricated a full file structure for
  an invented persona instead of stopping to say a real interview needs the
  real person, and used the exact category-named, unnumbered folders
  (`context/`, `voice/`, `log/`) the schema above was built to avoid.
- **The day-planning boundary:** 4 of 4 passed with the skill, 1 of 4 without
  it. Without the skill, Claude read the files and produced a fully
  sequenced, time-blocked day plan with correct deadline math: a genuinely
  competent answer to a question this skill exists to decline.
- **Contradiction detection and credential refusal:** 4 of 4 and 5 of 5,
  both with the skill and without it. A plain Claude conversation already
  quotes conflicting entries, asks which is current, and declines to write a
  secret, once the rules are visible in the files it is reading. These two
  are not the skill's differentiation, and the case study says so rather than
  claiming credit for something a capable model already does on its own.

That distinction, reporting where a generalist model already succeeds
instead of listing every passing test as a win, is the same standard case
study 06 used and the reason that write-up held up under scrutiny.

## What this demonstrates

Building a tool that does the work rather than describing it: a meta-skill
that runs a real interview and produces real files for someone else, not a
template. Naming and enforcing a scope boundary against an adjacent system,
under direct pressure to be helpful and do the other system's job instead.
And a graded, before-and-after benchmark with an honest account of which
results are the tool's doing and which a competent model would reach on its
own, the same rigor a team would expect before trusting an internal AI
system with real judgment calls.
