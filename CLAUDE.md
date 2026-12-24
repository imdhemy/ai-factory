# Repository Instructions

## Repo guidance vs. shipped plugin

- `CLAUDE.md` and `.claude/rules/` hold instructions for working on this repository only. They are never shipped to plugin users.
- The product shipped to users is the plugin under `plugins/ai-factory/`. Anything users should receive, including skills and rules, must live there.

## Rules

- Follow the rule selection in `.claude/rules/index.md`.
- Where rules leave a choice open, find and follow a matching project pattern. Existing patterns do not override the rules.

## Project structure

- Read `ARCHITECTURE.md` before changing project structure, distribution, documentation ownership, or AI guidance.

## Maintaining guidance

- Edit rules in `.claude/rules/`.
- Write a rule's `description` as when to read it, not what it requires.
- When adding, removing, or rescoping a rule, keep its `paths` and `description` frontmatter in sync with its row in `index.md`.
