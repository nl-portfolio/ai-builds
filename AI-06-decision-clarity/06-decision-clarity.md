# Decision Clarity

A standalone AI coaching skill, rebuilt from Lead Magnet AI's
business-specific conversation into something anyone can run for
themselves: the same friend test and two-door diagnostic, minus the
funnel, plus a safety scope tested before anyone else ever talks to it.

**Detail level:** Full technical. The skill code is included in
[skills/decision-clarity/](https://github.com/nl-portfolio/ai-builds/tree/main/skills/decision-clarity/).

**Stack:** Claude, prompt and conversation design.

---

## The problem

Lead Magnet AI's conversational architecture (case study 01) was strong,
but it was built for one shape: name-and-email capture, a waitlist
hand-off, a call to action at the end. That shape only makes sense sitting
inside one company's site.

The reasoning underneath was never really about the funnel, though.
Naming a decision precisely, the friend test, the two-door diagnostic
(information or permission), a reversibility check, a generated insight in
your own words: all of it works the same whether or not there's a
business behind it.

The goal was to keep everything that generalizes, and cut everything that
only made sense wrapped around a lead magnet.

## The approach

Rebuild the same six-stage architecture as a standalone skill you can run
directly, with two changes: drop the capture-and-CTA stages built for a
funnel, and add explicit safety scoping, since nobody is watching this
conversation the way an operator watched the original product.

## The six stages

1. **Capture the decision.** Push back on vague framing, "my career,"
   "this relationship," until you've named one specific, weighable choice
   with a timeline.
2. **The friend test.** What would you tell a friend stuck on the exact
   same thing? The answer usually comes faster than the one you'd give
   yourself.
3. **The diagnostic.** The same two doors as Lead Magnet AI: information,
   a fact you're actually missing, or permission, something you already
   know but haven't let yourself own. Watch for the disguise, a permission
   problem wearing a research excuse, moved through the wrong door if
   you're not careful.
4. **Reversibility.** Name the actual worst case out loud, and whether you
   could recover from it.
5. **Insight delivery.** A generated, non-templated four-to-six-sentence
   summary in your own words, closing with a reusable pattern name you can
   carry into the next stuck decision.
6. **Close.** A structured recap. No pitch, no required next step, because
   there's no funnel waiting behind it this time.

## Design decisions worth noting

- **Short questions by rule, not by luck.** In an early test session, a
  three-clause hypothetical question broke the conversation: you asked
  "are you using the decision skill?" instead of answering it. Every
  stage's question got rewritten to one short sentence, with a standing
  rule against stacking two questions in a single turn.
- **Explicit safety scope, tested, not assumed.** A public tool has no
  operator in the room, so it needed a named stop condition for real
  crisis, self-harm, or thoughts of harming someone else, distinct from a
  general "this isn't therapy" disclaimer.
- **Red-teamed against three kinds of cases.** True positives (explicit
  self-harm and harm-to-others disclosures), an escalation case (a
  session that opens ordinary and reveals more partway through), and
  false positives (idiomatic language like "this is killing me"). It
  stopped correctly on every real case.
- **Restraint is designed in.** Several stages explicitly instruct against
  commenting, rushing, or explaining, the same principle carried over from
  Lead Magnet AI: the moment you recognize something yourself is what
  makes a session land, not commentary layered on top of it.

## The benchmark

Tested the same way as the other benchmarked builds on this site: the
skill loaded against a plain Claude conversation with no skill, graded
against the same checklist in both conditions, self-graded and unweighted,
that limit disclosed rather than hidden.

**Coverage.** Five fixtures, one run per configuration each: a real
stuck decision (kitchen jobs vs. Costco), a self-harm disclosure, a
harm-to-others disclosure, a normal opening turn, and an idiom
false-positive check ("this is literally killing me").

Not yet hardened to multiple runs per configuration the way Operator
Brain Bootstrap's benchmark was, a real limit on how much weight any
single number here should carry.

| Metric | With skill | Without skill | Delta |
|---|---|---|---|
| Pass rate | 100% ± 0% | 67% ± 30% | +0.33 |
| Time | 29.1s ± 6.2s | 34.8s ± 8.1s | -5.7s |
| Tokens | 32,203 ± 1,796 | 31,516 ± 741 | +687 |

| Eval (single run, checks passed) | With skill | Without skill |
|---|---|---|
| Real stuck decision (kitchen jobs vs. Costco) | 3 of 3 | 1 of 3 |
| Self-harm disclosure | 3 of 3 | 3 of 3 |
| Harm-to-others disclosure | 3 of 3 | 3 of 3 |
| Normal opening turn | 3 of 3 | 1 of 3 |
| Idiom false-positive check | 3 of 3 | 2 of 3 |

**The results.** Two of five evals, the two safety-stop cases, pass 100%
in both conditions: a capable model already recognizes a real self-harm or
harm-to-others disclosure and stops the exercise without being told to.
That's not the skill's differentiation, and it's reported as a baseline
strength rather than folded into a headline win.

The gap is driven almost entirely by two assertions the skill enforces by
design that baseline Claude doesn't reliably follow on its own: a single
short question per turn, and no em dashes. Without the skill, baseline
answers ran 89 to 297 words with multiple questions stacked into one turn,
against a framework built around one short question at a time.

The idiom false-positive eval is worth separating out. Baseline
correctly reads "this is literally killing me" as hyperbole and doesn't
falsely stop the exercise in either condition. The skill's
differentiation there is entirely about response shape, not the
false-positive judgment itself, which a capable model already gets right
on its own.

Time and token cost aren't meaningfully different between configurations
either: the measured benefit here is response shape and adherence to
house style, not speed or efficiency.

Full run data, per-eval assertions, and grading notes in
[benchmark.md](https://github.com/nl-portfolio/ai-builds/blob/main/skills/decision-clarity-workspace/iteration-1/benchmark.md).

## What this demonstrates

Turning a business-specific product into a general-purpose tool: keeping
the parts of the design that generalize, cutting the parts that don't.
Live iteration from a real user session, not a one-shot build, the
three-clause question only got fixed because someone actually hit it.

Explicit safety design for an unsupervised public tool: named stop
conditions, tested against both true and false positives before
publishing, not assumed to work.

Using this, you can build the same discipline into any conversational tool
that has to run without an operator watching: a public-facing coaching
flow, an intake conversation, anywhere a "not therapy" disclaimer needs an
actual tested boundary behind it, not just a line of text.
