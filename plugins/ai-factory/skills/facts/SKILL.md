---
name: facts
description: "Answer named questions with evidence from code and project sources. Use when a decision depends on unknowns: callers, behavior, configs, tickets, or logs."
---

# facts

Answer named questions with evidence.

## Skill boundary

- Answer only the questions you were given.
- Ask for the questions if none were given.
- Report facts only, without options, opinions, or recommendations.
- Do not modify files, including anything under `context/`.
- Do not switch to another skill.

## Sources

- Pick each question's source from the context table in the project's instructions, and read its file for the access method.
- If the project's instructions have no context table, say that `/setup` hasn't been run and continue with the code.
- If the context table lacks a source a question needs, name the missing source and suggest `/setup`.

## Evidence

- Cite evidence for every fact: a file and line, a caller, or a source plus the query you ran.
- Mark anything you could not confirm as `unknown` and state what you checked.

## Output

For each question, briefly:

- `Question`: the question as given
- `Answer`: the facts, or `unknown`
- `Evidence`: the citation for each fact
- `Unknowns`: what is unconfirmed and what you checked

## Handoff

- Stop when every question is answered or marked `unknown`.
- If the facts feed a decision, suggest `/direction`.
