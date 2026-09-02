# Maintenance Pass

An operator system decays quietly. This pass is what keeps it worth loading.

**Nothing is changed without approval.** The pass produces findings and
proposals. The user decides.

---

## The eight checks

Run all eight. Report findings even when the count is zero, so the user knows
the check ran rather than assuming it was skipped.

### 1. Stale

A dated file whose date sits far behind the rest of the system, or that
describes a priority the user has visibly moved past in conversation.

Flag: file, its date, the newest date elsewhere in the system, and the specific
line that looks out of date.

### 2. Contradiction

Two files making incompatible claims.

Report both, quote both, do not pick a winner. The user resolves it. Guessing
here is how a system starts confidently telling someone the wrong thing about
their own business.

### 3. Duplication

The same fact stated in more than one place.

Propose which copy is canonical (usually the one in the more specific file) and
turn the other into a one-line pointer.

### 4. Orphans

Two directions:
- Notes in `3-what-i-know/notes/` with no line in `3-what-i-know/index.md`. They
  will never be loaded.
- Index lines pointing at files that do not exist. They waste a read.

### 5. Bloat

Any single file grown past the point of being cheap to load, or holding more
than one subject.

Propose a split along the subject line, and the index or pointer updates the
split requires.

### 6. Undated log entries

Any entry in `4-history/decisions.md` or `4-history/progress.md` without a date.
Append-only history is only useful in order. Propose the date if it can be
inferred from surrounding entries, and say it is inferred.

### 7. Size budgets

Check every file against the table below. An undefined budget is a decorative
rule, so these are the numbers.

| Item | Target | Hard ceiling | Action at ceiling |
|---|---|---|---|
| `START-HERE.md` | 250 words | 400 | Move detail into a linked file |
| Each `1-about-me/` file | 300 words | 600 | Propose a split |
| One `index.md` line | 15 words | 25 | Rewrite the summary |
| `index.md` total | 40 lines | 80 | Propose consolidating notes |
| One note | 80 words | 150 | It is two notes. Propose the split |
| `deliverables.md` active rows | 15 | 30 | Ask what is actually still committed |
| `4-history/decisions.md` | no limit | 200 entries | Move entries over a year old to `old-versions/` |
| `4-history/progress.md` | no limit | 12 months | Move older months to `old-versions/` |

**Always-loaded footprint.** `START-HERE.md` plus the four `1-about-me/` files
plus `3-what-i-know/index.md` are read at the start of every session. Budget:
under 2,000 words total.

That footprint is the one number that matters most, because it is the only cost
paid on every single session forever. Everything else loads on demand and costs
nothing until it is needed.

### 8. `paths.md` drift

Compare `paths.md` against what is actually in the folder.

Flag two directions:
- A file or folder exists on disk but has no row in `paths.md`. Something got
  created, by this skill, a companion skill, or by hand, without recording it.
- A row in `paths.md` points at something that no longer exists. It was
  renamed, moved, or removed without the manifest being updated.

Propose the missing rows or the correction for each. This is the check that
catches drift regardless of what caused it, a skipped step, a companion skill
that does not know the convention, or a hand edit.

---

## Findings format

```
## Maintenance findings: [date]

### Stale (2)
- 1-about-me/my-goals.md: last updated [date], names [priority] as top; the
  last three sessions worked on [other thing].
  Proposed: refresh the priorities section, keep the goals.

### Contradiction (1)
- 1-about-me/my-work.md says "[quote]"
- 3-what-i-know/notes/[note].md says "[quote]"
  These cannot both be current. Which is right?

### Duplication (0)
None found.

...

Nothing has been changed. Tell me which to act on.
```

---

## Archiving rule

When a merge or supersession is approved:

1. The losing copy moves to `old-versions/` with its original filename plus the
   date.
2. A one-line note at the top says what superseded it and when.
3. The canonical file gets no note about the merge. It is the current truth,
   not a changelog.
4. Nothing is deleted. Deletion is the user's call, made outside this skill.

---

## When to offer the pass

- After a bootstrapped system has been in use long enough to have accumulated
  entries.
- After a large batch of new material lands at once.
- Immediately, mid-conversation, when a contradiction surfaces on its own. That
  one is not a scheduled pass, it is a bug report: name it, propose the fix,
  move on.

Do not nag. Offer once, then drop it.
