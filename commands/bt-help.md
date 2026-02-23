---
description: Show the plan-first workflow guide (bt-* commands)
---
Print the following guide verbatim. Do not execute anything.

---

# Plan-First Development Workflow

**Principle**: Never let the AI write code until you've reviewed and approved a written plan.

## The Flow

```
/bt-research  ->  /bt-plan  ->  /bt-review (repeat 1-6x)  ->  /bt-todo  ->  /bt-implement  ->  feedback
```

Artifacts are stored in `.ai/tasks/YYYY-MM-DD-<category>-<slug>/` so nothing gets overwritten.

---

## Commands

### /bt-research <target>
Deep-read a codebase area. Writes `research.md` to a new task folder.

```
/bt-research src/services/notifications
/bt-research the task scheduling flow — look for bugs
```

**After**: Open `research.md`, verify the AI understood the system. Correct misunderstandings before planning.
**Next**: `/bt-plan <description>`

### /bt-plan <description>
Write an implementation plan. Writes `plan.md` to the task folder.

```
/bt-plan add cursor-based pagination to the list endpoint
/bt-plan fix the race condition in the queue consumer
```

**After**: Open `plan.md` in your editor. Add inline notes (see Annotate below).

### /bt-review
Process your inline annotations in `plan.md`. Repeat 1-6 times.

**How to annotate**: Open `plan.md` and write notes directly in the document:
- `NOTE: use drizzle:generate for migrations, not raw SQL`
- `NOTE: no — this should be a PATCH, not a PUT`
- `NOTE: remove this section entirely`
- `NOTE: the queue already handles retries, this is redundant`

Save the file, then run `/bt-review`. The AI addresses every note and cleans up the document.

### /bt-implement
Execute the entire plan. Marks tasks complete as it goes, runs checks continuously.

**Your role shifts to supervisor.** Give terse corrections:
- "You didn't implement the deduplication function."
- "This should be in the admin module, move it."
- "This table should look exactly like the users table."

If things go sideways, revert and re-scope rather than patching.

---

## When to Skip Phases

| Task                                    | Start at        |
|-----------------------------------------|-----------------|
| New feature or architectural change     | /bt-research    |
| Well-understood change in familiar code | /bt-plan        |
| Bug fix where you know the cause        | /bt-plan        |
| Typo, config change, one-liner          | Just type it    |

## Before /bt-implement

Optionally ask: "add a detailed todo list to plan.md with all phases and tasks"

## Key Principles

1. Plans are shared mutable state — better than steering through chat.
2. "Don't implement yet" is a guard, not politeness.
3. The annotation cycle is where your judgment enters.
4. Implementation should be boring. Creative work happens in the plan.
5. Run the full flow in a single session when possible.

---

Based on "How I Use Claude Code" by Boris Tane.
