---
trigger: {{trigger}}
description: "{{description}}"
---
<!--
One rule file. Keep the frontmatter in sync with its row in the rules table in CLAUDE.local.md.
trigger = always_on (every task) or model_decision (a matching path, or a task that fits the description).
description = one sentence: when to read the rule, not what it requires. Name the tasks and words that should trigger it,
e.g. "Read when adding or changing a database migration." The requirements belong in the body.
Globs live in that table, not here. Free-form body below.
-->

{{instructions}}
