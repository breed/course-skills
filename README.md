# course-skills

Claude Code skills for instructors who keep a course in a repository.

| Skill | What it does |
|---|---|
| [`course-postmortem`](skills/course-postmortem/) | Runs a blameless postmortem on a course you have just taught and writes `POSTMORTEM.md`: what went well, what went wrong, why, and owned action items for the next offering. |

## Install

```bash
git clone https://github.com/breed/course-skills.git
cd course-skills
./install.sh
```

This symlinks each skill into `~/.claude/skills/`, so it is available in every project
and edits made here take effect at once. Use `--copy` to copy instead, `--force` to
replace an existing entry, and `--uninstall` to remove the links.

## course-postmortem

A course postmortem is the written record of one offering: what happened, why, and what
will be different next time. It borrows the SRE incident postmortem format (blameless,
measured, ending in action items that each have one owner and a check). The reader is
the instructor eight months later, preparing the next offering with the details
forgotten.

### Use

Start Claude Code in the course's directory for the term and ask for a postmortem:

```
/course-postmortem
```

"Do a retro on this course" or "what should I change next time I teach this" also start it.

### What it does

1. **Interview.** Before it opens the gradebook, it asks you two questions:

   > 1. **What went well** this term? What would you make sure is still there next time?
   > 2. **What were the problems?** What would you change, or not do again?

   Your answer decides what the postmortem is about. Course records are lopsided:
   assignments and autograders leave thousands of data points, and a reading list that
   drove students out in two weeks leaves almost none.

2. **Investigate.** It measures each thing you named against the records it can find:
   repo history, syllabus and schedule, LMS enrollment, submissions and quizzes,
   announcements, discussion boards, exam papers and grading records, evaluations. It
   then runs a **concept check**, going through every exam, quiz, assignment and lab one
   item at a time to separate concepts students did not grasp from concepts the course
   covered too thinly, and both from questions that were simply weak. Last, it sweeps
   for what nobody mentioned: promises in the syllabus against what was enforced,
   feedback delays, late changes, near misses.

3. **Write.** `POSTMORTEM.md`, with space given to what mattered to you and not to
   where the data happens to be:

   - Summary
   - Background and glossary
   - Impact, one section per theme, plus "Concepts students missed"
   - Root causes
   - Trigger, detection and resolution
   - Lessons learned: what went well, what went poorly, where we got lucky
   - Action items, each with a type (`prevent`, `detect`, `mitigate`, `repair`,
     `investigate`, `keep`), a priority tied to the course calendar, one owner, and a
     "done when" that can be checked by looking
   - Timeline
   - Supporting information: how things were measured, the concept map, sources, what
     was not examined, and what is still to add
   - A closing line that links back to this skill

4. **Hand off.** It tells you what the records added, where they disagree with your
   account, and the questions only you can answer.

### Ground rules it follows

- **Read-only.** It does not write to the LMS, change grades, message students or edit
  course content. It proposes changes and you make them.
- **Student privacy.** The document holds aggregates only and names no student. Rosters
  and gradebook downloads go to temporary storage and are deleted when it is done.
- **Exam questions and answer keys stay out.** Items are named by assessment, question
  number and concept.
- **Blameless in both directions.** Root causes are statements about how the course was
  built and run, never about the instructor or the students.
- **It checks who can read the location** before writing, so the postmortem does not
  land in a repo students can see.

### What it needs

A directory or repo for the course with whatever you have: syllabus, schedule,
assignments, exams. LMS access is optional, and it uses the access path the repo already
documents (for canvas, a CLI or API token you have set up). Sources it cannot reach are
listed in the document under "Not examined".

The skill's files:

- [`SKILL.md`](skills/course-postmortem/SKILL.md): the order of work and what makes the document good
- [`references/evidence.md`](skills/course-postmortem/references/evidence.md): where course records live, turning a claim into a measurement, the concept check, the sweep
- [`references/template.md`](skills/course-postmortem/references/template.md): the `POSTMORTEM.md` skeleton and notes on each section

## License

[MIT](LICENSE)
