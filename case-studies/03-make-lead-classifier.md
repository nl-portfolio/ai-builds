# Make.com Lead Classifier

A five-path lead-qualification automation. A form submission comes in, gets
classified by a waterfall of rules into one of five behavioral segments, is
stored with custom fields, and is routed to the matching email track. No manual
triage.

**Detail level:** full technical. This build exposes no personal or sensitive
data, so the logic is published in full.

**Stack:** Tally (form), Make.com (logic and routing), MailerLite (storage and
segmentation).

---

## The flow

```
Tally form submission
        |
        v
Set Multiple Variables   (classification logic)
        |
        v
MailerLite: Create/Update Subscriber   (store data + custom fields)
        |
        v
Router   (filter by classification)
        |
   +----+----+----+----+----+
   v    v    v    v    v
 5 MailerLite "Add to Group" modules (one per segment)
```

## The classification logic

The core of the build is a single computed `classification` variable that runs a
**waterfall**: rules are evaluated in priority order and the first match wins.
Six intermediate boolean variables feed it.

Intermediate signals:

- `is_checkbox_override` — the person explicitly acknowledged their own pattern.
- `is_values_empty` — the "does this involve something you care about" field is
  empty, which signals the wrong type of decision for this funnel.
- `is_no_gap` — they would not give advice, or would take just as long deciding
  for someone else (low self-awareness of the gap).
- `is_calibrating` — a brand-new decision they would resolve fast for others.
- `is_pattern_moderate` — a 2-to-4-week-old decision, self-aware, no override.
- `is_pattern_high` — a decision older than a month with the same self-awareness.

Final waterfall (first match wins):

1. **Pattern high priority** — acknowledged pattern (`checkbox`) and a timeline
   of 2-4 weeks or longer. Rationale: they see the pattern and it has persisted.
2. **Wrong decision** — the values field is empty. Rationale: wrong fit for this
   funnel, route to a different track.
3. **No gap** — would not give advice or would overthink for others too.
4. **Calibrating** — decided this week and would solve quickly for others.
5. **Pattern moderate** — a 2-to-4-week pattern, not yet acknowledged.
6. **Pattern high priority (fallback)** — a long-standing pattern.

Each outcome maps to one MailerLite group (`cp_pattern_high_priority`,
`cp_wrong_decision`, `cp_no_gap`, `cp_calibrating`, `cp_pattern_moderate`), and
each group triggers a different email sequence.

## Real engineering decisions and debugging

The interesting part of a no-code build is the same as any other build: the edge
cases and the failure modes. A few that this one handled:

- **Waterfall ordering matters.** The override check has to run before the
  pattern checks, or an acknowledged long-standing pattern would fall through to
  a weaker bucket. Priority order is the logic, not just the rules.
- **Router filters must reference the computed variable, not a literal string.**
  A classic failure here is filtering on the text `"classification"` instead of
  the variable's value, which makes every route silently fail. Only one route
  should ever pass per submission.
- **Type coercion on the checkbox.** Tally returns booleans; MailerLite custom
  fields expect text. Unmapped, the field arrives empty. Fixed at the mapping
  layer with an explicit boolean-to-text conversion.
- **Store first, route second.** The subscriber record is created and populated
  with all custom fields before any group assignment, so data is never lost even
  if a routing branch misbehaves.

The build shipped with a full test matrix: one deliberately crafted submission
per classification, each verified end to end (variables output the right class,
exactly one router branch passes, the subscriber lands in the right group, and
the templated email renders the custom fields rather than the raw tags).

## What this demonstrates

Rules-based classification and reliable routing in a no-code environment: the
same decomposition, priority logic, type handling, and end-to-end testing a
scripted integration needs, delivered on a platform a non-engineering team can
maintain. This is the exact shape of work an implementation or automation role
asks for.
