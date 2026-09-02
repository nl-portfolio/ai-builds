# Lead Magnet AI

A Claude-powered conversational agent that replaces a static intake form.
Instead of seven form fields and a follow-up email, you spend eight to twelve
minutes in a live conversation and walk away with a specific, personalized
insight, before you ever see an invitation to join anything.

**Detail level:** Architecture and design. The system prompt is the
product, so it isn't published here. Everything about how the build is
structured and integrated is.

**Stack:** Claude API, Make.com, MailerLite, WordPress.

---

## The problem

The funnel this replaced was a seven-question static form. You answer, you get
sorted into a bucket behind the scenes, and the payoff, if there is one,
arrives later in an email you may or may not open.

You give real information and get nothing back in the moment. The invitation
that follows feels unearned, because nothing has actually happened yet.

The goal: give you something real inside the session itself, so that by the
time an invitation shows up, you've already felt the value.

## The approach

Every stuck decision gets sorted behind one of two doors before anything else
happens: real information you're missing, or permission you haven't given
yourself.

That two-door split, information versus permission, replaces what used to be
five routing buckets in the old form's backend logic. It's the diagnostic
running underneath the whole conversation, something you experience directly,
not something that happens behind a submit button.

One Claude agent runs the staged conversation. You don't feel classified. You
feel read.

## Conversation architecture

Seven stages, eight to twelve messages, eight to twelve minutes:

1. **Capture.** Name and email come first, so every later message is personal,
   and your lead is saved even if you drop off before the end.
2. **The decision.** The agent pulls out one specific choice and its timeline,
   pushing back on vague answers like "my career" until you've named a single,
   weighable decision.
3. **The friend test.** You're asked what you'd tell a friend stuck in the
   same spot, an answer that comes faster and clearer than the one you'd give
   yourself. The agent doesn't point at that gap. It lets you feel it.
4. **The diagnostic.** The two doors open here: *information*, a fact you're
   missing, or *permission*, something you already know but haven't owned.
   Watch for the disguise, a permission problem wearing a research excuse, a
   "fake information gap," moved through the right door.
5. **Reversibility.** One grounding question shrinks the stakes by naming the
   actual worst case out loud.
6. **Insight delivery.** A four-to-six-sentence, personalized summary, in your
   own words: your decision, your specific block, what you said in the friend
   test, whether it's reversible, and a reusable pattern name. Specific enough
   that people screenshot it.
7. **Snapshot and CTA.** One line inviting you to the waitlist, no price, no
   pitch, plus a snapshot email to keep.

## Design decisions worth noting

- **The insight is generated, never templated.** A weak version says "trust
  yourself more." The prompt must quote your exact decision, name your
  specific fear, and close with a reusable pattern label, a quality bar that's
  written into the prompt and tested, not assumed.
- **Two doors instead of five buckets.** The old form's five routing buckets
  collapsed into one binary: information or permission, making the in-session
  logic tractable and the insight sharper than a five-way sort could ever be
  in real time.
- **Restraint is designed in.** Several stages tell the agent not to comment,
  rush, or explain: the tension, the recognition, and the relief are what make
  the session land. It steps back exactly when filling the silence would be
  tempting.

## Integration, designed but not yet deployed

The agent is built to embed on a WordPress site, backed by a Make.com
scenario. On completion, the backend is designed to capture a structured
snapshot block from the model's output, and the Make.com scenario is designed
to:

1. send your personalized snapshot email through MailerLite,
2. add you to the list with classification tags (`information`,
   `permission`, and an `irreversible` urgency flag),
3. log the structured lead record: decision, timeline, block type, the
   specific block, reversibility, and the pattern name.

Every conversation becomes a clean, taggable record that can drive the email
sequence that follows.

## What this demonstrates

This is end-to-end AI product design, not a wrapper around a chat box. It's
conversation and prompt architecture, a two-door classification handled
entirely inside natural dialogue instead of a form, and output-quality
constraints tested against a real bar.

The build ties it all together: an LLM API, an automation platform, an email
system, and a website working as one flow.

Using this, you can build the same pattern into anything that currently asks
someone to fill out a form and wait: an intake flow, a qualification funnel,
an onboarding sequence.

Anywhere the real job is sorting someone through one of two doors, and giving
them something back before they leave the room.
