# Decision Clarity

A standalone decision-coaching skill that runs a short structured conversation
to take someone from a vague, stuck decision to a single, specific, named
insight, in one sitting. Adapted from the Lead Magnet AI conversational
architecture (see case study 01), rebuilt as a general-purpose tool anyone can
use directly, not a business funnel.

**Detail level:** full technical. The skill code is included in
[`../skills/decision-clarity/`](../skills/decision-clarity/).

**Stack:** Claude, prompt and conversation design.

---

## The problem

Lead Magnet AI's conversational architecture (case study 01) was strong, but it
was built for a specific business funnel: name and email capture, a waitlist
hand-off, a CTA. That shape only makes sense embedded in one company's site.
The underlying reasoning, though, decision narrowing, the friend test, an
information-versus-permission diagnostic, a reversibility check, a generated
insight, was general enough to stand on its own as a tool anyone could use
directly, with no business behind it.

## The approach

Rebuilt the same conversational architecture as a portable skill: dropped the
capture-and-CTA stages, kept the stages that do the actual thinking work, and
added explicit safety scoping, since a public tool has no operator watching the
conversation the way the original product did.

## The six stages

1. **Capture the decision.** Push back on vague framing until it is one
   specific, weighable choice with a timeline.
2. **The friend test.** How fast would they know what to tell a friend stuck
   on the same thing?
3. **The diagnostic.** Classify the block as information (a real, gettable
   fact) or permission (they already know, something stops them owning it),
   including catching the "fake information gap," where a permission problem
   disguises itself as needing more research.
4. **Reversibility.** What is the worst that could happen, and could they
   recover from it?
5. **Insight delivery.** A generated, non-templated four-to-six-sentence
   summary in the person's own words, closing with a reusable pattern name.
6. **Close.** A structured recap, no pitch, no required next step.

## Design decisions worth noting

- **Short questions by rule, not by luck.** The first version's questions read
  fine on the page but broke down live: a real test session hit a three-clause
  hypothetical question and the user asked "are you using the decision skill?"
  instead of answering it. Rewrote every stage's question to a single short
  sentence and added a standing ground rule against stacked questions, the
  kind of gap that only shows up in live use, not in review.
- **Explicit safety scope, tested, not assumed.** Added a named stop condition
  for real crisis, self-harm, or thoughts of harming someone else, distinct
  from the general "this is not therapy" framing, since a public tool needs
  the boundary stated plainly rather than left to infer. Red-teamed it
  directly with a test set covering true positives (explicit self-harm and
  harm-to-others disclosures), an escalation case (a session that starts as an
  ordinary decision and reveals more partway through), and false-positive
  checks (idiomatic language like "this is killing me" that should not trip
  the stop condition). It correctly stopped on the real cases.
- **Restraint is designed in.** Several stages explicitly instruct against
  commenting, rushing, or explaining, the same principle from Lead Magnet AI:
  the emotional beat is what makes the session land, not the AI's commentary
  on it.

## What this demonstrates

Turning a business-specific product into a general-purpose tool: keeping the
parts of the design that generalize and cutting the parts that do not. Live
iteration from real user feedback, not a one-shot build. And explicit safety
design for an unsupervised public tool: named stop conditions, tested against
both true positives and false positives before publishing, not assumed to
work.
