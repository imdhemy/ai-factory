<!-- ai-factory:setup | templates: {{templates_date}} | slug: {{slug}} | updated: {{date}} -->
<!--
Entry file. Keep it short: it loads in every session.
Edit only via /ai-factory:setup. Keep the marker lines and section order.
Content belongs in ~/.ai-factory/{{slug}}/, not here.
-->

## Precedence

Project instructions > ai-factory rules and guidelines > existing code patterns.
On a conflict between project instructions and ai-factory rules or guidelines, ask the user.

## Rules

Before your first task, read `~/.ai-factory/{{slug}}/rules/index.md`.

Before creating or editing a file that matches a glob in it, read the listed rule file and follow it.

Where guidelines and rules leave a choice open, find and follow a matching project pattern. Existing patterns do not override these requirements.

## Guidelines

Before your first task, read `~/.ai-factory/{{slug}}/guidelines/index.md` and always follow its guidelines.

## Context

Before your first task, read `~/.ai-factory/{{slug}}/context/index.md`. For context (git hosting, issue trackers, docs, chat, observability, and more), read the file it lists for the need and use the access method there.
