# Maintenance

Apply these additions to the workflow when a setup already exists. Where they differ from `SKILL.md`, follow this file.

In the proposal step, run Migrate and then Check and fix, and in both:

- Carry everything the user wrote, including every rules and context row, into the current templates.
- Keep a precedence order that differs from the template, unless the user approves changing it.

## Collect

- Review this conversation for sources, boards, channels, dashboards, CLIs, and connectors the setup doesn't list.
- Review this conversation for rules the user stated.
- Detect sources again, and ask only about changes and sources that are manual or not installed.

## Migrate

Propose these steps for whatever an older layout left behind:

- Move every row of `rules/index.md` and `context/index.md` into the matching table of the entry.
- Resolve each moved file link from the index's folder.
- Move any other text the user wrote in an index file into the matching section of the entry.
- Convert the content of `~/.ai-factory/<slug>/CLAUDE.md` and `guidelines/` into the current templates.
- Delete each of these old files only after its content is written to its new place.
- Remove any `@` import from `~/.ai-factory/` in `CLAUDE.local.md`, and change nothing else outside the markers.

## Check and fix

Propose a fix for each check that fails:

- `CLAUDE.local.md` contains the entry between its `ai-factory:setup` and `ai-factory:setup:end` markers.
- The marker's `templates:` date equals the templates date in `SKILL.md`.
- Every file in the layout matches its template's structure.
- Every `rules/*.md` and `context/*.md` file has a row in its table, so ask for the globs or need of any file without one.
- Every table row points to an existing file by its full `~/.ai-factory/<slug>/` path.
- Every rule's `trigger` and `description` match its rules table row.
- Every rule's `description` says when to read the rule, not what it requires.

Delete no file beyond the old ones under Migrate, and leave any file outside the layout alone.

If the entry is present but missing from this session's context, suggest checking `/memory`.

## Write

- Before the first change or deletion, copy `CLAUDE.local.md` and `~/.ai-factory/<slug>/` (except `backups/`) to
  `backups/<YYYYMMDD-HHMMSS>/`.
- Set `updated:` in the marker to today.
- Set `templates:` in the marker to the templates date only when every template fix was applied.
- Include the backup path in the report.
