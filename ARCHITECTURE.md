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
├── .ai-factory/                       # Local AI instructions for this repo (not shipped)
│   ├── instructions.md                # Published agent entry point
│   ├── guidelines/                    # Baseline guidance for every task
│   ├── rules/                         # Scoped, mandatory rules and their index
│   ├── adapters/<agent>/              # Symlinks mapping the entry point to agent filenames
│   └── publish.sh                     # Copies an adapter into the repo root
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

`.ai-factory/` holds instructions for agents working on this repository, separate from the shipped plugin. `instructions.md` is the shared entry point. `guidelines/index.md` lists baseline guidance that applies to every task; `rules/index.md` maps file paths to scoped rules. Each `adapters/<agent>/` directory symlinks the entry point to the file that its coding client expects (`AGENTS.md` for Codex, `CLAUDE.md` for Claude Code). `publish.sh <agent>` copies the adapter into the root, dereferencing symlinks. Published files are git-ignored.

Adding an agent means adding an adapter directory; the publisher needs no changes.

## Invariants

- Plugin name, version, and description stay in sync across both plugin manifests and both marketplaces.
- Skills are agent-neutral.
- Agent behavior (e.g. communication rules) is installed by setup skills writing marked blocks into the user's instruction files; the plugin ships no hooks.
- Edit `.ai-factory/` sources, never the published root files.
- Baseline guidelines apply to every task; scoped rules apply when their path globs or task keywords match.
- Every skill has a doc page in `docs/skills/` and a row in the README usage table.
