# Lead Magnet AI

A Claude-powered conversational product designed to run a 10-minute structured
decision diagnostic, deliver a personalized insight during the session, and
hand the visitor off to a waitlist. Designed to replace a static intake form.

**Detail level:** architecture and design. The system prompt is the product, so
it is not published here. Everything about how it is built and integrated is.

**Stack:** Claude API, Make.com, MailerLite, WordPress.

---

## The problem

The previous funnel was a seven-question static form. It classified people and
deferred the payoff to an email, so the visitor gave a lot and got nothing back
in the moment. Conversion was weak and the hand-off to the next step felt
unearned.

The goal: give the visitor something real inside the session, so that by the
time an invitation appears, they have already felt the value.

## The approach

A single Claude agent runs a staged conversation that moves a person from a
vague, stuck decision to a specific, named insight. The classification that used
to live in the form is now embedded in the conversation itself. The person does
not feel processed; they feel read.

## Conversation architecture

Seven stages, 8 to 12 messages, 8 to 12 minutes:

1. **Capture.** Name and email first, so every later message is personal and the
   lead is saved even on drop-off.
2. **The decision.** Pull out one specific choice and its timeline. Push back on
   vague answers ("my career") until it is a single weighable decision.
3. **The friend test.** Surface the core tension: they would solve this for
   someone else far faster than for themselves. The agent does not point at the
   gap; it lets the person feel it.
4. **The diagnostic.** The heart of the session. Classify the block as
   *information* (a real, gettable missing fact) or *permission* (they know the
   answer and something stops them owning it). This stage includes explicit
   handling of the "fake information gap," where a permission problem disguises
   itself as a missing fact, and transitions it deliberately.
5. **Reversibility.** One grounding question that shrinks perceived stakes by
   naming the actual worst case.
6. **Insight delivery.** A four-to-six-sentence, personalized summary in the
   person's own words: their decision, their specific block, their friend-test
   answer, whether it is reversible, and a reusable pattern name. Specific enough
   that people screenshot it.
7. **Snapshot and CTA.** One line for the waitlist, no price, no pitch, plus a
   snapshot email.

## Design decisions worth noting

- **The insight is generated, not templated.** A weak version says "you should
  trust yourself more." The agent is constrained to quote the person's exact
  decision, name the specific fear, and end with a pattern label they can reuse.
  The quality bar for that output is written into the prompt and tested.
- **Two clean pathways instead of five buckets.** The old form had five routing
  buckets. Collapsing to information versus permission made the in-session logic
  tractable and the insight sharper.
- **Restraint is designed in.** Several stages explicitly instruct the agent to
  not comment, not rush, and not explain, because the emotional beat (tension,
  recognition, relief) is what makes the session land.

## Integration (designed, not yet deployed)

The agent is designed to embed on a WordPress site, backed by a Make.com
scenario. On completion, the backend is designed to capture a structured
snapshot block from the model output, and the Make.com scenario is designed to:

1. send the personalized snapshot email through MailerLite,
2. add the person to the list with classification tags
   (`information`, `permission`, and an `irreversible` urgency flag),
3. log the structured lead record (decision, timeline, block type, specific
   block, reversibility, pattern name).

## Structured data captured per session

Name, email, decision (verbatim), timeline, friend-test answer, block type
(information or permission), the specific block, reversibility, worst case, and
the pattern name. This turns each conversation into a clean, taggable record that
drives the downstream email sequence.

## What this demonstrates

End-to-end AI product design: conversation and prompt architecture, a real
classification task handled inside natural dialogue, output-quality constraints
and guardrails, and integration across an LLM API, an automation platform, an
email system, and a website. Not a wrapper around a chat box, a designed system
with a job to do.
