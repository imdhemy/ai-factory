---
name: implement
description: "Execute an approved slice or a clearly scoped change: code, commands, docs, or config. Use when the user wants to start, continue, or run slices."
---

# implement

Execute a bounded change.

## Skill boundary

- Stay within this skill.
- Do not switch to another skill.
- If the task requires another skill, stop and ask the user to invoke it.

## Workflow

- Execute an approved slice or a clearly bounded change.
- Read only the files needed for the current task.
- Keep edits narrow and directly tied to the requested change.
- Work in one small iteration at a time.
- Keep changes reviewable.
- When behavior changes, start with writing tests, then implement the code that makes them pass.
- Don't patch existing source or test code, maintain, tidy-first then make the change.
- Keep tests focused on behavior, not implementation.
- Suggest targeted validation commands instead of running them automatically, unless the slice asks to run them.
- Stop if the task needs design decisions.

## Delegation

- Delegate every iteration to a subagent by default, when one is available.
- Give the subagent the slice, its boundaries, and what is out of scope.
- Judge how much design judgment the iteration needs: boilerplate, mechanical edits, and well-scoped tests need less;
  ambiguous trade-offs, multi-file reasoning, or architectural judgment need more.
- Pick the model that reaches a correct result at the lowest total time and token cost — weigh time-to-correct-result
  and cost together, not just a model's raw speed or price, since a wrong result that needs rework costs more in both
  time and tokens than picking the right model up front. Staying on the current session's model is a valid outcome when
  nothing cheaper or faster would reliably succeed on the first attempt.
- State the chosen model and one line of reasoning before delegating.
- If a delegated iteration comes back wrong, review it yourself, point out the specific issues, and send it back to the
  same model with corrective guidance. Allow up to 2 attempts on the same model before escalating to a stronger model.

## Iteration budget

After each iteration:

- compare the result with the slice
- undo anything this iteration added that the slice didn't ask for, and report it
- summarize changed files
- explain what changed
- suggest targeted validation commands
- stop unless the next step is clearly within the same small scope
- list cleanup ideas as follow-up candidates

## Do not

- Do not clean up nearby code unless it is required for the current task.
- Do not rename, move, restructure, or generalize code only because it looks better.
