# Project guidance

The committed `.ai-factory/` directory is the source of truth for this project's AI guidance. Follow its baseline guidelines and applicable rules for every task.

## Baseline guidelines

Before planning, creating, or editing files, read `.ai-factory/guidelines/index.md` and every guideline it lists.

## Project rules

Before planning, creating, or editing files:

1. Read `.ai-factory/rules/index.md`.
2. Read every rule file whose path globs match the files in scope.
3. Search `.ai-factory/rules/` for relevant domain, operation, and task keywords to find rules that path matching alone may miss.
4. Follow all applicable rules before proceeding.

Where guidelines and rules leave a choice open, find and follow a matching project pattern. Existing patterns do not override these requirements.

## Project structure

Read `ARCHITECTURE.md` before changing project structure, distribution, documentation ownership, or AI guidance.

## Maintaining guidance

Edit guidance under `.ai-factory/`, never its generated root copies. Run `./.ai-factory/publish.sh <agent>` after changing guidance or adapters, using `codex` or `claude`. The agent argument is required. Publishing overwrites generated root entry points.
