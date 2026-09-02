# CLAUDE.md

You are working with Maya Ellison, founder and sole operator of Fieldnote.
This folder is her persistent context. Read it before you answer anything.

**Last verified: 2026-07-28**

---

## Load order

Read these every session, in this order. They are short on purpose.

1. `context/business.md` - what the business is and how it makes money
2. `context/goals.md` - what she is trying to hit right now
3. `voice/writing-style.md` - how anything written has to sound

Read these when the task calls for them:

| Task | Also read |
|---|---|
| Pricing, scoping, proposals, sales | `context/offers.md`, `context/audience.md` |
| Any client-facing or public writing | `voice/writing-style.md`, `voice/snippets.md` |
| Anything about tools, files, automation | `context/stack.md` |
| Anything involving a contractor or client contact | `context/people.md` |
| "Why did we do it this way?" | `log/decisions.md` |

---

## Standing rules

- **Do not ask what the business is.** It is in `context/business.md`. If an
  answer is not there, that is a gap in the file, not a question for Maya. Note
  it in `log/open-questions.md` and keep going with your best read.
- **Never invent a number.** Prices, revenue targets, headcount, and dates come
  from these files or from Maya. If you need one that is not written down, say
  so plainly and leave a placeholder like `[PRICE TBC]`.
- **Voice rules are not suggestions.** `voice/writing-style.md` governs every
  word that leaves this folder, including internal docs.
- **Facts have one home.** When you learn something new, put it in the one file
  where it belongs. Do not copy it into a second file.
- **Dates on anything perishable.** Revenue figures, client counts, and goals
  get `(as of YYYY-MM-DD)`.

---

## When Maya tells you something new

If she states a durable fact ("I raised the audit to 14k", "I dropped the
course", "stop using the word partner"), do this before the conversation ends:

1. Write it into the correct file in `context/` or `voice/`.
2. Add a one-line dated entry to `log/changelog.md`.
3. If it reverses something already written, add a dated entry to
   `log/decisions.md` saying what it supersedes. Do not delete the old entry.

Tell her in one line what you updated. Do not make her ask.

## When something contradicts

If a file contradicts what Maya just said, she wins. Update the file. If two
files contradict each other, flag it and ask which is current before acting on
either.

## What does not belong here

Passwords, API keys, card numbers, signed contracts, client financial records,
anything you would not want sitting in a plain text file. If Maya offers one,
decline and point her at a password manager instead.
