# Planning Standard

**Version:** 1.0
**Date:** Generated with opencode-starter
**Status:** Active. Reference for planning documents and work breakdown structures.

**Changelog v1.0:** First release: work breakdown structure, priorities, estimates, status vocabulary, verification, approval gate.

---

## 1. When to plan

Use a work breakdown structure (WBS) when a project or a substantial change needs to be tracked across milestones and tasks. Keep it as a readable document; a machine-readable copy is optional and must say the same thing.

Generate the plan after the design document is understood, not before. Milestones come from the design's module breakdown; dates depend on a confirmed timeline. A plan built before those inputs exist is a guess and will need rework.

---

## 2. Structure

```markdown
# [Project Name] — Work Breakdown Structure

Last Updated: [date]

# PROJECT — [PROJECT NAME]

**Description:** [one or two sentences]
**Start:** [date]
**End:** [date]
**Priority:** [Low | Medium | High | Urgent]
**Status:** [Requirements | Design | Development | Testing | Deployment | Maintenance | On Hold | Completed]
**Documents:** [design doc version(s)]

## M1. [Milestone Name]

**Target:** [date] | **Status:** [Pending | In Progress | Completed | Overdue]
**Description:** [what this milestone covers]
**Deliverables:** [what gets handed off when it completes]

| Task | Description | Start | End | Priority | Est. Hours | Assignee | Status |
| --- | --- | --- | --- | --- | --- | --- | --- |
| [task name] | [what it covers] | [date or "Confirm directly"] | [date or "Confirm directly"] | [Low \| Medium \| High \| Urgent] | [hours or "Confirm directly"] | [Name or Role] | [To Do \| In Progress \| Review \| Done \| Blocked] |
```

Repeat per milestone, then per project. Update the `Last Updated` line on every edit.

---

## 3. Priorities and estimates

- Use one priority scale everywhere: **Low, Medium, High, Urgent**. Do not invent new levels.
- Pull real values from the tracking system when a task already exists there. For new entries, provide a judgment-based estimate **clearly labeled as an estimate** (e.g. `High (est.)`, `6h (est.)`). An adjustable estimate is more useful than a blank field.
- Only write `Confirm directly` when there is genuinely no reasonable basis to estimate — for example, the task's scope is still undefined.
- Reasoning cues: security / auth / critical-infrastructure tasks skew Urgent or High; core feature work is typically High with moderate-to-high hours; config, setup, and polish are typically Low or Medium with lower hours.
- Do not treat the task's date span as a formula for hours; it is a weak signal at best.

---

## 4. Task assignment and splitting

- Ask how many people are available per role before assigning tasks. Do not assume headcount.
- Delegate by role-fit and load balancing, not round-robin: a database-schema task goes to a backend assignee, and work is spread evenly within a role.
- If a person is not yet named, use a numbered role placeholder such as `Backend Dev 1`, `QA 1`, consistently across the document.
- Work needing more than one role is **split into one task per role**, each naming its counterpart (e.g. `Pairs with: [FE] Leave requests screen.`). One task may sit at Blocked waiting on the other.
- Ask the headcount question once per project, not per milestone.

---

## 5. Dates

- Never invent a task's start date. It must trace to a real trigger: the team being defined, a prior task's completion, a deliverable's arrival, or an explicit instruction.
- If the trigger has not happened or been named, write `Confirm directly` or name the missing trigger (e.g. `Upon dev onboarding`).
- If the trigger is known but the exact date needs judgment, give a best-guess date labeled `(est.)`.
- Check today's date before writing any deadline. A past event is written as past, never as upcoming.
- When a stated trigger date changes, recompute affected dates consistently rather than leaving a mix of old and new assumptions, and flag any compression against fixed external dates.

---

## 6. Status vocabulary

Use fixed values; do not write explanations into a Status cell.

- **Task:** To Do, In Progress, Review, Done, Blocked.
- **Milestone:** Pending, In Progress, Completed, Overdue.
- **Project:** Requirements, Design, Development, Testing, Deployment, Maintenance, On Hold, Completed.

Tags are a fixed vocabulary placed at the start of the task Description: `[PENDING: x]`, `[DEFERRED]`, `[SUPERSEDED]`, `[DROPPED]`, `[N/A]`, `[OVERDUE]`. Waiting on an external party uses the Blocked status with `Waiting on: <who>, since <date>.` and no tag. Follow each tag with one short line of date and reason (about 250 characters); full history belongs in a changelog.

- Never delete a task. Deferred, superseded, dropped, and not-applicable tasks are the record of why scope changed.
- For tasks closed out without work, set hours to 0 and record the original estimate in the Description.

---

## 7. Status-setting rules

- **Never infer status from dates alone.** A past end date means the task was scheduled, not that it was done.
- **Verify before marking Done.** For application features, check the actual code. For infrastructure or external work, corroborate with a verifiable signal or list it under "Needs confirmation" and ask. A Status cell is never blank and never holds `Confirm directly`.
- A direct confirmation from the user overrides everything; code verification is the fallback when the user has not said.
- Milestone status rolls up from its tasks: all tasks Done (including closed-out tags) → Completed; any task started, Blocked, or PENDING → In Progress; nothing started → Pending; Overdue only when the due date has passed and the milestone is not Completed.
- Project status is the owner's call, not a roll-up. Ask if it is not stated.
- If a machine-readable copy exists, regenerate it in the same session as any document change and parse it, diff it, and check every status and priority against the allowed values before saying the work is done.

---

## 8. Approval gate

No development starts until the design document and the plan are approved. Reading a document is not approval. An approval record carries:

- the named decision-maker,
- the date approved,
- the version of each document approved.

Approval attaches to a specific version. A revision after approval needs re-approval before work on the affected part continues. Changes requested after approval are a change request: update the documents, and if scope or price moves, reissue the affected estimate or quote. If asked to start before the gate is passed, flag it rather than proceeding.

---

*End of standard.*
