---
description: Write a detailed implementation plan to .ai/tasks/
---
## Setup

Locate the most recent task folder in `.ai/tasks/` (sorted by date).
- If a folder from today contains `research.md`, use it.
- Otherwise create one: `.ai/tasks/YYYY-MM-DD-<category>-<slug>/`
  Categories: `feat`, `fix`, `refactor`. Derive slug from the task description.

## Plan

I want to: $ARGUMENTS

Read all relevant source files before proposing anything. Base the plan
entirely on the actual codebase, not assumptions. If there is a `research.md`
in the task folder, read it first — it contains findings from a prior
research phase.

Write a detailed `plan.md` inside the task folder with:
- Problem statement and goal
- Detailed explanation of the approach
- Code snippets showing the actual changes (with file paths)
- Every file that will be modified or created
- Considerations, trade-offs, and risks
- What will NOT be changed (scope boundaries)

Do not implement anything. Only write the plan.
Print the path to `plan.md` when done.

## Next Step

Remind the user:
> Review `plan.md` in your editor. Add inline notes (prefix with `NOTE:`)
> for corrections, constraints, or rejections. Then run `/bt-review` to
> process your annotations. Repeat 1-6 times until the plan is right.
