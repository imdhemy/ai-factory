---
name: facts
description: "Answer named questions with evidence from code and project sources. Use when a decision depends on unknowns: callers, behavior, configs, tickets, or logs."
---

# facts

Answer named questions with evidence so `/direction` can decide.

## Skill boundary

- Answer only the questions you were given.
- Ask for the questions if none were given.
- Report facts only, without options, opinions, or recommendations.
- Do not modify files, including anything under `context/`.
- Do not switch to another skill.

## Sources

- Read the project's `context/index.md` first to pick the source and access for each question.
- If `context/index.md` does not exist, say that `/setup` hasn't been run and continue with the code.
- If `context/` lacks a source a question needs, name the missing source and suggest `/setup`.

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
- Ask the user to run `/direction` with the findings.
