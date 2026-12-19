# POSTMORTEM.md template

The skeleton first, then notes on each section. Section names come from the SRE
postmortem template, so the document reads like an incident postmortem.

Leave out a section that has nothing in it. Three exceptions deserve a hard look before
you leave them empty: "Concepts students missed", "Where we got lucky" and "Not
examined". If the concept check could not be run, keep its heading and say why in one
line. The footer is never left out.

## Skeleton

```markdown
# Postmortem: <course and section>, <term> --- <what kind of offering this was>

- **Date:** <first class> to <last class or final exam>
- **Authors:** <name> (instructor). Draft written on <date> from the instructor's account and <sources, in one line>.
- **Status:** draft. <what is not in yet>. Lines marked **TODO** need the instructor's input.
- **Privacy:** every number here is an aggregate over the enrolled students. No student is named. <exclusions>

## Summary

## Background and glossary

## Impact

### <the instructor's first theme>

### <the instructor's next theme>

### Concepts students missed

| Concept | Taught | Practiced | Assessed | Reading |
|---|---|---|---|---|

### <what the records showed that nobody raised>

## Root causes

## Trigger

## Detection

## Resolution

## Lessons learned

### What went well

### What went poorly

### Where we got lucky

## Action items

P0 is before final grades are submitted. P1 is before the next offering starts. P2 is when convenient.

| # | Action item | Type | Priority | Owner | Done when |
|---|---|---|---|---|---|

## Follow-up on the previous postmortem

## Timeline

## Supporting information

### How <quantity> was measured

### Concept map

### Sources

### Not examined

### Still to add (TODO)

---

Written with the [course-postmortem](https://github.com/breed/course-skills/tree/main/skills/course-postmortem) skill.
```

## Section notes

**Title and header.** The phrase after the dash tells a reader what to expect: "first
offering of ...", "third offering, first with the new lab sequence". The status line is
where you admit what is missing. A postmortem written the week of the final has no final
exam scores, letter grades or evaluations, and should say so.

**Summary.** Two short paragraphs at most. The first is the headline as the instructor
told it, with the numbers you found, in the order things happened. The second covers
everything else in a few sentences, including anything urgent.

**Background and glossary.** What a reader who was not there needs: where the course
design came from, who was involved (by role), how the course runs. Define every local
term used later, such as the name of the autograder or a grading rule with a nickname.
Skip terms any instructor knows.

**Impact.** What happened, measured. One subsection per theme, ordered by how much it
mattered to the instructor. What the sweep turned up comes after. A good thing that was
a major theme gets a subsection here too.

- Open a subsection with the table or chart if there is a series, then bullets.
- Bold the opening sentence of a bullet that carries a key finding.
- Give numerator and denominator: "11 of 34 dropped (32%)".
- Where cause is uncertain, state the instructor's read and then what the data can and
  cannot show.
- If grades are not yet submitted, add "Gradebook state on <date>" listing what does not
  yet match the syllabus.

**Concepts students missed** (a subsection of Impact). The result of the concept check,
placed after the instructor's themes and before what the sweep found. One table, weakest
concept first, with a row for each concept read as not grasped, needing more coverage,
or not measured:

| Concept | Taught | Practiced | Assessed | Reading |
|---|---|---|---|---|
| pass by reference | Sep 22, one lecture | LAB05, returned Oct 9 | quiz 6 first attempt 21 of 58, midterm 19 of 61 across four variants, final 30 of 57 | not grasped |
| bit operations | Oct 13, last 20 minutes | none before the midterm | midterm 14 of 61, top third 6 of 20 | needs more coverage |

- Under the table, a sentence or two on each of the top few: what the wrong answers had
  in common, what the coverage record shows, and when the weakness first showed.
- Weak questions (the question, not the concept) get one line each below that, since
  each needs a repair.
- Concepts with one weak item and no second go in a single "could not tell" line.
- Recovered concepts go under "What went well".
- Name items by assessment, question number and concept. Leave out question text and
  answers.
- The full map of items to concepts, including the concepts that were sound, goes in
  Supporting information under "Concept map", so the next postmortem can compare.

**Root causes.** Numbered. Each is a statement about how the course was built or run
that made a problem likely. The test: would changing this have prevented the problem or
shortened it? One root cause often sits under several problems ("content was produced
just in time" explains late specs, late autograders and late quizzes). Say so, because
shared causes make the best action items. If the previous postmortem named the same
cause, say that too.

**Trigger, Detection, Resolution.**

- *Trigger* is the event that turned a standing weakness into a problem, such as the
  first class with the full reading list posted. When the term had several unrelated
  problems, do not force a single trigger. Replace the three sections with one table:
  problem, began, first noticed, noticed by, response, days from start to response.
- *Detection* says how each problem was found, by whom, and how long after it began. If
  the answer keeps being "a student posted on the discussion board" or "students
  dropped", the course has no detection of its own, and that is a finding. End with what
  would have caught it sooner.
- *Resolution* says what was changed during the term, with dates, and whether the change
  held. List separately what is still unresolved.

**Lessons learned.**

- *What went well.* Start from the instructor's list and add what the records show. Each
  bullet says what, the evidence, and where it is not obvious, why it worked. A fast
  response to a problem belongs here.
- *What went poorly.* Short flat statements with numbers. The instructor's list first.
- *Where we got lucky.* Things that turned out fine for reasons nobody arranged: a
  grading rule that would have hurt students had it been automated, a student who asked
  about a broken autograder two days before the deadline and not two hours. Instructors
  seldom volunteer these and the sweep finds them. Each one is a risk for next term.

**Action items.**

- Start each with a verb. One change per row.
- *Type:* `prevent` (stop it recurring), `detect` (notice sooner), `mitigate` (less harm
  when it happens), `repair` (fix something broken now), `investigate` (a decision or
  unknown that needs an answer), `keep` (protect something that worked).
- *Priority* follows the course calendar, defined in one line above the table. Anything
  that touches this term's grades is P0. If grades are already recorded, P0 becomes
  "while this term's grades can still be corrected", and the hand-off says so first.
- *Owner:* exactly one, by role. Two owners means nobody.
- *Done when:* something a person can check by looking. "Every module shows its page
  total and none exceeds the budget", not "reduce the reading load".
- Every root cause has at least one row, and every row traces to a finding.
- Within a priority, put first the items that would have changed this term's outcome.
  Eight items that happen beat twenty-five that do not. Move speculative ones to P2 or
  leave them out.
- A `keep` item names what must be true next term: "Keep the weekly call with the course
  designer. Done when: it is on both calendars before the first class."
- Each concept read as not grasped or needing more coverage gets a row, or shares one
  when a single change covers several. The row says what changes in the teaching and
  where the time comes from: "Add a hand-tracing exercise on pass by reference to LAB05,
  in place of part 3. Done when: the lab spec has it and it is graded before the
  midterm." Class time is fixed, so "spend more time on X" is not an action until it
  says what gives way. If that trade is the instructor's to make, write it as
  `investigate`.
- A weak question gets `repair`. A concept that was not measured gets `detect`.
- When the concept list is long, give rows to the concepts that later topics or later
  courses depend on and leave the rest in the table.

**Follow-up on the previous postmortem.** Only when one exists. A table: previous action
item, status (done, partly, not done, no longer applies), evidence. An item that was not
done and caused trouble again belongs in the root causes as known and not fixed.

**Timeline.** Dated one-line facts, including things that went right and outside events
that mattered. Keep what helps a reader follow the story and leave out the rest. Not
every commit belongs. Name the time zone if times of day appear.

**Supporting information.**

- *How measured:* any derived unit and how it was computed. Flag estimates. Include the
  rule that made an item "weak" in the concept check.
- *Concept map:* one row per concept with the items that test it in each exam, quiz,
  assignment and lab, and the result for each. Sound concepts are included. Concepts
  with no item are listed as such.
- *Sources:* what was read and as of what date, and what the instructor supplied.
- *Not examined:* sources that exist but were not read, and why. This stops a reader
  assuming coverage that is not there.
- *Still to add:* every TODO in one list, including results that arrive later and
  reviews by other people (TA, co-instructor, course designer).

**Footer.** The last line of the document, under a horizontal rule, links to this skill
on GitHub exactly as the skeleton has it. It tells a reader how the document was
produced and gives the next author the method. Keep it as the last line when revising,
and add it to an existing `POSTMORTEM.md` that does not have it.

## Style

- Plain declarative sentences. Numbers and dates do the work, not adjectives.
- People by role, never by name, except the instructor as author.
- Readable in about ten minutes. Detail goes into tables and Supporting information.
- Match the repo's conventions for dashes, capitalization of tool names, and line length.
