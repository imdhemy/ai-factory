---
description: "Read when creating, editing, renaming, porting, or reviewing a skill, its description, or its references."
paths:
  - "plugins/ai-factory/skills/**"
---

# Skill authoring

Skills must be easy for a human to read, judge, and edit, and precise enough for an agent to follow.

## Design

- Give each skill one job, and state it in one line.
- Make each skill work on its own: it may suggest another skill, but never depend on one having run.
- Say clearly when the skill stops or what it hands off.
- Let the structure follow the skill's purpose. There is no fixed skeleton.

## Writing

- Write the description as two sentences, what the skill does and when to use it, in under 200 characters. Name the
  words a user would say.
- Write one instruction per bullet: imperative, one sentence.
- Write steps that are clear, specific, and measurable: each one is something you can check happened. "Each fact cites a
  file and line" passes; "be thorough" fails.
- Principles and tone may guide judgment instead, such as "strong opinions, weakly held".
- Keep `SKILL.md` under 100 lines. Move longer material to `references/`, but never drop a principle to save space.
- Do not duplicate rules that live elsewhere, such as the communication rules. Keep each rule in one place.

## Changing a skill

- Start from the current text, and change only what the goal needs.
- Make each edit read as part of the whole skill, not as a patch.
- List every instruction you removed or weakened, and get the user's approval.
- Suggest trying the changed skill on a real task before release.
