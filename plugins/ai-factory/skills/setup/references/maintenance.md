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
- Delete each of these old files only after its content is written to its new place.

## Check and fix

Propose a fix for each check that fails:

- The entry file contains the entry between its `ai-factory:setup` and `ai-factory:setup:end` markers.
- The marker's `templates:` date equals the templates date in `SKILL.md`.
- Every file in the layout matches its template's structure.
- Every `rules/*.md` and `context/*.md` file has a row in its table, so take a missing row from the other agent's
  entry file, else ask for its globs or need.
- Every table row points to an existing file by its full `~/.ai-factory/<slug>/` path.
- Every rule's `trigger` and `description` match its rules table row.
- Every rule's `description` says when to read the rule, not what it requires.

Delete no file beyond the old ones under Migrate, and leave any file outside the layout alone.

## Write

- Before the first change or deletion, copy the entry file and `~/.ai-factory/<slug>/` (except `backups/`) to
  `backups/<YYYYMMDD-HHMMSS>/`.
- Set `updated:` in the marker to today.
- Set `templates:` in the marker to the templates date only when every template fix was applied.
- Include the backup path in the report.
