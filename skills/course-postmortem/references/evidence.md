# Evidence: where to look and what to measure

Contents:

1. Where course records live
2. Turning a claim into a measurement
3. The concept check
4. The sweep
5. Working with LMS data

## 1. Where course records live

Check which of these exist for this course. Not every course has all of them, and the
instructor may hold some that are not on disk.

| Source | What it can show |
|---|---|
| Course repo history (`git log`) | when each piece of content was created and changed relative to when students needed it, what changed after it was published, what was cancelled |
| Syllabus and schedule | what was promised: policies, weights, topics, dates, required texts |
| Repo notes (`AGENTS.md`, `CLAUDE.md`, `README`, TODO files) | how the course runs, and workarounds found mid-semester |
| LMS enrollments | enrollment at the first class, adds, drops by date |
| LMS assignments and submissions | submission counts, late rate, score distribution, days from due date to grade posted, missing grades |
| LMS quizzes | attempts, score spread, per-question results, which wrong answer was chosen, first attempt against kept score |
| Exam papers, answer keys and coverage maps | which concept each question tests, in each variant of the exam |
| Exam grading records (Gradescope, score sheets, graded scans) | per-question scores, blanks against wrong answers, regrades |
| Lab and assignment specs, rubrics and autograder tests | which concept each rubric row or test checks, and the result for each |
| LMS announcements | course corrections with dates ("the deadline has moved", "the reading has changed") |
| Discussion boards and Q&A (LMS, Piazza, Ed, Discord) | problems students reported and when, which questions repeat |
| Autograder logs and comments | when grading first worked for each assignment, outages, feedback delay |
| Attendance and participation (iClicker, sign-in sheets) | engagement by week |
| Lecture transcripts or recordings | pacing against the schedule, topics rushed or dropped |
| Student evaluations and mid-term surveys | the students' account, the only source in their own words |
| Material the instructor supplies | drop dates, registrar reports, things said in office hours |
| Previous `POSTMORTEM.md` | what was promised last time |
| The previous offering's records | a baseline. "Too many students failed" needs last term's number beside it |

Read the instructor's email only if asked to.

## 2. Turning a claim into a measurement

The instructor speaks in impressions. The postmortem needs each one as a number over
time, so it can be checked and so next term has something to compare against.

| The instructor says | Measure |
|---|---|
| "Too much reading", "the workload was heavy" | pages or hours required per week, with the date of any change marked. Convert web chapters and papers to a common unit and say how. |
| "Students dropped" | enrollment at the first class, adds, and drops by week, set against deadlines, the first exam and the add/drop date |
| "The labs were rushed", "the assignments weren't ready" | days from a spec being published to its deadline, number of edits after publication, days from the autograder first working to the deadline |
| "Students stopped coming", "they checked out" | attendance by week, submission rate by week, discussion posts by week |
| "The exam was too hard", "too long" | score distribution, per-question scores, questions dropped or regraded, how many students finished |
| "Grading was slow" | days from due date to grade posted, per item |
| "They used AI for everything", "cheating" | gap between take-home scores and proctored scores on the same material |
| "We ran out of time", "never got to topic X" | planned schedule against the dates topics were actually taught |
| "They never got X", "X went too fast" | the concept check (section 3) for X first: every item that touches X in every kind of assessment, in date order, beside when and how long X was taught |
| "X worked really well" | the same measurement you would use if X were a problem: participation, scores on the related exam questions, before and after if it started mid-term. Also what it cost to run. |
| "The TA was great", "the autograder saved me" | turnaround, volume handled, incidents |

When no record can show a claim, keep it as the instructor's account and add a `detect`
action item so next term can measure it.

Look for change points. A trend that bends just after an announcement, a deadline or a
policy change is worth a sentence. A trend that bends for no visible reason is worth a
question to the instructor.

## 3. The concept check

A score per assignment says how students did. This pass asks what they did not learn. It
looks inside every exam, quiz, assignment and lab and ends in a short list of concepts
under two headings: taught and practiced but not grasped, and missed because the course
covered them too thinly. The two need different fixes, so most of the work is telling
them apart.

### Step 1: list the concepts

Use the course's own list: learning outcomes, the topics in the schedule, chapter and
lecture titles, an exam coverage map if the repo has one. Work at the size the
instructor would schedule. "Pass by reference" is a concept. "Functions" is too wide to
act on, and "midterm Q13" is an item.

### Step 2: tag every item with its concept

An item is the smallest thing with its own score: an exam question or part, a quiz
question, a rubric row, an autograder test.

- **Read the item to tag it.** A title is not enough. A lab called "Vectors" may spend
  its points on loops.
- **Join exam variants by concept, never by question number.** When sections sit
  different versions of an exam, question 12 is a different concept in each.
- **An item that needs two concepts gets both tags** and counts as weak evidence for
  either.
- **Leave out items that test no concept**: free points, attendance, formatting,
  submitted on time.
- **Note the concepts with no item at all.** They matter in step 5.

### Step 3: get the result for each item

| Kind | Where item results are | How to read them |
|---|---|---|
| Exams | per-question scores in the grading tool (a Gradescope export, LMS rubric assessments, a score sheet, marks on graded scans) | Proctored, so the strongest evidence. Separate blank from wrong. Blanks bunched at the end of the paper mean time ran out, which is not a concept finding. |
| Quizzes | LMS quiz statistics: correct rate per question and the count for each wrong answer | When retakes are allowed the kept score shows persistence, so use the first attempt. One wrong answer drawing most of the misses names the misconception, or a wrong key. |
| Assignments | rubric rows, autograder tests, grader comments | Done at home and often with help. A high score is weak evidence of learning and a low one is strong evidence. Count the correction graders wrote most often. |
| Labs | check-off or rubric rows, autograder attempts, time to first pass, how many did not finish | Often the first place a concept is used. Attempts and time say more than the final score, which help in the room pulls up. |

Some evidence has no score attached.

- **The same question asked again and again** on the discussion board or in office hours.
- **A topic taken off an exam, or a lab whose grading was relaxed.** The concept went
  badly enough to change the plan, and the change removed the scores that would have
  shown it. Date it and count it as evidence.
- **Regrade requests bunched on one question.** These usually point at the question.

### Step 4: decide which items are weak

Rank the items in each assessment by the share of points earned. Start from the bottom
quarter, and from any item that fewer than half the students got right. Then look at
who missed it. Split the class into thirds by total score on that assessment (halves
when the class is under about 30).

- If the top group missed it too, the class did not have it. The cause is in the
  teaching or in the question.
- If only the bottom group missed it, the item separated students the way an exam item
  is meant to. On its own it is not a concept finding.

Say which rule you used under "How measured", so the next postmortem can use the same
one.

### Step 5: set each weak concept beside its coverage

For each concept with a weak item, lay out in date order:

- when it was taught and for how long (schedule, slides, lecture transcripts)
- the reading and quiz that came with it
- the lab or assignment that practiced it, and when that was graded and returned
- when it was examined, and in what form
- every item result, weak or not

Two gaps do most of the damage. One is time: a concept first taught a few days before
the exam, or practice returned after the exam it was meant to prepare for. The other is
form: students who only ever wrote a loop with a compiler in front of them, asked to
trace one by hand on paper.

Note the first assessment where the weakness showed. A week 5 quiz that showed it,
followed by a week 8 midterm with nothing changed in between, is a detection finding as
well as a concept finding.

### Step 6: give each weak concept one reading

| Reading | What it looks like | Action item |
|---|---|---|
| Not grasped | weak on two or more independent items, or still weak on a later assessment after it was taught, practiced and returned with feedback | `prevent`: teach it differently. More of the same did not work. |
| Needs more coverage | weak, and step 5 shows why: minutes of class time, no practice before the exam, taught late, examined in a form never practiced | `prevent`: add the missing step, and say what gives way to make room for it |
| The question, not the concept | one weak item while other items on the same concept are sound, one exam variant weak and the others not, a mid-exam correction, regrades, a key that marks the popular answer wrong | `repair` the item |
| Not measured | in the outcomes or the schedule, and no item tests it, or every item is one that everybody gets right, or it was cut from the exam | `detect`: add an item that can tell |
| Cannot tell | one weak item and no second item on the concept | list it as one item and promise nothing |

- **Recovered concepts are good news.** Weak early and sound later means something in
  between worked. Say what it was. It belongs under "What went well" and may deserve a
  `keep`.
- **Sound at home and weak in the exam room** on the same concept means the practice did
  not teach it or was not the student's own work. Report the gap. Scores alone cannot say
  which.
- **A weak concept the course assumes and never teaches** is a prerequisite gap. Make it
  an `investigate` item: teach it, check for it in the first week, or raise it with the
  course before this one.
- **Compare with last term** when the previous postmortem has a concept map. A concept
  weak in both terms was known and not fixed, and belongs in the root causes that way.
- **Small classes.** "9 of 23 got it" on one question is one question. Give counts with
  denominators and let the second item decide.

### When item results are missing

Per-question scores often exist somewhere less convenient than the gradebook: in the
grading tool's own files, in rubric assessments, or as marks on scanned papers. Look
there before deciding they do not exist. If an exam was recorded as a single total and
nothing finer survives, run the check on what there is, list the gap under "Not
examined", and add a `detect` action item so next term's grading keeps a score for each
question.

## 4. The sweep

After measuring what the instructor named and running the concept check, go through this
list for what nobody mentioned. Each line is a pattern that causes trouble in courses and
that an instructor in the middle of a term rarely sees.

- **Promises against practice.** Take each policy in the syllabus (late policy, weights,
  caps, floors, attendance credit, required texts) and check what the LMS settings and
  the gradebook actually did. A policy with no mechanism enforcing it has usually
  drifted.
- **Gradebook readiness**, if final grades are not yet submitted. Missing scores, ungraded
  submissions, weights that do not match the syllabus, derived columns not computed,
  placeholders. These are P0.
- **Late changes.** Anything edited after it was published, deadlines moved, items
  cancelled, and how much notice students got.
- **Just-in-time production.** Content created within days of when students needed it.
- **Feedback delay.** Days from due date to grade posted. A quiz returned after the exam
  it was meant to prepare for taught nobody anything.
- **Gaps and pile-ups.** Weeks with nothing due, weeks with three things due.
- **Silent failures.** Something broken for days before anyone noticed. Record who
  noticed. If it is always a student, the course has no detection of its own.
- **Measures that cannot discriminate.** A quiz where everyone scores 100 shows the quiz
  was opened, not that the material was understood. The concepts it was meant to test
  count as not measured in the concept check.
- **Engagement over the term.** Attendance, submission rate and lateness, first weeks
  against last weeks.
- **Timing of drops** against what was due.
- **Leftovers.** Test or staff accounts counted as students, stale docs, untracked files,
  credentials sitting in the repo.
- **Near misses.** Things that came out fine for reasons nobody arranged. These go under
  "Where we got lucky".

## 5. Working with LMS data

- **Read-only.** Use only read operations (GET requests, list and download commands).
  Tools that manage a course often have write commands next to the read ones; leave those
  alone, including their dry-run modes.
- **Find the existing access path first.** If the repo's notes name a CLI or API setup for
  the LMS (for example `canvas-sak` with its config file), use that. Do not ask the
  instructor for credentials you can already use, and do not print tokens.
- **Dropped students are not in the default roster.** In canvas, ask for enrollments in
  the `deleted`, `inactive` and `completed` states as well as `active`. The LMS drop date
  can trail the registrar's by a day; if the instructor supplies dates, use theirs.
- **Check who is in the student role.** A test student, a course designer or a TA enrolled
  as a student skews every count and median. Exclude them and say so in the privacy line.
- **Aggregate, then delete.** Pull records into temporary storage, compute the aggregates,
  and delete the downloads. Nothing that names a student goes into the repo or the
  document.
- **Record the as-of date.** Gradebooks change. Say when the data was read.
- **The gradebook holds the kept score.** For a quiz with retakes, that is the best
  attempt. First attempts and per-question answer counts come from the quiz statistics
  and the submission history, which are separate requests.
- **Reproduce the LMS total before reporting an alternative.** To say what a rule in the
  syllabus would have done to grades had it been applied, first recompute the LMS's own
  course totals from the raw scores. Only when those match for every student can the
  alternative numbers be trusted. Check that a rule meant to lower scores never raises
  one in your version.
- **Use the campus time zone, with daylight saving.** LMS timestamps are UTC. A fixed
  offset puts fall events an hour off and moves late-night ones to the wrong day.
