---
description: Add a granular todo checklist to plan.md before implementation
---
Find the most recent task folder in `.ai/tasks/` that contains a `plan.md`.
Read the entire plan carefully.

Add a detailed todo list to the plan with all the phases and individual
tasks necessary to complete it. Each task should be a checkbox item:

- [ ] Task description

Group tasks by phase or section. Make them granular enough that each
item represents a single, verifiable unit of work. Include setup tasks,
implementation tasks, and verification tasks (tests, type checks, etc.).

Place the todo list in a clear "## Todo" section in plan.md.

Do not implement anything. Only add the todo list.

## Next Step

Remind the user:
> Review the todo list in `plan.md`. If the tasks look right, run
> `/bt-implement` to execute the full plan. The AI will check off items
> as it completes them.
