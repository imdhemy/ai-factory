# Codex

The entry file is `AGENTS.override.md` at the project root. Codex reads it instead of the `AGENTS.md` in that folder, so
it also has to bring `AGENTS.md` back.

The other agent's entry file is Claude Code's `CLAUDE.local.md`: read it, but never write it.

Apply these additions to the workflow in `SKILL.md`.

## Locate

- If `git ls-files --error-unmatch AGENTS.override.md` succeeds, stop, say that the file is committed, and ask how to
  proceed before proposing any change.
- If the file exists without an `ai-factory:setup` marker, tell the user that it already replaces `AGENTS.md`.

## Propose

End the entry file with exactly one section that brings `AGENTS.md` back:

- Take the limit from `project_doc_max_bytes` in `$CODEX_HOME/config.toml` (default `~/.codex`), reading only that key,
  else use 32768.
- Subtract the bytes of every nested `AGENTS.md` in the project from the limit to get `{{max_bytes}}`.
- Use `templates/agents-copy.md` if the whole entry file with the copy fits in `{{max_bytes}}`, else
  `templates/agents-pointer.md`.
- Fill `{{agents_hash}}` with the output of `git hash-object AGENTS.md`, and `{{agents_copy}}` with the file's full
  content.
- If `AGENTS.md` does not exist, fill `{{agents_hash}}` with `none` and leave `{{agents_copy}}` empty.
- Replace an existing copy or pointer section as a whole, including its start and end markers.
- Tell the user which section you chose and why.

## Report

- Ask the user to have Codex list the instruction sources it loaded, and check that `AGENTS.override.md` is one of them.

## Maintenance

- Choose the section again, and propose a fix if the section, `hash`, `max-bytes`, or copy is out of date.
- If the entry is present but missing from this session's context, suggest asking Codex to list the instruction sources
  it loaded.
