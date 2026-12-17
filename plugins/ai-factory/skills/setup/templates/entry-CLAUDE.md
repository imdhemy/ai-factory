<!-- ai-factory:setup | templates: {{templates_date}} | slug: {{slug}} | updated: {{date}} -->
<!-- ai-factory:project {{project_path}} -->
<!--
Entry file. Keep it short: it loads in every session.
Edit only via /ai-factory:setup. Keep the marker lines and section order.
Content belongs in rules/, guidelines/, or context/, not here.
-->

## Precedence

Project instructions > ai-factory rules and guidelines > existing code patterns.
On a conflict between project instructions and ai-factory rules or guidelines, ask the user.

## Rules

@rules/index.md

Before creating or editing a file that matches a glob above, read the listed rule file and follow it.

Where guidelines and rules leave a choice open, find and follow a matching project pattern. Existing patterns do not override these requirements.

## Guidelines

Always follow these guidelines:

@guidelines/index.md

## Context

For context (git hosting, issue trackers, docs, chat, observability, and more), use the listed access method:

@context/index.md
