# Setup Communication

Setup Communication installs, updates, or removes the AI Factory communication rules in your agent instruction file.

## What it does

Asks which coding client (Claude Code, Codex, or both) and which scope (global or project), then writes the rules from `communication.md` into a block delimited by `<!-- ai-factory:communication:start -->` and `<!-- ai-factory:communication:end -->`. It shows the change and asks for confirmation before writing. Content outside the block is never touched, and the block is never duplicated.

## Where it writes

| Coding client | Global              | Project        |
| ------ | ------------------- | -------------- |
| Claude Code | `~/.claude/CLAUDE.md` | `./CLAUDE.md` |
| Codex  | `~/.codex/AGENTS.md`  | `./AGENTS.md` |

Project files live at the repo root. Missing files are created. Rules apply from the next new session.

## Update or remove

- Update: run the skill again. It replaces only the content between the markers.
- Remove: ask the skill to remove the rules. It deletes the block, including the markers and the blank line before it.
