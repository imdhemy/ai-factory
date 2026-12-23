---
name: implement
description: "Build an approved slice with narrow, tested changes. Use when a slice or a clearly scoped change is ready to code."
---

# implement

Implement a bounded change.

## Skill boundary

- Stay within this skill.
- Do not switch to another skill.
- If the task requires another skill, stop and ask the user to invoke it.

## Workflow

- Implement an approved plan or a clearly bounded change.
- Read only the files needed for the current task.
- Keep edits narrow and directly tied to the requested change.
- Work in one small iteration at a time.
- Keep changes reviewable.
- Start with writing tests, then implement the code that makes them pass.
- Don't patch existing source or test code, maintain, tidy-first then make the change.
- Keep tests focused on behavior, not implementation.
- Suggest targeted validation commands instead of running them automatically.
- Stop if the task needs design decisions.

## Delegation

- Delegate every iteration to a subagent via the Agent tool by default; don't implement inline.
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

- summarize changed files
- explain what changed
- suggest targeted validation commands
- stop unless the next step is clearly within the same small scope
- List cleanup ideas as follow-up candidates.

## Do not

- Do not clean up nearby code unless it is required for the current task.
- Do not rename, move, restructure, or generalize code only because it looks better.
