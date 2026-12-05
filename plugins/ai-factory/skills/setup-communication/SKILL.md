---
name: setup-communication
description: Install, update, or remove AI Factory communication rules in the coding client's instruction file (CLAUDE.md for Claude Code, AGENTS.md for Codex). Use when the user wants to set up, update, or remove communication rules.
disable-model-invocation: true
---

Manage the AI Factory communication rules block in the user's agent instruction files.

## Steps

1. Ask which coding client to configure: Claude Code, Codex, or both. If the user doesn't care, use the client currently running.
2. Ask the scope:
   - Global: `~/.claude/CLAUDE.md` (Claude Code), `~/.codex/AGENTS.md` (Codex).
   - Project: `./CLAUDE.md` (Claude Code), `./AGENTS.md` (Codex), at the repo root.
3. Read the rules from `communication.md` next to this SKILL.md. It is the single source of truth; insert it verbatim.
4. Wrap the rules in this block:

   ```
   <!-- ai-factory:communication:start -->
   (contents of communication.md)
   <!-- ai-factory:communication:end -->
   ```

5. Compute the change for each target file:
   - File missing: create it containing only the block.
   - Markers present: replace only the content between them.
   - Otherwise: append the block, preceded by a blank line.
6. Never modify anything outside the block. Never create duplicate blocks.
7. Show the user the resulting change per file and get confirmation before writing. These are personal files.

## Remove mode

If the user asks to remove the rules, delete the block including both markers and the blank line before it. Change nothing else. Show the change and get confirmation before writing.

## After writing

- Tell the user the rules apply from the next new session.
