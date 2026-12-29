---
name: slice
description: "Turn a chosen direction into small, reviewable slices. Use when the user wants a plan, steps, or delivery slices before implementing."
---

# slice

Turn a chosen direction into small slices that are ready to implement.

## Skill boundary

- Stay within this skill.
- Do not switch to another skill.
- If the task requires another skill, stop and ask the user to invoke it.
- Do not implement.

## Workflow

- Start from the chosen direction.
- Do not reopen broad exploration unless a blocker makes the slices unsafe.
- Define the goal and implementation scope.
- Identify boundaries and responsibilities.
- Identify the likely files to change.
- Make execution order explicit.
- Break the work into small slices that follow `/craft` principles.
- Call out risks and assumptions.
- Stop if a question could change the direction, scope, or boundaries.
- When you stop, output only the goal and the blocking questions, and suggest `/direction`.

## Output

Use these sections in this order:

1. `Goal`: one or two lines.
2. `Check along the way`: each risk and assumption, tied to the slice that checks it.
3. `Slices`: in execution order, each with:
   - what changes, in one or two sentences
   - its likely files
   - the existing tests it extends, when behavior changes
   - its test names, when behavior changes: each describes a behavior in plain English, so the test file reads as
     documentation for the unit it tests
4. `Validation`: targeted commands to suggest.
5. `Out of scope`: what the slices exclude.
6. `Handoff for /implement`: where to start and what it needs to know.

Describe the change, not the code: no snippets or line-by-line edits.

## Handoff

- Ask the user to run `/implement` when they want execution.
