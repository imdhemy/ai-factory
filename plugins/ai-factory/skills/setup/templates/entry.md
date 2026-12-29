<!-- ai-factory:setup | templates: {{templates_date}} | slug: {{slug}} | updated: {{date}} -->
<!--
Entry file. It loads in every session: keep it short.
Edit only with the ai-factory setup skill. Keep the marker lines and section order.
The rules and context tables live here; rule text and source details live in ~/.ai-factory/{{slug}}/.
In both tables, every row points to an existing file, every file in rules/ and context/ has a row, and no row is a
placeholder.
-->

## Precedence

Project instructions > ai-factory rules > existing code patterns.
On a conflict between project instructions and ai-factory rules, ask the user.

## Rules

<!--
One row per rule file.
- Applies to = globs relative to the project root, comma-separated. `**/*` for always_on; `-` if no path applies.
- Rule file = `~/.ai-factory/{{slug}}/rules/<name>.md`
- Read when = the rule's description, verbatim: the tasks that should make the agent open the rule, not what it requires.
- Activation = the rule's trigger.
Add a rule: create rules/<name>.md from rule.md, then add its row.
-->

Before you answer a question or act on a task, check it against this table, read every rule file that applies, and follow it.

- `always_on`: the rule applies to every question and task.
- `model_decision`: the rule applies when the question or task involves a matching path or matches its `Read when`.

Read a rule file again if the conversation was compacted since you read it. If you can't read it, tell the user before continuing.

| Applies to (path glob) | Rule file | Read when | Activation |
|------------------------|-----------|-----------|------------|

Where rules leave a choice open, find and follow a matching project pattern. Existing patterns do not override these requirements.

## Context

<!--
One row per need.
- Need = what the agent is looking for (e.g. "MRs and pipelines", "ticket details", "production errors").
- File = `~/.ai-factory/{{slug}}/context/<group>.md`, holding the sources for that need. Several needs may point to one file.
Access, scope, and fallbacks live in the group files, not here.
-->

When a question or task matches a need below, read the file listed for it before acting, and use the access method there. If you can't read it, tell the user before continuing.

| Need | File |
|------|------|

<!-- ai-factory:setup:end -->
