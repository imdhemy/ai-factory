---
name: slice
description: "Turn a direction handoff into small, reviewable slices. Use after `/direction` when the user wants a plan or steps, before `/implement`."
---

# slice

Turn a `Direction handoff` into small slices that a cheaper agent can implement one at a time.

## Skill boundary

- Stay within this skill.
- Do not switch to another skill.
- If the task requires another skill, stop and ask the user to invoke it.
- Do not implement.

## Workflow

- Work from the facts in the `Direction handoff`.
- Read code only to place each change in a slice.
- Do not investigate or resolve open questions.
- Break the work into small slices that follow `/craft` principles.
- Keep every slice within the handoff's boundaries.

## Gap gate

- If a blocking question or missing fact appears, do not write slices.
- Do not ask the user to resolve the gap here.
- Output only the goal and the gaps, then ask the user to return to `/direction`.

## Output

When no gap blocks, output these sections in this exact order:

1. `Goal`: one or two lines.
2. `Check along the way`: each non-blocking item to verify, tied to the slice that checks it.
3. `Slices`: in execution order, each with its files, its tests when behavior changes, and a `Done when`.
4. `Validation`: targeted commands to suggest.
5. `Out of scope`: what the slices exclude.
6. `Handoff for /implement`: what to implement first and what it needs to know.

## Handoff

- Ask the user to run `/implement` when they want execution.
