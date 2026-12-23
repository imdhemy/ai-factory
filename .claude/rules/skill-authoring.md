---
description: "Requires skills to be concise, measurable, and easy to read; applies when creating or editing files under the plugin's skills."
paths:
  - "plugins/ai-factory/skills/**"
---

# Skill authoring

Skills must be easy for a human to read, judge, and edit, and precise enough for an agent to follow.

- Write clear, specific, measurable instructions: each one is something you can check happened. "Each fact cites a file
  and line" passes; "be thorough" fails.
- Write the description as two sentences, what the skill does and when to use it, in under 200 characters. Name the
  words a user would say.
- Keep a skill short enough to fit on one screen. Move longer material to `references/`.
- Write one instruction per bullet: imperative, one sentence.
- State the skill's purpose in one line, and say clearly when it stops or what it hands off.
- Let the structure follow the skill's purpose. There is no fixed skeleton.
- Do not duplicate rules that live elsewhere, such as the communication rules. Keep each rule in one place.
