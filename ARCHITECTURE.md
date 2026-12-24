# Architecture

AI Factory is a single plugin of composable AI skills, distributed to Claude Code CLI and Claude Code Desktop, and to Codex CLI and the Codex app, from one repository.

## Layout

```
.
├── .claude-plugin/marketplace.json    # Claude Code marketplace
├── .agents/plugins/marketplace.json   # Codex marketplace
├── plugins/ai-factory/                # The plugin (shipped to users)
│   ├── .claude-plugin/plugin.json     # Claude Code plugin manifest
│   ├── plugin.json                    # Codex / agent-plugins manifest
│   └── skills/<skill>/SKILL.md        # Skills
├── docs/skills/<skill>.md             # End-user skill docs
├── CLAUDE.md                          # Guidance loaded every session (not shipped)
├── .claude/rules/                     # Scoped rules and their index (not shipped)
└── .github/CONTRIBUTING.md            # Contributor guide
```

## Components

### Marketplaces

Each coding client discovers the plugin through its own marketplace file at the repository root. Both point to the same source, `./plugins/ai-factory`.

| Coding client | Marketplace | Plugin manifest |
| --- | --- | --- |
| Claude Code CLI and Claude Code Desktop | `.claude-plugin/marketplace.json` | `plugins/ai-factory/.claude-plugin/plugin.json` |
| Codex CLI and the Codex app | `.agents/plugins/marketplace.json` | `plugins/ai-factory/plugin.json` |

### Plugin

`plugins/ai-factory/` is the only shipped artifact. Skills live in `skills/<name>/SKILL.md` and are shared by both agents; there is no per-agent skill code.

### Documentation

- `README.md`: project overview, installation, upgrade, skill index, license, and contribution link for end users.
- `docs/skills/`: one page per skill, linked from the README.
- `.github/CONTRIBUTING.md`: contributor workflow.

### Local AI instructions

Only Claude Code is supported for working on this repository, through its native files, separate from the shipped plugin. `CLAUDE.md` holds guidance for every task. `.claude/rules/index.md` has no `paths` frontmatter, so it loads every session and maps paths and tasks to rules; the other rule files are scoped with `paths`. The index exists because a path-scoped rule may not load when a new file is created without first reading a matching one.

## Invariants

- Plugin name, version, and description stay in sync across both plugin manifests and both marketplaces.
- Skills are agent-neutral.
- Agent behavior (e.g. communication rules) is installed by setup skills writing marked blocks into the user's instruction files; the plugin ships no hooks.
- Each rule's `paths` and `description` stay in sync with its row in `.claude/rules/index.md`.
- `CLAUDE.md` applies to every task; scoped rules apply when their path globs or `Read when` match.
- Every skill has a doc page in `docs/skills/` and a row in the README usage table.
