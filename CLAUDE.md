# Repository Instructions

## Repo guidance vs. shipped plugin

- `CLAUDE.md` and `.claude/rules/` hold instructions for working on this repository only. They are never shipped to plugin users.
- The product shipped to users is the plugin under `plugins/ai-factory/`. Anything users should receive, including skills and rules, must live there.

## Rules

Before you answer a question or act on a task, check it against this table, read every rule file that applies, and follow it.

- `model_decision`: the rule applies when the question or task involves a matching path or matches its `Read when`. This also applies before creating a new file at a matching path.

Read a rule file again if the conversation was compacted since you read it. If you can't read it, tell the user before continuing.

| Applies to (path glob) | Rule file | Read when | Activation |
|------------------------|-----------|---------|------------|
| `README.md` | `.claude/rules/root-readme.md` | Read when creating or editing the repo-root README.md, or deciding whether content belongs in it. | model_decision |
| `plugins/ai-factory/skills/**` | `.claude/rules/skill-authoring.md` | Read when creating, editing, renaming, porting, or reviewing a skill, its description, or its references. | model_decision |

Where rules leave a choice open, find and follow a matching project pattern. Existing patterns do not override the rules.

## Project structure

- Read `ARCHITECTURE.md` before changing project structure, distribution, documentation ownership, or AI guidance.

## Maintaining guidance

- Edit rules in `.claude/rules/`.
- Write a rule's `description` as when to read it, not what it requires.
- When adding, removing, or rescoping a rule, keep its `paths` and `description` frontmatter in sync with its row in the rules table above.
