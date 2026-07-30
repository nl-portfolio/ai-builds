# Maintenance

A context folder that nobody updates is worse than no context folder, because it
gets trusted while it is wrong. This is the routine that keeps it honest.

---

## The 10-minute monthly pass

First working day of the month. Ask Claude:

> Run the monthly pass on my-brain.

Claude then:

1. Reads every file in `context/` and `voice/`.
2. Lists every dated fact older than 90 days and asks: still true?
3. Reads `log/open-questions.md` and asks the open ones.
4. Applies the answers, logs them in `log/changelog.md`, and reports what moved.

---

## The quarterly pass

Every quarter, plus after anything big (a price change, a new offer, dropping a
service, a new hire):

- Rewrite `context/goals.md` from scratch for the new quarter. Goals do not
  accumulate. Old ones get archived at the bottom of the file.
- Reread `context/offers.md` against what you are actually selling. Retired
  offers move to the "Retired" section rather than getting deleted, so Claude
  does not resurrect them.
- Skim `log/decisions.md`. If a decision no longer holds, add a new dated entry
  that supersedes it. Do not edit the old one.

---

## Signals the folder is going stale

Watch for these in normal use:

- Claude asks you something that is already written down. The file is either
  missing it or buried it. Fix the file.
- Claude uses a price or a name you no longer use. Something perishable was not
  dated and not updated.
- You catch yourself re-explaining something for the second time. It is not in
  the folder. Say "add that to my-brain" and it gets written down.

## The rule that matters most

Every time you find yourself typing an explanation you have typed before, stop
and say: **add that to my-brain.** That one habit is the whole system.
