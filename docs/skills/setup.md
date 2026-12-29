# `setup` Project Knowledge

You might use AI Factory even though your project or team doesn't. This skill gives you room to set up and use AI Factory
without fighting your project's own rules or guidelines, so you get the best of both.

## What it does

This skill sets up personal, per-project knowledge in `~/.ai-factory/<slug>/`:

- **Rules:** instructions that apply to every task, or only to matching paths or tasks.
- **Context:** where to find git hosting, tickets, docs, chat, and observability, and how to access them.

It also writes an untracked entry file at the project root that points your agent to them.

If you use a JetBrains IDE, it can also symlink them into your scratch files, so you can read and edit them under
"Scratches and Consoles".

## When & How

Run setup when you start working on a new project. Run it again to add rules or context, or after updating AI Factory.
It detects outdated templates and proposes updates.

- **Claude Code:** run `/ai-factory:setup`.
- **Codex:** pick the `setup` skill with `$` or `/skills`.

Setup configures only the agent you run it in. If you use both, run it once in each. They share the same rules and
context.

## Claude Code and Codex

| Agent       | Entry file           |
|-------------|----------------------|
| Claude Code | `CLAUDE.local.md`    |
| Codex       | `AGENTS.override.md` |

Claude Code loads `CLAUDE.local.md` alongside your project's instructions.

Codex reads `AGENTS.override.md` *instead of* `AGENTS.md` in the same folder, so setup brings `AGENTS.md` back in one of
two ways:

- **Copy:** the entry file holds a copy of `AGENTS.md`. At the start of a session, Codex checks whether `AGENTS.md`
  changed and asks before refreshing the copy.
- **Pointer:** the entry file tells Codex to read `AGENTS.md`. Setup picks this when a copy would exceed Codex's size
  limit for project instructions.

Edit `AGENTS.md`, not the copy. A refresh overwrites it.
