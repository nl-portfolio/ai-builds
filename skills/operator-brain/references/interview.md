# Bootstrap Interview

Five stages, 13 questions total. Ask a stage at a time, not all at once.
Write nothing until every stage is answered.

**Governing rule:** ask a follow-up only when a different answer would change
what gets written, then state what you are assuming before you write. Each
stage below names the failure mode that triggers a follow-up. Follow up only
on those. Do not interrogate.

**Before stage 1**, three things:

- **State the exposure model, in one sentence.** "Everything in `1-about-me/`
  and `3-what-i-know/index.md` gets read at the start of every conversation from
  now on, so it will also appear in any screenshot or shared chat." Most people
  have never been told this and file differently once they know it.
- Where should the system live? (folder path)
- Does a task board or task list already exist that this sits alongside?

---

## Stage 1: Identity

Writes `1-about-me/who-i-am.md`.

1. Who are you and what do you do? Include anything an assistant would need to
   stop guessing: role, background, what you are known for.
2. How do you actually work? Time you have, how you like to be talked to, what
   makes a session useful versus a waste.
3. What are your hard constraints? Things that are not negotiable, not
   preferences.

**Follow up when:** the answer is a job title with no substance, or when
"constraints" and "preferences" are blurred together. Those are different
fields and the assistant treats them differently.

---

## Stage 2: Work

Writes `1-about-me/my-work.md`.

4. What are you building or running? What it is, who it is for, how it makes
   money or what success looks like.
5. What already exists that the assistant should know about? Files, tools,
   connected accounts, documents, prior work worth reusing.

**Follow up when:** stage 4 comes back as a category ("a coaching business")
with no specifics about the offer or the audience. A file written from a
category is worthless.

---

## Stage 3: Goals and priorities

Writes `1-about-me/my-goals.md`.

6. What are your goals for this period? Name the period.
7. Of those, what is actually top priority right now, and what are you
   deliberately not doing?

**Follow up when:** a goal is an outcome with no action attached, or when
everything is listed as top priority. Push once: "if only one of these moved
this month, which one." Lock after the reply.

---

## Stage 4: Standards

Writes `1-about-me/how-i-want-things-written.md`.

8. How should output sound? Give a real example of something you liked and
   something you did not.
9. What should the assistant never do? Words, formats, behaviors.
10. What does finished work look like to you? How do you know something is done
    versus almost done.

**Follow up when:** the voice answer is a pair of adjectives. Adjectives do not
constrain output. Ask for the example, or for a specific construction they hate.

---

## Stage 5: Filing

Writes the routing behavior into `START-HERE.md`, and seeds
`4-history/decisions.md` and `2-current-work/deliverables.md`.

11. What counts as a decision worth logging? Give an example of one you would
    want recorded and one you would not.
12. What counts as a durable fact worth remembering, versus something that is
    just true today?
13. What have you committed to someone else, and when are they expecting it?

**Follow up when:** the user cannot distinguish a decision from a fact. Offer
the working definition and confirm: a decision is a choice with a reason you
would not want to re-litigate. A durable fact is something that will still be
true in six months and would change how the assistant behaves.

**On question 13**, the test is external commitment, not whether a date exists.
If nobody outside the folder knows the date, it is a task and it stays on the
task board. Say this out loud if the user starts listing self-imposed
deadlines.

---

## Closing the interview

Do not just say the files are written. Do this:

1. Show the file tree.
2. For each file in `1-about-me/`, state in one line what it now claims about
   them.
3. Ask them to correct anything wrong before the system starts being trusted.

A wrong claim caught here costs a sentence. Caught in three months it has
already shaped dozens of sessions.
