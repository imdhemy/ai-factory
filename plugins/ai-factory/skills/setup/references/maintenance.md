# Maintenance

Apply these additions to the workflow when a setup already exists. Where they differ from `SKILL.md`, follow this file.

## Collect

- Review this conversation for sources, boards, channels, dashboards, CLIs, and connectors the setup doesn't list.
- Review this conversation for rules the user stated.
- Detect sources again, and ask only about changes and sources that are manual or not installed.

## Propose

Propose a fix for each check that fails:

- `CLAUDE.local.md` contains the entry between its `ai-factory:setup` and `ai-factory:setup:end` markers.
- `CLAUDE.local.md` has no `@` import from `~/.ai-factory/`.
- The marker's `templates:` date equals the templates date in `SKILL.md`.
- Every file in the layout matches its template's structure.
- Every `rules/*.md` and `context/*.md` file is listed in its index, and every index row points to an existing file.
- Every rule's `trigger` and `description` match its `rules/index.md` row.
- Every rule's `description` says when to read the rule, not what it requires.
- `~/.ai-factory/<slug>/` has no `CLAUDE.md` or `guidelines/` left from an older version.

Fix with these limits:

- Convert content into the current templates, and keep everything the user wrote.
- Delete only that `CLAUDE.md` and `guidelines/`, and only after their content is converted.
- Leave any other file in the slug folder alone.
- Outside the markers in `CLAUDE.local.md`, remove only the old `@` import line.

If the entry is present but missing from this session's context, suggest checking `/memory`.

## Write

- Before the first change, copy `CLAUDE.local.md` and `~/.ai-factory/<slug>/` (except `backups/`) to
  `backups/<YYYYMMDD-HHMMSS>/`.
- Set `updated:` in the marker to today.
- Set `templates:` in the marker to the templates date only when every template fix was applied.
- Include the backup path in the report.
