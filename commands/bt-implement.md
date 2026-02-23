---
description: Execute the plan in .ai/tasks/ fully with progress tracking
---
Find the most recent task folder in `.ai/tasks/` that contains a `plan.md`.
Read the entire plan carefully. This is your specification — follow it exactly.

Implement it all. Rules:
- Implement all tasks and phases. Do not cherry-pick.
- When you complete a task or phase, mark it as completed in plan.md.
- Do not stop until all tasks and phases are completed.
- Do not pause to ask for confirmation mid-flow.
- Do not add unnecessary comments or documentation in the code.
- Keep the code clean and consistent with existing project style.
- Continuously run the project's build/check/typecheck command to catch
  problems early, not at the end. Fix any issues before moving on.

If plan.md contains a todo list, check off items as you complete them.

When all tasks are done:
1. Update plan.md status to `implemented`.
2. Add an entry to `.ai/index.md` (create it if it does not exist):
   `| date | goal | Done | path to task folder |`

Print a summary of what was implemented and any issues encountered.

## Next Step

Remind the user:
> Implementation complete. Review the changes and test. If something needs
> fixing, give terse corrections directly (no command needed). If things went
> sideways, revert with `git checkout .` and re-scope narrower.
