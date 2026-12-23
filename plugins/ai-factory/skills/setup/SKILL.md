---
name: setup
description: Set up or maintain personal, untracked per-project ai-factory context.
disable-model-invocation: true
---

# setup

Create or maintain `~/.ai-factory/<slug>/` and load it through an untracked `CLAUDE.local.md`. Nothing is committed to
the project.

Current templates date: **2026-12-23**. Bump it whenever a file in `templates/` changes. It is written to the marker as
`templates:`.

## Layout

```
<project>/CLAUDE.local.md  # entry: precedence, instructions to read the three indexes

~/.ai-factory/<slug>/
  rules/index.md        # read every session; glob → "when editing, read rule file"; keep short
  rules/<name>.md
  guidelines/index.md   # read every session; ~30 lines max
  guidelines/<name>.md
  context/index.md      # read every session; router: Need | File
  context/<group>.md    # one `## <Source>` section per source: Access, Scope, instructions
  backups/<YYYYMMDD-HHMMSS>/
```

## Hard rules

- Never edit the project's `CLAUDE.md`, `.gitignore`, rules, or skills. Never commit, stage, or untrack files.
- Never install CLIs, connectors, or plugins. Record status and suggest the install step.
- Before any write, show every file to create or change and wait for explicit approval. Steps marked **(approval)**
  apply this rule.
- Create and update every file only from its template in this skill's `templates/`: `entry-CLAUDE.md` →
  `CLAUDE.local.md`, `rules-index.md`, `rule.md`, `guidelines-index.md`, `guideline.md`, `context-index.md`,
  `context-source.md`. Keep each file's top comment, marker lines, section order, and headings. No new sections without
  approval.
- Never invent rules or guidelines. Add only what the user states.
- Context grouping: group sources by shared system or access method (e.g. `gitlab.md` = hosting, CI, related repos;
  `jira.md` = all boards). Aim for few files. One-off manual sources go to `manual.md`. Each source is a `## <Source>`
  section with required `Access` and `Scope` lines, then free-form instructions.
- Ask one topic at a time. Offer detected values as defaults to confirm or correct.

## 1. Common steps

1. **Locate the project:** `git rev-parse --show-toplevel`. Not a git repo: tell the user and stop.
2. **Slug:** the slug `CLAUDE.local.md` already names, else remote repo name, else project root basename; the user may
   override. Lower-case kebab-case, `[a-z0-9-]`, max ~20 chars, cut at a word boundary.
    - If `~/.ai-factory/<slug>/` exists, reuse it.
3. **Install state:**
    - `CLAUDE.local.md` has an `ai-factory:setup` marker, or `~/.ai-factory/<slug>/` exists → **3. Maintenance**.
    - Neither → **2. Install**.

## 2. Install flow

1. **Tracked guard:** `git ls-files --error-unmatch CLAUDE.local.md`. If tracked, still write the entry and
   continue the flow. Tell the user: the file is tracked, so this change shows in `git status` and must not be
   committed. Propose untracking it (`git rm --cached CLAUDE.local.md`) and adding it to `.gitignore`; the user
   decides. This skill doesn't run those commands. Skip the `.git/info/exclude` step in that case.
2. **Collect context:** run **4.1–4.3**. Group the results into `context/<group>.md` files (one section per source),
   git hosting and trackers included; the default tracker and board go in the instructions. Add one `context/index.md`
   row per need, pointing to its group file.
3. **Collect rules and guidelines:** ask whether the user has rules (path-specific) or guidelines (always apply) to add
   now. Record only what they state. Guidelines: each index row is either a self-contained one-line guideline (no
   detail file) or "When <trigger>, read `~/.ai-factory/<slug>/guidelines/<name>.md` and follow it." (names when to
   read, doesn't summarize); keep `guidelines/index.md` at ~30 lines; a guideline that applies to certain paths → suggest
   making it a rule. Rules: confirm the globs, relative to the project root; each row is "When <trigger>, read
   `~/.ai-factory/<slug>/rules/<name>.md` and follow it." Use absolute `~` paths in rows.
4. **Write (approval):**
    - Create the layout from the templates; fill `{{slug}}`, `{{date}}` (YYYY-MM-DD), `{{templates_date}}`
      (current templates date), and collected content. Empty indexes keep only their header row.
    - Merge the filled `entry-CLAUDE.md` into `<project>/CLAUDE.local.md` (create if missing).
    - Keep the user's existing content; ask about any instruction that conflicts with the entry.
    - Add `CLAUDE.local.md` to `<project>/.git/info/exclude` unless `git check-ignore -q CLAUDE.local.md` succeeds or
      the file is tracked.
5. **IDE link:** run **4.4**.
6. **Report:** created paths and checks: `/memory` (lists `CLAUDE.local.md`), `git status` (clean,
   unless `CLAUDE.local.md` is tracked).

## 3. Maintenance flow

1. **Entry present?** If `CLAUDE.local.md` has no `ai-factory:setup` marker, run the tracked guard (**2**, step 1) and
   add the entry in step 6 as in **2**, step 4. If it has the marker but its content isn't in this session's context,
   suggest checking `/memory`.
2. **Session learnings:** review this conversation for new sources of truth; boards, project keys, channels, dashboards,
   or doc spaces used; CLIs or connectors used, installed, or missing; rules or guidelines the user stated. Map each to
   a group-file section (plus an index row for a new need), a rule, or a guideline.
3. **Re-detect:** run **4.1–4.3**; ask only about changes and sources whose Access is manual or not installed.
4. **Check consistency:**
    - Old entry: if `~/.ai-factory/<slug>/CLAUDE.md` exists, propose moving the user's additions into `CLAUDE.local.md`,
      then deleting that file and the `@` line that imports it.
    - Outdated templates: if the marker's `templates:` is missing or older than the current templates date, diff the
      setup files against the current templates and propose the gaps as items. Once applied, set `templates:` to the
      current date.
    - Old context shape: if `context/index.md` has columns Need | Source | How to access | Scope, propose converting it
      into an index plus group files (one `## <Source>` section per source; one index row per need).
    - Table-shaped group files: if a `context/*.md` has a `| Source | How to access | Scope | When to use |` table,
      propose converting each row into a `## <Source>` section (How to access → Access, When to use → instructions).
    - Every group-file section has `Access` and `Scope` lines.
    - Every `rules/*.md`, `guidelines/*.md`, and `context/*.md` file is listed in its index, and every index row points
      to an existing file.
    - `guidelines/index.md` within ~30 lines.
    - Flag any index row that links to a file without telling the agent to read it.
    - Every file matches its template structure (drift).
5. **Propose:** diff per item; list findings from step 4 with a suggested fix.
6. **Back up, then write (approval):** copy the whole `~/.ai-factory/<slug>/` (except `backups/`) and
   `CLAUDE.local.md` to `backups/<YYYYMMDD-HHMMSS>/`; apply approved items; update `updated:` in the marker line.
7. **IDE link:** run **4.4**.
8. **Report:** backup path, applied and skipped items.

## 4. Detection

Detect candidates first, then the user confirms, removes, or adds. Record each item's access (CLI | MCP connector |
skill | manual) and status.

### 4.1 Git hosting

- `git remote -v`; prefer `origin`; ask if remotes point to different hosts.
- `github.com` → GitHub (`gh`), `gitlab.com` → GitLab (`glab`), `bitbucket.org` → Bitbucket. Unknown: ask (self-hosted
  GitHub, GitLab, other).
- CLI: `command -v <cli>`, then `gh auth status` / `glab auth status` → installed and authenticated | not
  authenticated | not installed.
- Default branch: `git symbolic-ref refs/remotes/origin/HEAD`, else ask.

### 4.2 Issue trackers

- Sources: MCP tools (Jira, Linear, GitHub, GitLab), CLIs (`gh`, `glab`, `jira`, `linear`), git host issues, ticket keys
  in `git branch -a` and `git log --oneline -50`. Several trackers allowed.
- Scope per tracker: Jira site + project keys + boards; GitHub/GitLab repo + labels; Linear team.
- Record the default tracker and board, and the ticket key format.

### 4.3 Context sources

1. Offer by category:
    - Docs and wikis: Confluence, Notion, Google Drive
    - Communication: Slack, Microsoft Teams
    - Observability: Datadog, ELK/Kibana, Grafana, Sentry, New Relic, Prometheus
    - CI/CD: GitHub Actions, GitLab CI, Jenkins
    - Design: Figma, Miro
    - APIs and runbooks: OpenAPI specs, Postman, runbook pages
2. Jog memory: Where are incidents discussed? Where do specs and decisions live? Where do you check logs and alerts?
   What gets linked in tickets? What do you open daily for this project?
3. For each source, ask what the agent would need it for; that is its index Need. Write when and how to use it in the
   section's instructions; for manual or not-installed sources, include the fallback (what to ask the user for).

### 4.4 IDE link

1. JetBrains: `~/Library/Application Support/JetBrains/<Product><version>/` (macOS); latest version per product; ask if
   several products. VS Code: suggest adding `~/.ai-factory/<slug>` to the workspace instead. None: skip.
2. `<config>/scratches/<slug>` already links to `~/.ai-factory/<slug>`: skip. Points elsewhere: ask.
3. **(approval)** `ln -s ~/.ai-factory/<slug> "<config>/scratches/<slug>"`.
