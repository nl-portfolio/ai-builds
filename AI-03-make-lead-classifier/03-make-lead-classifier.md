# Make.com Lead Classifier

A no-code lead-qualification automation: a Tally form feeds a priority-ordered
waterfall in Make.com, the subscriber record gets stored before anything
routes, and each of five segments lands in its own MailerLite email track.

**Detail level:** Full technical. This build exposes no personal or sensitive
data, so the logic is published in full.

**Stack:** Tally (form), Make.com (logic and routing), MailerLite (storage
and segmentation).

---

## The problem

You've signed up for enough mailing lists to know the letdown of a generic
follow-up. Building your own list, you don't want to be that sender.

But hand-picking a response for every submission doesn't scale past a handful
a day, and a generic reply is exactly the letdown you're trying not to hand
someone else. The goal is a system that reads each submission and routes it
correctly the instant someone hits submit, with no one checking a queue.

## The approach

The core move is a single computed variable that runs a waterfall: picture a
stack of gates, one under the other, in a fixed order. Each submission drops
through the stack and stops the moment it hits a gate that's open for it,
never reaching the gates below.

Six boolean signals, built from the raw form answers, feed that waterfall.
Rules run in priority order and the first match wins, sorting every submission
into one of five segments before a person ever sees it.

## How it works

Six steps run automatically, start to finish:

1. **A Tally form captures the raw signals**: an override checkbox the
   person checks themselves, whether the decision involves something they
   actually care about, how long they've sat with it, and whether they'd
   give someone else clear advice on the same question.
2. **Six boolean variables get computed from those answers**, then feed the
   waterfall. The override check runs first, so an acknowledged,
   long-standing pattern never falls through to a weaker gate below it.
3. **The waterfall runs six rules, first match wins.** An acknowledged,
   long-standing pattern outranks everything below it. An empty values
   field routes to a different track entirely, since it signals the wrong
   kind of decision for this funnel. Everything else sorts by how fresh the
   decision is.
4. **The subscriber record is created and fully populated in MailerLite
   before anything routes.** Store first, route second, so a misfiring
   branch downstream never costs the lead's data.
5. **A router filters on the computed classification variable**, five
   branches wide. Only one route should ever pass per submission; the
   waterfall already decided which.
6. **Each outcome maps to its own MailerLite group** (`cp_pattern_high_priority`,
   `cp_wrong_decision`, `cp_no_gap`, `cp_calibrating`, `cp_pattern_moderate`),
   and each group triggers its own email track, no manual triage between
   submission and send.

## Design decisions worth noting

- **Gate order is the actual logic.** The override check has to run before
  the pattern checks, or an acknowledged, long-standing pattern falls
  through to a weaker bucket that never gets it a second look. Priority
  order carries the actual decision, not just the individual rules.
- **Filters reference the computed variable, not a literal string.**
  Filtering on the text "classification" instead of its value makes every
  route silently fail. A router with zero passing branches looks fine until
  you check.
- **Type coercion on the checkbox.** Tally returns a boolean; MailerLite's
  custom field expects text. Left unmapped, the field arrives empty. Fixed
  with an explicit boolean-to-text conversion at the mapping layer.
- **The build shipped as five sequential modules, not one script.** Set
  Multiple Variables computes the waterfall, a Create/Update Subscriber
  module stores the record, a Router filters on the result, and five Add to
  Group modules close it out, each one inspectable and testable on its own.
- **Shipped with a full test matrix.** One deliberately crafted submission
  per classification, each verified end to end: the right class computes,
  exactly one gate opens, the subscriber lands in the right group, and the
  email renders real values instead of raw tags.

## What this demonstrates

This is rules-based classification and reliable routing in a no-code
environment: the same decomposition, priority logic, type handling, and
end-to-end testing a scripted integration needs, delivered on a platform a
non-engineering team can maintain.

Using this, you can build the same waterfall pattern into anything that has
to sort an incoming stream into the right bucket without a human checking a
queue: support ticket triage, application screening, any intake form
standing between a submission and the right next step.
