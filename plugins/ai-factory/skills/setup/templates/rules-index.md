---
trigger: always_on
description: Project rule index and rule-selection workflow.
---
<!--
Rules index. Read in every session: keep it short.
One row per rule file. Every file in rules/ (except this one) must be listed. No placeholder rows.
- Applies to = globs relative to the project root, comma-separated. `**/*` for always_on; `-` if no path applies.
- Rule file = `~/.ai-factory/{{slug}}/rules/<name>.md`
- Read when = the rule's description, verbatim: the tasks that should make the agent open the rule, not what it requires.
- Activation = the rule's trigger.
Add a rule: create rules/<name>.md from rule.md, then add its row.
-->

# Project rules index

| Applies to (path glob) | Rule file | Read when | Activation |
|------------------------|-----------|---------|------------|

- `always_on`: read the rule file right after this index and follow it.
- `model_decision`: read the rule file and follow it when you work on a matching path or the task matches its `Read when`.
