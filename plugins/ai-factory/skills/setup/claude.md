# Claude Code

The entry file is `CLAUDE.local.md` at the project root.

The other agent's entry file is Codex's `AGENTS.override.md`: read it, but never write it.

Apply these additions to the workflow in `SKILL.md`.

## Propose

- If `git ls-files --error-unmatch CLAUDE.local.md` succeeds, warn that the file is tracked and must not be committed.
- For a tracked file, suggest that the user runs `git rm --cached CLAUDE.local.md` and adds it to `.gitignore`.

## Report

- Ask the user to check that `/memory` lists `CLAUDE.local.md`.

## Maintenance

- Add these steps to Migrate in `references/maintenance.md`, before its deletion step:
    - Convert the content of `~/.ai-factory/<slug>/CLAUDE.md` and `guidelines/` into the current templates.
    - Remove any `@` import from `~/.ai-factory/` in `CLAUDE.local.md`, and change nothing else outside the markers.
- If the entry is present but missing from this session's context, suggest checking `/memory`.
