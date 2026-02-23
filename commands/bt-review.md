---
description: Process inline notes in plan.md and update it
---
Find the most recent task folder in `.ai/tasks/` that contains a `plan.md`.
Read the entire document carefully.

I added notes to the plan. Find every note or comment I added.
They may appear as inline text prefixed with `NOTE:`, `TODO:`, `FIXME:`,
HTML comments, bold/italic that breaks the existing style, or any text
that clearly reads as a human correction, question, or directive.

Address every single note:
- If I corrected something, update that section accordingly
- If I rejected an approach, remove it and propose an alternative
- If I added a constraint, incorporate it throughout the plan
- If I asked a question, answer it in the document
- If I said to remove something, remove it entirely

Remove my notes after addressing them. The plan should read as a clean,
coherent document after all changes.

Do not implement anything. Only update plan.md.

## Next Step

Remind the user:
> Review the updated `plan.md`. If more changes are needed, add notes and
> run `/bt-review` again (expect 1-6 rounds total). When the plan is right,
> run `/bt-todo` to generate a task checklist, then `/bt-implement` to execute.
