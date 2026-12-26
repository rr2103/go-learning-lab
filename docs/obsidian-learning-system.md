# Obsidian Learning and Progress Tracking Plan

## Purpose

This document defines the personal learning-tracking system for the Go Learning Lab. It complements the [structured Go roadmap](learning-roadmap.md); it does not replace or duplicate the curriculum.

The GitHub repository remains the source of truth for:
- The learning sequence, stage objectives, and exit criteria.
- Exercise instructions, examples, tests, and project requirements.
- The container-based Go development environment.

A separate local Obsidian vault is the source of truth for the learner's personal progress:
- What was attempted and completed.
- The learner's own explanations and confidence.
- Mistakes, misconceptions, questions, and weak concepts.
- Daily reviews and longer-term retention results.

A repository-specific Claude Code skill, `go-learning-coach`, guides learning and review workflows. A second repository-specific skill, `obsidian-vault-maintainer`, handles vault setup, structure, templates, navigation, dashboard consistency, and safe file operations. Both read the vault path from the local-only `GO_LEARNING_VAULT` environment variable. Setup is documented in [Set Up the Go Learning Obsidian Vault](obsidian-vault-setup.md). The absolute path and personal notes must never be committed to this public repository.

## Agreed design decisions

| Area | Decision |
|---|---|
| Vault | A separate Obsidian vault named `Go Learning` |
| Format | Portable Markdown and YAML frontmatter |
| Review scope | One combined daily review session for all exercises completed on the previous local calendar day |
| Failed review | Repeat weak concepts the next day using different questions or coding variations |
| Progression gate | A mandatory next-day review must pass before new material can begin |
| Longer-term retention | Day 7 and Day 30 checks |
| Tracking detail | Detailed explanations, implementation notes, mistakes, confidence, review evidence, and history |
| Plugins | Obsidian core features only; no community plugins required |
| Skills | Repository-specific `go-learning-coach` for learning and `obsidian-vault-maintainer` for vault operations |

## Vault structure

```text
Go Learning/
├── Home.md
├── 00 - Planning/
│   ├── Learning Roadmap.md
│   ├── Learning Rules.md
│   └── Learning Setup.md
├── 01 - Go Fundamentals/
│   ├── Stage 00 - Getting Started/
│   ├── Stage 01 - Values and Types/
│   ├── Stage 02 - Control Flow/
│   └── ... one folder per roadmap stage
├── 02 - Data Structures and Algorithms/
│   └── ... one folder per roadmap stage
├── 03 - Backend and System Design/
│   └── ... one folder per roadmap stage
├── 04 - Reviews/
│   ├── Daily Review Log.md
│   ├── Retention Review Log.md
│   ├── Mistake Journal.md
│   └── Weak Concepts.md
├── 05 - Projects/
│   ├── Project Notes.md
│   └── Design Decisions.md
├── 06 - Daily Logs/
└── Templates/
    ├── Exercise Template.md
    ├── Daily Review Template.md
    ├── Retention Review Template.md
    ├── Daily Log Template.md
    └── Project Template.md
```

Exercise notes are grouped under the matching roadmap stage. Use stable exercise IDs and links to the corresponding repository exercise. Do not copy entire exercise instructions into the vault.

## Learning workflow

### 1. Start a session

The learning coach reads the configured vault and the repository roadmap, then checks:
1. Mandatory next-day reviews that are due or overdue.
2. Retention checks that are due.
3. The current stage and next eligible exercise.
4. Any unresolved weak concepts or repeated mistakes.

Mandatory reviews take priority. If one is due, do not start new material until it passes.

### 2. Complete an exercise

After the learner has attempted the exercise, the coach checks the implementation and the exercise's acceptance criteria. It then records:
- Exercise ID, stage, repository path, and completion date.
- Concepts introduced.
- The learner's own explanation, preserving their wording.
- Implementation summary and important design decisions.
- Mistakes, misconceptions, and their corrections.
- Questions that remain unresolved.
- Confidence rating (1–5), separately from demonstrated understanding.
- Recall questions for future review.

A discussion alone is not proof of exercise completion. Do not mark an exercise complete unless its implementation and applicable acceptance criteria have been checked.

### 3. Combined next-day review

All exercises completed on the same local calendar day are grouped into one review session due on the next local calendar day.

For example:
- Monday: complete exercises 01, 02, and 03.
- Tuesday: one combined review session covering concepts from 01, 02, and 03.
- If more exercises are completed Tuesday, they form Wednesday's review group.

If the learner misses a review day, the review remains overdue. Do not silently expire it, reset its due date, or skip it.

The review begins with closed-book active recall. The learner should not inspect the original notes before attempting the questions. The coach may provide hints only after recording the independent attempt.

### 4. Review assessment and failure handling

Assess each important concept using three dimensions:

| Dimension | 0 | 1 | 2 |
|---|---|---|---|
| Recall | Cannot explain it | Partially correct or needs hints | Correct independent explanation |
| Application | Cannot apply it | Partially correct or needs guidance | Correct independent solution to a variation |
| Debugging | Cannot identify the issue | Identifies part of the issue | Independently identifies and fixes the flaw |

A concept passes only when all three dimensions score 2. Do not inflate scores or mark a hinted answer as independent recall.

If any required concept fails:
1. Record the exact gap and the learner's original reasoning.
2. Explain the correction without replacing the learner's own explanation.
3. Give a different question or coding variation.
4. Schedule the failed concept for the next local calendar day.
5. Keep the mandatory progression gate closed until the required review passes.

If the same concept fails repeatedly, return to the original lesson and teach it again using a different explanation and example before retesting.

A combined session may pass for some concepts and fail for others. Preserve passed results and carry only failed concepts into the next-day follow-up.

### 5. Day 7 and Day 30 retention checks

Schedule retention checks relative to the exercise completion date:
- Day 7: seven calendar days after completion.
- Day 30: thirty calendar days after completion.

Retention checks use fresh prompts and application tasks rather than repeating the exact next-day questions. They are additional long-term checks and do not block unrelated new learning. A failed retention check creates a follow-up for that concept, normally the next day, and is recorded as a retention gap.

Do not label a concept mastered based only on a successful next-day review. A concept can be marked mastered after it passes the Day 7 and Day 30 retention checks and the learner demonstrates independent application. Keep the evidence and dates.

### 6. End a session

Update the exercise notes, review logs, weak-concept register, and daily log as appropriate. Avoid creating duplicate records. Summarise:
- What was completed.
- What was reviewed and the outcome.
- What remains due.
- What the learner should do next.

## Progress states

Keep these states distinct:

- **Not started:** no meaningful attempt yet.
- **In progress:** exercise work has begun.
- **Completed:** implementation and acceptance criteria checked.
- **Next-day review pending:** exercise completed; mandatory review due.
- **Review passed:** required independent recall, application, and debugging demonstrated.
- **Retention pending:** Day 7 and/or Day 30 check not yet completed.
- **Mastered:** both retention checks passed and independent application demonstrated.

Do not use a single progress percentage as a substitute for these states. The dashboard should show completion and retention separately.

## Exercise note data

Use YAML properties consistently. Example:

```yaml
---
exercise_id: GO-001
stage: fundamentals
status: completed
date_completed: YYYY-MM-DD
confidence: 3
next_day_review_status: pending
next_day_review_due: YYYY-MM-DD
day_7_status: pending
day_7_due: YYYY-MM-DD
day_30_status: pending
day_30_due: YYYY-MM-DD
tags:
  - go
  - fundamentals
---
```

Use ISO dates. Dates are local calendar dates, not UTC timestamps. Do not put secrets, credentials, personal access tokens, or sensitive account information in the vault.

## Required templates

### Exercise template
- Exercise identity and repository link.
- Objective and prerequisites.
- Concepts covered.
- Learner's explanation in their own words.
- Implementation summary and decisions.
- Tests and acceptance criteria checked.
- Mistakes and corrections.
- Open questions.
- Confidence rating.
- Recall questions.
- Review and retention history.

### Daily review template
- Review date and exercise IDs covered.
- Closed-book recall questions and the learner's unedited answers.
- Application variation and result.
- Debugging task and result.
- Per-concept scores and pass/fail status.
- Hints used, if any.
- Weak concepts carried forward and next due date.
- Gate outcome: open or closed.

### Retention review template
- Review date, target interval (Day 7 or Day 30), and source exercise IDs.
- Fresh recall, application, and debugging prompts.
- Independent results and evidence.
- Gaps and follow-up date.
- Retention outcome.

### Daily log template
- Learning and review completed.
- Exercise IDs touched.
- Time spent (optional).
- What became clearer.
- What was difficult.
- Next action.

### Project template
- Goal, requirements, constraints, and status.
- Architecture and design decisions.
- Implementation milestones.
- Tests, measurements, and evidence.
- Risks, unresolved questions, and next steps.

## Dashboard requirements

`Home.md` is the vault landing page and should show:
- Current roadmap part and stage.
- Next eligible exercise.
- Exercises completed and overall roadmap progress.
- Mandatory reviews due or overdue.
- Day 7 and Day 30 retention checks due.
- Concepts awaiting follow-up and recurring mistakes.
- Concepts that have achieved mastery.
- Links to current project notes and recent daily logs.

Use core Obsidian Markdown features: links, headings, task lists, tags, and Properties. A dashboard may initially be maintained by the skill using Markdown. Do not require Dataview, Templater, Calendar, or other community plugins.

## Learning coach skill responsibilities

The repository-specific `go-learning-coach` skill must:
- Read this plan and the current repository roadmap before guiding the learner.
- Resolve the local vault path from a local-only configuration or ask the learner to configure it. Never guess a path.
- Verify that the target path is the intended Go Learning vault before writing.
- Check due mandatory reviews before new learning.
- Aggregate exercises completed on the same local date into one review session.
- Preserve the learner's own explanations and actual answers.
- Assess independently demonstrated understanding rather than self-confidence.
- Maintain review schedules, failed-concept follow-ups, retention checks, and dashboard records.
- Avoid duplicate notes and reconcile existing records before writing.
- Never silently alter the curriculum or mark mastery without evidence.
- Use only portable Markdown and Obsidian core functionality.
- Keep vault-specific absolute paths and personal progress out of Git.

Suggested conversational intents:
- Start learning.
- Complete exercise.
- Start today's review.
- Finish review.
- Show my progress.
- Review a concept.
- Explain or record a mistake.
- Update project progress.

## Local configuration and privacy

The vault is separate from the repository. Configure `GO_LEARNING_VAULT` locally as described in [Set Up the Go Learning Obsidian Vault](obsidian-vault-setup.md). Do not commit a machine-specific absolute path, local configuration file containing that path, private notes, or generated progress records to GitHub.

The `obsidian-vault-maintainer` skill owns vault initialisation, templates, structure, navigation, and integrity checks. The `go-learning-coach` skill owns learning state and review assessment. Both must clearly state when they cannot access the configured vault and must not claim a note was updated unless the write succeeded and the result was verified.

## Implementation sequence

1. Create the separate Obsidian vault and its folder structure.
2. Add the planning documents and roadmap links.
3. Add and test the exercise, daily review, retention, daily log, and project templates.
4. Create the dashboard and verify its links and status sections.
5. Implement the repository-specific `go-learning-coach` and `obsidian-vault-maintainer` Claude Code skills.
6. Configure the local `GO_LEARNING_VAULT` path without committing it.
7. Simulate exercise completion, combined next-day review, failed review and retry, Day 7 retention, and Day 30 retention.
8. Verify that a missed review remains overdue and that no community plugin is needed.

## Acceptance criteria

The tracking system is ready when:
- The vault is independent of the Git repository and uses portable Markdown.
- The curriculum remains authoritative in the repository.
- Multiple exercises completed on one date produce one combined next-day review.
- New learning is blocked while a mandatory review is due or failed.
- A failed concept is retested with a different prompt the following day.
- Day 7 and Day 30 checks are scheduled and recorded independently of the progression gate.
- Mastery requires recorded retention evidence, not confidence alone.
- The dashboard distinguishes completed, review-passed, retention-pending, and mastered states.
- The skill does not write outside the configured vault and never claims an unverified write.
- The entire workflow works with Obsidian core features only.
