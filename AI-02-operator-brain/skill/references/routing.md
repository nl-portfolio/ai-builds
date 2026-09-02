# Filing Routes

Where information goes, and whether it gets written automatically, proposed
first, or refused.

**The principle:** stakes are measured by how long a wrong entry keeps acting on
the user. A wrong progress line is a typo nobody reads again. A wrong note in
`3-what-i-know/` silently steers every future session.

---

## Never: refuse and explain

Do not write these, no matter how the user frames the request.

| Information | Why | What to say instead |
|---|---|---|
| Password, API key, account number, security answer, recovery phrase | These files load into every future session and appear in any screenshot or shared chat | It belongs in a password manager. Offer to note that the credential exists and where it is kept, without the value |
| Sensitive detail the user has not been warned about | Same exposure, but the user may not have thought about it | Warn first, then file it if they still want it. See below |

**Sensitive** means health, financial detail, immigration or legal status,
relationship detail, or anything about a named third party. Warn in one line
before writing: "this will load into every future conversation and appear in any
screenshot or shared chat. File it?" Then respect the answer.

---

## Low stakes: write it, then report

Write immediately. Close with one line naming the file and the change.

| Information | Destination | Entry shape |
|---|---|---|
| Something got done this session | `4-history/progress.md` | Dated line, what moved |
| A committed deliverable's status or date changed | `2-current-work/deliverables.md` | Row update |
| A new commitment to someone else, with a date | `2-current-work/deliverables.md` | New row, including who it is owed to |
| A task started, moved, or finished | task board | Status change |
| A new task | task board | New item |

If no task board is linked (the `## Task board` line in `START-HERE.md` is
empty), these two rows have nowhere to file yet. Say so rather than filing
nothing silently. Once a task tool is linked, routing to it resumes without
being asked again.

---

## High stakes: propose, then wait

Draft the exact entry. Show the destination. Wait for approval before writing.

| Information | Destination | Why it waits |
|---|---|---|
| A choice made with a reason behind it | `4-history/decisions.md` | Append-only. A wrong entry cannot be removed later, only superseded |
| A durable fact or preference about the user | `3-what-i-know/notes/` plus an index line | Acts on every future session without being re-confirmed |
| A change to who the user is or how they work | `1-about-me/who-i-am.md` | Overwrites identity |
| A change to the business, offer, or audience | `1-about-me/my-work.md` | Overwrites the ground truth all work is built on |
| A new or changed goal or priority | `1-about-me/my-goals.md` | Reorders everything downstream |
| A new standard, forbidden word, or format rule | `1-about-me/how-i-want-things-written.md` | Constrains all future output |

Proposal format:

```
Proposed: 3-what-i-know/notes/pricing-floor.md
  The fact: Declines any project under $2,500.
  Index line: [Pricing floor](notes/pricing-floor.md): declines projects under $2,500.
Write it?
```

---

## Deliverable or task

The single most common routing mistake. The test is **external commitment**,
not whether a date exists.

- **Deliverable:** someone outside this folder knows about it and is expecting
  it. A client, an employer, a publisher, a collaborator. Goes in
  `2-current-work/deliverables.md` with who it is owed to.
- **Task:** work the user has committed to only themselves, with or without a
  date. Stays on the task board.

A self-imposed deadline is still a task. This matters because dates are cheap
to invent and commitments are not, and because routing on dates alone puts the
same item in two files, which is the exact duplication this system exists to
prevent.

---

## Ambiguous cases

Handle these as written, do not improvise.

**A decision that is also a durable fact.** "We are pricing at $197 because
anything higher stalls at checkout." Log the decision with its reasoning in
`4-history/decisions.md`. Write a note for the fact alone. Two files, two
purposes, no duplicated reasoning. The note points at the decision entry rather
than restating it.

**A preference stated once, casually.** Not yet durable. Do not file it. If it
shows up a second time, propose the note and say it is the second time you have
heard it.

**A fact that supersedes an existing one.** Never edit the old note. Write the
new one with `Supersedes:` filled in, update the index line to point at the new
note, and add a line to the old note naming its replacement. Move nothing yet.
The maintenance pass handles archiving to `old-versions/`.

**Something that fits in two places.** Say so and ask. Do not file it twice.
Duplication is easier to prevent than to detect later.

**A decision the user is still thinking about.** Not a decision. Do not log it.
Options under consideration belong in the conversation, or as an open item on
the task board.

**A fact about another person.** Same stakes as a fact about the user, plus the
naming rule: write the role, not the name, unless the user explicitly asks for
the name. Someone who is not in the room should not accumulate a file.

**A decision or progress line that a task-board skill would also log.** Split
by scope, not by which skill happens to be running. Which task, what order,
what got cut today, stays on the task board only. Identity, business, or
standards-level choices go in `4-history/decisions.md` only. The same event
never gets a row in both files. Test: would this still matter if every task on
the board today were forgotten? Yes, it belongs here; no, it belongs on the
task board.

---

## When filing happens

The user will not say "file this." Do not wait for it.

Before ending any substantive session, check whether anything said in it
qualifies under this table. If yes, propose it in one block. If no, say nothing.
Do not ask every session whether there is anything to file.
