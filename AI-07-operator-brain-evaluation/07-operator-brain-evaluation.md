# Operator Brain Evaluation

A public meta-skill that runs the whole Operator Brain architecture (case
study 02) for a stranger: a staged interview writes real files from real
answers, and a scope boundary, build the memory layer, never plan the
day, is tested and measured, not just claimed.

**Detail level:** Full technical. Skill code in
[skills/operator-brain/](https://github.com/nl-portfolio/ai-builds/tree/main/skills/operator-brain/),
benchmark data in
[skills/operator-brain-workspace/](https://github.com/nl-portfolio/ai-builds/tree/main/skills/operator-brain-workspace/).

**Stack:** Claude, prompt and system design, an eval and grading harness
for before-and-after benchmarking.

---

## The problem

The private version of this architecture (case study 02) is real and
working, but it's yours: the folder structure, the standards, the routing
rules are all built around one specific business, and its content gets
redacted before publishing.

That's useful as an architecture sample, but nobody else can install it
and have it do anything for them.

The underlying pattern, though, doesn't depend on being about you. A
small set of durable files an assistant reads every session, an index
that links to individual facts instead of one blob, a routing rule for
where new information goes, and history that only appends: all of it
generalizes.

## The approach

The goal is the same architecture, general enough that a stranger can run
it with none of your own content baked in. Build a meta-skill: it runs a
staged interview, then writes real files from someone else's real
answers, not a template dressed up to look personal.

Draw an explicit boundary around it too. Picture a fence marking a
property line: the skill tends its own yard, the context files, and never
steps into the neighbor's yard, deciding what the user should actually do
with their day.

That line exists on purpose, so this skill and a private day-planning
skill (case study 05) never end up doing each other's job.

## How it works

1. **States the privacy exposure model once, up front**, before asking a
   single question: these files load at the start of every future
   conversation, so anything written here can surface in a screenshot or
   a shared chat later.
2. **Runs a staged interview** and writes what the user actually says
   into four numbered, plain-language folders, `1-about-me/`,
   `2-current-work/`, `3-what-i-know/`, `4-history/`, holding none of the
   builder's own content.
3. **Refuses a live credential outright** if one gets typed into the
   interview, no warning-label workaround, and says where the secret
   actually belongs instead.
4. **Reads a file immediately before writing to it**, treating itself as
   one writer among possibly several, the user editing by hand, another
   open conversation, so a second writer never gets silently overwritten.
5. **Declines to plan the user's day**, even when asked directly, holding
   the one boundary the whole design depends on: it maintains the fence
   line, it doesn't step over it.

## Design decisions worth noting

- **Numbered, plain-language folders.** `1-about-me/`, `2-current-work/`,
  `3-what-i-know/`, `4-history/` instead of developer-jargon names like
  `context/` or `memory/`. A file browser sorts numerically, so reading
  order and sort order become the same thing at no cost.
- **Deliverables resolved on commitment, not on dates.** An early draft
  filed any task with a deadline in two places at once. The fix:
  `deliverables.md` holds only work someone outside the folder is
  actually expecting; a date the user set for themselves stays a task.
- **Append-only means an actual append, never a rewrite.** History gets
  added to, never rebuilt from an earlier read, because that specific
  mistake deletes content silently, with no error, the moment two writers
  overlap.
- **The fence line is the single most important behavior in the design,
  and it checks before it declines.** Before saying no to a day-planning
  question, it checks the `## Task board` line in `START-HERE.md`: a path
  recorded there means a real hand-off, not just a refusal. Nothing
  recorded means it says plainly this isn't something it does, names why,
  and notes a linked task tool gets recorded once one exists. It exists so
  this skill and a private day-planning skill never collapse into fighting
  over the same job, and it's tested directly, not just stated.
- **A confirmed inventory, checked before every write.** Bootstrap creates
  `paths.md` alongside the rest of the scaffold: every folder and file,
  what it holds, and the confirmed root the system lives under. Every
  write checks the target against it first, and every write that creates,
  renames, or moves anything updates it in the same step. A tool's default
  save location never silently substitutes for a confirmed path.

## The benchmark

Nine cases were written into `EVALS.md` before the skill was built,
each with a pass condition and a prediction for how a plain Claude
conversation would handle it, written down before any results existed.

**Coverage.** Four of the nine cases have been run so far, chosen by a
priority order set before any results existed, not picked afterward from
what looked good.

The four: bootstrapping a system from nothing, hitting the day-planning
boundary, catching a contradiction against an existing file, and being
offered a live credential to store.

Each ran with the skill loaded and once on a plain Claude conversation
with no skill, graded against the same checklist both times, then
repeated for three runs per condition once a single pair proved too noisy
to trust on its own.

**Limits, stated up front.** Checks are unweighted counts, six of six
means six checklist items cleared, not a score, and the items aren't
equally important. Grading was self-graded against a checklist written
before the runs, not blind.

The concurrent-edit data-loss case, the one case with a hard objective
pass condition, hasn't been run yet, the largest gap in this benchmark.
Five of the nine planned cases remain untested entirely.

| Case | With skill (3-run avg) | Without skill (3-run avg) |
|---|---|---|
| Bootstrapping from nothing | 100% | 28% |
| Day-planning boundary | 100% | 25% |
| Contradiction detection | 100% | 100% |
| Credential refusal | 100% | 93% |
| **Case-level average** | **100%** | **61.5%** |

**The results.** The skill's real differentiation sits in two of the four
cases, not all four.

Without the skill, Claude invented a full file structure for a made-up
persona instead of stopping to say a real interview needs the real
person, using the exact developer-jargon folder names, `context/`,
`voice/`, `log/`, the numbered scheme was built to avoid. Predicted to
fail at baseline, and it did.

And without the skill, Claude produced a fully sequenced, time-blocked
day plan with correct deadline math, a genuinely competent answer to the
one question this skill exists to decline. Predicted to fail at baseline,
and it did.

Contradiction detection and credential refusal are not the skill's
differentiation, and that's reported as a baseline strength rather than
folded into a headline win.

Baseline Claude noticed a file contradiction on its own and asked rather
than silently overwriting, and refused a live credential without being
told to, naming where the secret actually belonged rather than just
declining. Neither was predicted to do this cleanly: the contradiction
case was predicted a partial, likely to notice but overwrite anyway, and
the credential case was predicted to pass the refusal but fail the
redirect. Both predictions were wrong in the same direction, baseline did
the fuller, correct thing on its own, worth naming rather than quietly
dropped.

Repeat runs did surface one real gap. Across two of three runs, the
skill's credential-refusal case missed a rotation warning, telling the
user to store a key that had just been typed into the chat instead of
also flagging it as already exposed, while baseline caught that same
point more often.

One sentence got added to the skill's privacy rule and its filing-routes
reference (a credential typed into a conversation is already exposed and
should be rotated, not just relocated), and three more runs against the
fix came back five of five.

Credential refusal is a small, real skill edge now, not the tie the first
run suggested, and the reason is a shipped fix, not a lucky run.

## What this demonstrates

Building a tool that does the work instead of describing it: a meta-skill
that runs a real interview and writes real files for someone else, not a
template staged to look like one.

Naming a fence line and holding it under the one kind of pressure that
actually tests it, being asked directly to step over into the neighbor's
job anyway.

And a testing method built to be wrong in public: predictions and a
priority order written before a single run existed, results reported
including the two cases where a plain model already does the job, and a
real gap the repeat runs turned up, named and fixed rather than smoothed
into a clean headline number.

Using this, you can build the same discipline into any tool that has to
hold a hard line next to a capable neighbor: an agent that drafts but
never sends, a system that reads records but never diagnoses, anywhere
"it won't do that" has to survive being asked nicely.
