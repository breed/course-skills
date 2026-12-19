---
name: course-postmortem
description: Run a blameless postmortem (retrospective) on a course an instructor has just taught and write it up as POSTMORTEM.md, covering what went well, what went wrong, why, and owned action items for the next offering. Starts by asking the instructor what the good things and the problems were, then measures that account against the course records (repo history, canvas/LMS gradebook, enrollment, announcements, discussions, evaluations) and checks exams, quizzes, assignments and labs for concepts students did not grasp or that need more coverage. Use whenever an instructor asks for a course postmortem, retrospective, retro, end-of-semester or end-of-term review, debrief, lessons learned, 'how did the course go', 'what should I change next time I teach this', 'what did students not learn', or to create or update POSTMORTEM.md in a course repo, even if they never say 'postmortem'. Not for software or production incident postmortems, single-lecture analysis, or postmortem assignments written by students.
---

# Course postmortem

A course postmortem is the written record of one offering of a course: what happened,
why, and what will be different next time. It borrows the SRE incident postmortem
(blameless, measured, ending in action items that each have one owner and a check)
because that format is built to turn a bad week into a change that sticks.

The reader is the instructor eight months from now, preparing the next offering with
the details forgotten, and sometimes a TA, co-instructor or course designer who was
never in the room. Write for them.

## Order of work

1. **Interview.** Ask the instructor what went well and what the problems were. Stop and wait.
2. **Investigate.** Measure each thing they named, check the exams, quizzes, assignments and labs for concepts students missed, then sweep the records for what nobody mentioned.
3. **Write** `POSTMORTEM.md`.
4. **Hand off.** Say what the records added, where they disagree, and what only the instructor can fill in.

### Why the interview comes first

Course records are lopsided. Assignments, autograders and gradebooks leave thousands of
data points. A reading list that drove a third of the class out in two weeks, a lecture
format that finally clicked, a TA who held the lab sections together: these leave almost
none. A postmortem drafted from the records alone comes out as a report about the
assignments, because that is where the data is, and the instructor's reaction is "this
misses what the semester was about."

The instructor already knows what the semester was about. Their account decides what the
postmortem is *about*. The records then measure it, test it, and add what could not be
seen from the front of the room.

Asking *before* looking matters too. An instructor shown a page of gradebook statistics
responds to the statistics. Asked cold, they say what stayed with them, and that is the
signal you want.

## 1. Interview

Before asking, do only enough to name the course and term in the question: the directory
name, a syllabus heading, or what the instructor already said. Do not open the gradebook
or the commit log yet.

Then ask, as ordinary prose in your reply, something close to this:

> Before I look at any of the records I'd like your read on the semester. Rough notes are fine.
>
> 1. **What went well** in CMPE 142 this term? What would you make sure is still there next time?
> 2. **What were the problems?** What would you change, or not do again?
>
> If you have anything that isn't in the files (drop dates, things students said to you,
> evaluation results), paste it in or tell me where it is.

Then end your turn and wait for the answer.

- **Ask in plain text, not as a multiple-choice prompt.** Options would be your guesses
  at their answer, and the point is to hear it in their words before you have guessed.
- **Keep it to these two questions.** The instructor is at the end of a term and a long
  questionnaire gets short answers. Most of the follow-ups you can think of now, the
  records will answer.
- **Do not re-ask what they already told you.** "The midterm was a disaster, do a
  postmortem" has given you a problem. Ask what went well, and whether the midterm was
  the main problem or one of several.
- **If a `POSTMORTEM.md` for this offering already exists**, read it first. If it already
  records the instructor's account, skip the opening questions and ask what they want
  added or changed. If it was drafted from records alone, ask the two questions.
- **If nobody is there to answer** (a scheduled or scripted run), the interview cannot
  happen. Put the two questions at the top of the draft, set the status to "instructor's
  account missing", and say plainly that the emphasis is a guess until they answer. If
  you are not sure whether someone is there, assume they are: ask, and stop.

### When the answer comes back

- **Restate it as a short ranked list of themes**, good and bad, a line each, in the order
  of weight the instructor gave them. Say you will investigate in that order, and keep
  going. This lets them correct you without costing them another round trip.
- **Keep their words.** The instructor's account is evidence in its own right. In the
  document it appears as "the instructor's read", next to what the records show.
- **One follow-up, only if you cannot investigate without it.** "The labs were rough" needs
  which labs, when, and what rough looked like. Hold every other question until you have
  looked. Collect them as you work. If an answer would change what the postmortem is
  about, ask before writing. The rest become **TODO** lines in the document and a list in
  the hand-off.
- **Note what they have that is not on disk** (drop dates, a registrar report, comments
  made in office hours). When their data and the LMS disagree, use theirs and say so.

## 2. Investigate

Read `references/evidence.md` now. It lists where course records usually live, how to
turn a claim into a measurement, how to run the concept check, and the sweep checklist.

### Pass A: measure what the instructor named

For each theme, good or bad, ask what record would show it, and go get the number.
"Too much reading" becomes pages required per week. "The labs were rushed" becomes days
between a spec being published and its deadline. "Students stopped coming" becomes
attendance by week.

- **If nobody has measured it, measure it.** The first measurement is often the finding:
  a reading list that had only ever been a list of titles turns out to be 120 pages in
  week 3.
- **Get the timing.** When it began, when anyone noticed, what was changed, what happened
  after the change. A postmortem is mostly a story about how long things took to notice.
- **Give the good things the same treatment.** Find the evidence that it worked, what
  made it work, and whether that was designed or lucky. Things that worked for reasons
  nobody wrote down are the first to be lost in the next redesign.
- **Let the evidence disagree.** If the records do not support something the instructor
  said, or cannot tell either way, report that. Do not bend the numbers toward the
  account, and do not drop the account because the numbers are thin.

### Pass B: check which concepts students missed

Run the concept check in `references/evidence.md` on every postmortem, whether or not
the instructor raised it. An instructor knows which exam went badly. Which concepts went
badly is hidden inside the totals, and nobody sees it until someone looks one question
at a time.

Go through every exam, quiz, assignment and lab item by item (a question, a rubric row,
an autograder test). Tag each item with the concept it tests, then set each concept's
results beside how the course covered it: when it was taught, for how long, what
practiced it, and when it was examined. The check ends in two short lists.

- **Concepts students did not grasp.** Taught and practiced, and still missed.
- **Concepts that need more coverage.** Missed, and the record shows thin teaching: a few
  minutes of class time, no lab before the exam, a first appearance in the final week.

The two get different fixes, so keep them apart. Keep both apart from a weak *question*.
One low item is a finding about that item until a second item on the same concept
agrees with it.

- **Start with any concept the instructor named**, then cover the rest.
- **Item-level results are the data.** A score per assignment cannot answer this. If the
  per-question scores exist only in a grading tool's files or on scanned papers, read
  them there. If they do not exist at all, say so under "Not examined" and add a `detect`
  action item so the next offering records them.
- **Where it goes.** One subsection of Impact, after the instructor's themes and above
  what the sweep found. A concept the instructor named as a theme is discussed under
  their theme, and the table still lists it.
- **If an exam is still to come**, the list is useful now. Lead the hand-off with it so
  the instructor can spend the remaining class or review session on it.

### Pass C: sweep for what nobody mentioned

Run the sweep in `references/evidence.md`: promises in the syllabus against what was
enforced, the state of the gradebook, late changes, feedback delays, silent failures,
near misses. This is where "where we got lucky" comes from, and it usually turns up
something that needs doing before grades are submitted.

What the sweep finds goes *below* the instructor's themes and the concept check, however
much data it has behind it. The exception is anything urgent, such as a gradebook that
does not match the syllabus with grades due this week. Put that in the summary and at
the top of the action items.

### Ground rules

- **Read-only.** Do not write to the LMS, change grades, message students, or edit course
  content. The postmortem proposes changes and the instructor makes them.
- **Student privacy.** The document contains aggregates only and names no student. It
  describes a common wrong answer in general terms and never quotes a student's work. Do
  not send student records to outside services. Delete any roster or gradebook downloads
  from temporary storage when you are done. Refer to staff by role (instructor, TA,
  course designer).
- **A blocked source is a finding, not an obstacle.** If a log or system refuses access,
  do not work around it. List it under "Not examined" with the reason.
- **Read the repo's own notes** (`AGENTS.md`, `CLAUDE.md`, `README`). They explain the
  course's mechanics, and each workaround recorded there mid-semester is a small incident
  report.
- **Look for the previous postmortem** (last term's directory, an older `POSTMORTEM.md` in
  git history). If there is one, check each of its action items against this term.

## 3. Write

Write `POSTMORTEM.md` in the root of the course's directory for this term, or where the
repo's notes say it goes. Revise an existing file in place. Follow the repo's writing
conventions.

Check who can read that location before writing. A course often has a public repo of
in-class examples next to a private one that holds the course administration, and the
one named after the course may be the public one. The postmortem goes where students
cannot read it. If every candidate is public or shared with students, ask where it
should go.

Use the skeleton and section notes in `references/template.md`. What makes the document
good is below.

- **Space follows importance, not the amount of data.** The instructor's first theme leads
  the summary and gets the first and longest section, even if it rests on one chart and
  the assignments could fill ten tables. A theme with plenty of data gets one table. The
  concept check gets one table too, of the weak concepts only. The full map of items to
  concepts goes in Supporting information.
- **Exam questions and answer keys stay out.** Refer to an item by assessment, question
  number and concept ("midterm Q13, pass by reference"). The postmortem is shared more
  widely than the exams are, and questions get reused.
- **The summary tells the story.** Someone who reads only the first two paragraphs should
  know what this semester was about and what will change.
- **Blameless in both directions.** "The instructor should have noticed" becomes "nothing
  would have shown it". "Students didn't do the reading" is an observation, never a root
  cause: ask what about the course made skipping it the sensible choice. Root causes are
  statements about how the course was built and run.
- **Separate what the records show from what people believe.** "The instructor's read is
  that the load drove the drops, and the timing fits: every drop came before the reading
  was cut. The dates alone cannot separate this from ordinary add/drop churn." Both
  halves stay in.
- **Small classes need careful numbers.** Give counts with denominators ("11 of 34"),
  medians over means, and no percentages without the count beside them. One student is
  four percent of a class of 23.
- **Chart a trend when the trend is the story** (load by week, attendance by week, drops
  by week). Save it as an SVG beside the document, embed it, and keep the table under it.
  Use the dataviz skill if it is available.
- **Honest status.** Say in the header what is not in yet (final exam scores, letter
  grades, evaluations). Mark anything only the instructor knows with **TODO**. List what
  you did not examine.
- **Action items that will happen.** Each starts with a verb, has exactly one owner, a
  type, a priority tied to the course calendar (P0 before final grades are submitted, P1
  before the next offering starts, P2 when convenient), and a "done when" that can be
  checked by looking. Every root cause gets at least one, and every item traces back to a
  finding. Put the few that would have changed this term's outcome first.
- **Protect what worked.** Each good thing worth keeping gets a `keep` action item that
  says what has to be true next term for it to happen again.
- **End with the link to this skill.** The last line of `POSTMORTEM.md` is the footer from
  the template: a horizontal rule, then "Written with the
  [course-postmortem](https://github.com/breed/course-skills/tree/main/skills/course-postmortem) skill."
  It shows how the document was made and where the next author can find the method.

## 4. Hand off

Keep the closing message short. The document has the detail. Tell the instructor:

- the headline in two or three sentences, with its key numbers
- anything urgent (P0), stated first if grades are not yet submitted
- the concepts students did not grasp and the ones that need more coverage, a line each,
  with a question: does this match what they saw in the room?
- what the records added that they did not mention
- where the records disagree with their account, or could not confirm it
- the questions only they can answer (the TODO list)
- what was not examined, and that nothing has been committed

If they say the emphasis is wrong, restructure the document. Do not append a section.
The order of the document is part of what it says.
