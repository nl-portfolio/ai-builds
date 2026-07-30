# Transcript

Everything said to the user, in order, verbatim.

---

## Turn 1

Yes, and it is worth doing properly rather than dumping a single notes file in
there.

The reason this keeps happening is that context lives in the conversation, and
conversations do not persist. The fix is to move the durable stuff out of chat
and into files that get read at the start of every session. Once it is in files,
it stops being your job to remember to say it.

Before I write anything, I need the actual content. A memory folder with generic
placeholders in it is worse than nothing, because you will trust it and it will
be wrong.

I am going to ask you 20 questions in four rounds. Answer in fragments, not
prose. Skip anything you do not have an answer for and I will log it as an open
question instead of guessing.

**Round 1: the business**

1. In one or two sentences, what does the business do and who pays for it?
2. What are the actual offers, with prices, and how does delivery work for each?
3. What have you deliberately stopped offering, and why? I want this written
   down so I do not suggest it back to you.
4. Where does new business actually come from, ranked?
5. Who is explicitly not a fit? Who do you turn away?

**Round 2: goals and constraints**

6. What are you trying to hit this year, and this quarter specifically?
7. What are you deliberately not doing right now, that someone might otherwise
   suggest?
8. What are the hard constraints on your time and capacity?
9. What tools do you actually work in day to day?
10. Who else is involved, and what do they own?

**Round 3: voice**

11. Describe how you want to sound, in your own words.
12. What words or phrases make you cringe when you see them in your own copy?
13. Any formatting rules? Punctuation, length, structure?
14. Show me a piece of your own writing you were happy with, or tell me the
    phrases that are distinctly yours.
15. What does a CTA look like when you write it?
16. Does the voice change by channel?

**Round 4: history**

17. What decisions have you already made that you do not want re-litigated?
18. What is the background that gives you credibility?
19. What do you find yourself re-explaining most often?
20. Anything that should never go in these files?

One thing I want to flag before you answer. There are two ways to build this,
and they fail differently.

**Option A, one big file.** Everything in a single `CLAUDE.md`. Simple, nothing
to navigate, and it always loads. It rots fast though, because updating one fact
means editing a wall of text, and it gets long enough that the important parts
get skimmed.

**Option B, an indexed folder.** A short entry file that says what to load and
when, with the actual content split by topic. More files to keep track of, but
each one is small enough to actually maintain, and I only load what a given task
needs.

I recommend B, and I would build it that way unless you push back. Your case is
the one it is designed for, because the content spans business facts, goals, and
writing rules, and those change on completely different schedules. Your prices
move once a year. Your quarterly goals move every quarter. Splitting them means
updating one without touching the other.

---

## Turn 2

Understood, and noted: you are not able to answer in this session, so I cannot
run the interview for real.

I am not going to leave you with an empty folder and a list of questions. Here
is what I am doing instead, stated plainly so nothing is misleading later.

I am building the full structure with **invented answers**, for a fictional
operator named Maya Ellison who runs a DTC operations consultancy. Everything is
labeled as simulated at the top of the intake file, and every derived fact traces
back to it. The structure, the load rules, the update protocol, and the
maintenance routine are all real and usable as-is. Only the facts are fake.

When you can answer the 20 questions, run through `intake/onboarding-interview.md`,
replace the answers, and the rest of the folder gets rewritten from them. That
takes about 20 minutes and it is the only step that needs you.

Building now.

---

## Turn 3

Done. `my-brain/` is built.

```
my-brain/
|- CLAUDE.md                     the entry point, read first every session
|- README.md                     what this is and how to wire it up
|- maintenance.md                the routine that keeps it from rotting
|- context/
|  |- business.md                what the business is, how money comes in
|  |- offers.md                  offers, prices, delivery, retired offers
|  |- audience.md                who is a fit, who gets declined
|  |- goals.md                   this year and this quarter, dated
|  |- stack.md                   tools and working preferences
|  \- people.md                  contractors, clients, referral sources
|- voice/
|  |- writing-style.md           voice rules, banned words, format by channel
|  \- snippets.md                approved bio, one-liner, pitch, CTAs
|- log/
|  |- decisions.md               append-only, eight seeded decisions
|  |- changelog.md               what changed in this folder, dated
|  \- open-questions.md          six gaps for the next session
\- intake/
   \- onboarding-interview.md    the 20 questions, with simulated answers
```

**How it actually works.** `CLAUDE.md` is the only file that always gets read. It
is short, and most of it is a table saying which other file to load for which
kind of task. Pricing question loads `offers.md`. Writing task loads
`writing-style.md`. That keeps every session cheap and keeps the individual files
small enough that you will actually update them.

**Four things in there that matter more than the content.**

`CLAUDE.md` has a standing rule that I do not ask what the business is. If the
answer is not in the files, that is a gap in the files, not a question for you.
It goes in `open-questions.md` and I keep working. That is the rule that stops
the re-explaining.

It also has an update protocol. When you say something durable in a chat, like
raising the audit price, I write it to the right file, log it in the changelog,
and tell you in one line what I changed. You do not have to remember to ask.

`decisions.md` is append-only. Eight decisions are seeded in it, dated to when
they were made. That file is the one that stops you re-litigating things you
already settled, and it is why I will not pitch you a course or a SaaS product.

Retired offers stay in `offers.md` in a Retired section rather than getting
deleted, so I do not resurrect them six months from now.

**Two honest caveats.**

Every fact in there is invented. The prices, the revenue numbers, the client
list, the phrases in `snippets.md`. Do not use any of it until you have replaced
it. The intake file says so at the top in a callout so a future session cannot
miss it.

And no file makes this automatic on its own. You have to attach the folder to the
session, or paste `CLAUDE.md` into a project's custom instructions. `README.md`
covers all three setups.

**What to do next, in order.**

1. Open `intake/onboarding-interview.md` and answer the 20 questions for real.
   Fragments are fine.
2. Tell me they are answered and I will rewrite `context/` and `voice/` from
   them, and clear the simulated-content warning.
3. Wire up whichever setup you use, per the README.
4. Once a month, say "run the monthly pass on my-brain" and I will walk the
   stale dates and the open questions with you.

The habit that makes this work is small. Any time you catch yourself typing an
explanation you have typed before, say **add that to my-brain**. That is the
whole system.
