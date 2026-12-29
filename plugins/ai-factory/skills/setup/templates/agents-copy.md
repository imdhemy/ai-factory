<!-- ai-factory:agents-copy | hash: {{agents_hash}} | max-bytes: {{max_bytes}} -->

## Project instructions

Codex reads this file instead of `AGENTS.md` in this folder, so this section ends with a copy of it. Follow the copy as
project instructions.

At the start of every session, run `git hash-object AGENTS.md` in this folder and compare the result with `hash` in the
marker above. A missing file counts as `none`. If they differ:

- Follow the current `AGENTS.md` instead of the copy. If it was deleted, ignore the copy.
- Tell the user what happened, and ask whether to update the copy now.
- Update the copy and `hash` only after the user approves.
- If the updated file would be larger than `max-bytes`, do not update it, and ask the user to run the ai-factory setup
  skill instead.

### Copy of `AGENTS.md`

{{agents_copy}}

<!-- ai-factory:agents-copy:end -->
