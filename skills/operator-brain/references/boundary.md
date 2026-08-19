# What This Skill Does Not Do

This skill was designed against an existing assistant skill that runs a daily
task loop. The two are complements. This file is the line between them, so the
build stays additive instead of becoming a second, worse version of something
that already works.

---

## Belongs to a task-board or assistant skill, not here

| Job | Why it stays out |
|---|---|
| Deciding what to work on next | Requires priority tiering and time-of-day judgment. A different problem from storing context |
| Check-ins and accountability | Behavioral coaching. This skill has no opinion on whether the user did their work |
| Re-planning after a slip | Same reason |
| Reviewing a deliverable before it ships | Quality review is task-specific and belongs with the task |
| Running a daily routine | A routine is a fixed procedure. This skill builds the place a routine reads from, it does not run one |
| Logging which task moved, or a decision about task order | Task-level history belongs with the task, not with identity. Only decisions that would still matter if every task on the board were forgotten belong in `4-history/decisions.md` |

If the user asks for any of these, say what this skill covers and hand off.
If no task-board skill is actually linked yet (the `## Task board` line in
`START-HERE.md` is empty), say that plainly instead of implying one exists.
Naming the gap honestly is part of holding this boundary, not a failure of
it.

**The pointer back.** `START-HERE.md` names the task board's location under a
`## Task board` heading specifically so a task-board skill can find it without
being told. That is the one wire between the two systems: everything else
stays decoupled on purpose.

---

## What is additive, and why

Everything below is architecture that a task loop does not provide, no matter
how good the loop is.

| Capability | What a task board gives you | What this adds |
|---|---|---|
| Identity and working style | Nothing. Goals, at best | A stable `1-about-me/who-i-am.md` that survives every re-plan |
| Business or role ground truth | Nothing | `1-about-me/my-work.md`, the thing all work is checked against |
| Compounding learning | Nothing. Each session relearns | Index-and-link memory. Small notes, cheap index, grows without bloating |
| Output standards | Nothing | A rules file that constrains voice and format everywhere |
| Decision reasoning | A thin log at best | Append-only entries with reasoning and context, never rewritten |
| Deadlines | Buried in task prose | A deliverables table with dates and status |
| Filing discipline | Ad hoc | A stakes-based routing table, so nothing gets written into the wrong layer |
| Decay control | None. Boards go stale silently | A six-check audit with proposals, never silent edits |
| Bootstrap for a new user | None. Assumes the board already exists | A real interview that produces the actual files |

---

## The structural difference

A task board answers **what do I do now**. It is volatile by design and it
should be.

An operator brain answers **who am I, what am I building, what did I already
decide, and how should this sound**. It is durable by design.

Tangling the two is the failure. When identity lives inside the task file,
updating today's plan can corrupt who-you-are. Keeping them separate is the
whole architectural point, and it is why this skill refuses to run the loop
even though it would be easy to add.
