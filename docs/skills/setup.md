# `setup` Project Knowledge

> [!WARNING]
> This skill supports only Claude for now. Codex support is planned.

You might use AI Factory even though your project or team doesn't. This skill gives you room to set up and use AI Factory
without fighting your project's own rules or guidelines, so you get the best of both.

## What it does

This skill sets up personal, per-project knowledge in `~/.ai-factory/<slug>/`:

- **Rules:** path-specific instructions, read when editing matching files.
- **Guidelines:** instructions that always apply.
- **Context:** where to find git hosting, tickets, docs, chat, and observability, and how to access them.

If you use a JetBrains IDE, it can also symlink them into your scratch files, so you can read and edit them under
"Scratches and Consoles".

## When & How

Run `/ai-factory:setup` when you start working on a new project. Run it again to add rules, guidelines, or context, or
after updating AI Factory. It detects outdated templates and proposes updates.
