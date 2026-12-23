<!-- ai-factory:setup | templates: {{templates_date}} | slug: {{slug}} | updated: {{date}} -->
<!--
Entry file. Keep it short: it loads in every session.
Edit only via /ai-factory:setup. Keep the marker lines and section order.
Content belongs in ~/.ai-factory/{{slug}}/, not here.
-->

## Precedence

Project instructions > ai-factory rules > existing code patterns.
On a conflict between project instructions and ai-factory rules, ask the user.

## Rules

Before your first task, and again after the conversation is compacted, read `~/.ai-factory/{{slug}}/rules/index.md` and follow its rule selection. If you can't read it, tell the user before continuing.

Where rules leave a choice open, find and follow a matching project pattern. Existing patterns do not override these requirements.

## Context

Before your first task, and again after the conversation is compacted, read `~/.ai-factory/{{slug}}/context/index.md`. If you can't read it, tell the user before continuing. For context (git hosting, issue trackers, docs, chat, observability, and more), read the file it lists for the need and use the access method there.

<!-- ai-factory:setup:end -->
