---
name: setup
description: "Set up personal, untracked ai-factory rules and context for a project. Use when starting on a project, adding rules or context, or after updating AI Factory."
disable-model-invocation: true
---

# setup

Set up personal rules and context for one project, without committing anything to it.

Templates date: **2026-12-24** <!-- Bump when a file in templates/ changes. -->

## Layout

```
<project>/CLAUDE.local.md   # entry, loaded every session
~/.ai-factory/<slug>/
  rules/index.md            # read every session
  rules/<name>.md
  context/index.md          # read every session
  context/<group>.md
  backups/<YYYYMMDD-HHMMSS>/
```

## Boundaries

- Get explicit approval before every write.
- Change only the files in the layout, git's `info/exclude`, and the IDE link.
- Do not commit, stage, or untrack files.
- Do not install CLIs, connectors, or plugins.
- Do not invent rules.
- Ask about one topic at a time, with detected values as defaults.

## Workflow

### 1. Locate

- Find the project root with `git rev-parse --show-toplevel`, and stop if this is not a git repo.
- Take the slug from `CLAUDE.local.md` if it names one, else from the remote repo name, else from the root folder name.
- Format a new slug as `[a-z0-9-]`, at most 20 characters, cut at a word boundary.
- Confirm the slug with the user, and if `~/.ai-factory/<slug>/` exists, show the context sources it already holds.
- If `~/.ai-factory/<slug>/` or an `ai-factory:setup` marker in `CLAUDE.local.md` exists, read
  `references/maintenance.md` and apply it to the steps below.

### 2. Collect context

- Detect sources as described in `references/detection.md`.
- Ask the user to confirm, remove, or add sources.
- Group sources that share a system or access method into one file, and aim for few files.

### 3. Collect rules

- Ask whether the user has rules to add, and record only what they state.
- Set `trigger` to `always_on` for a rule that applies to every task, else to `model_decision`.
- Write each rule's description as when to read it, not what it requires.
- Confirm each rule's description and globs with the user.

### 4. Propose

- Fill the templates in `templates/`:
    - `entry-CLAUDE.md` → `CLAUDE.local.md`
    - `rules-index.md` → `rules/index.md`, and `rule.md` → `rules/<name>.md`
    - `context-index.md` → `context/index.md`, and `context-source.md` → `context/<group>.md`
- Fill `{{templates_date}}` with the templates date above, and `{{date}}` with today as YYYY-MM-DD.
- Keep each template's frontmatter, comments, section order, and headings.
- Add the entry to an existing `CLAUDE.local.md`, or replace it between its `ai-factory:setup` and
  `ai-factory:setup:end` markers.
- Keep everything outside the markers unless the user asks to change it.
- Ask about any existing instruction that conflicts with the entry.
- If `git ls-files --error-unmatch CLAUDE.local.md` succeeds, warn that the file is tracked and must not be committed.
- For a tracked file, suggest that the user runs `git rm --cached CLAUDE.local.md` and adds it to `.gitignore`.
- Show every file to create, change, or delete, with a diff for each changed file.
- Wait for the user to approve or skip each item.

### 5. Write

- Write only the approved changes.
- Add `CLAUDE.local.md` to the file at `git rev-parse --git-path info/exclude`, unless it is tracked or already ignored
  (`git check-ignore -q CLAUDE.local.md`).
- Offer the IDE link described in `references/detection.md`.

### 6. Report

- List the written and skipped changes.
- Ask the user to start a new session and check that `/memory` lists `CLAUDE.local.md`.
- For an untracked file, check that `git status` does not list `CLAUDE.local.md`.
