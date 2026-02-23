---
description: Deep-read a codebase area and write findings to .ai/tasks/
---
## Setup

Create the task workspace:
1. Create `.ai/tasks/` if it does not exist.
2. Create a subfolder: `.ai/tasks/YYYY-MM-DD-research-<slug>/`
   Derive the slug from the research target (e.g., `2026-02-22-research-notifications`).
   If a folder for today with the same slug already exists, reuse it.

## Research

Read $ARGUMENTS in depth. Understand how it works deeply — every function,
every data flow, every edge case, all its specificities and intricacies.
Go through everything. Do not skim. Do not stop at function signatures.
Keep researching until you have a complete picture.

When done, write a detailed `research.md` inside the task folder. Include:
- Architecture and data flow
- Key abstractions and their responsibilities
- Non-obvious behaviors and edge cases
- Dependencies and integration points
- Potential issues or inconsistencies you noticed

Do not write any code. Only research and document.
Print the task folder path when done.

## Next Step

Remind the user:
> Review `research.md` in your editor. If anything looks wrong, correct it
> or tell me what's off. When you're satisfied, run `/bt-plan <description>`
> to create an implementation plan.
