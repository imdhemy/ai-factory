# Architecture

AI Factory is a single plugin of composable AI skills, distributed to Claude Code and Codex CLI from one repository.

## Layout

```
.
├── .claude-plugin/marketplace.json    # Claude Code marketplace
├── .agents/plugins/marketplace.json   # Codex marketplace
├── plugins/ai-factory/                # The plugin (shipped to users)
│   ├── .claude-plugin/plugin.json     # Claude Code plugin manifest
│   ├── plugin.json                    # Codex / agent-plugins manifest
│   ├── skills/<skill>/SKILL.md        # Skills
│   └── hooks/                         # Session hooks
├── docs/skills/<skill>.md             # End-user skill docs
├── .ai-factory/                       # Local AI instructions for this repo (not shipped)
│   ├── instructions.md                # Single source
│   ├── guidelines/  rules/            # Placeholders
│   ├── adapters/<agent>/              # Symlinks mapping instructions to agent entry points
│   └── publish.sh                     # Copies an adapter into the repo root
└── .github/CONTRIBUTING.md            # Contributor guide
```

## Components

### Marketplaces

Each agent discovers the plugin through its own marketplace file at the repository root. Both point to the same source, `./plugins/ai-factory`.

| Agent | Marketplace | Plugin manifest |
| --- | --- | --- |
| Claude Code | `.claude-plugin/marketplace.json` | `plugins/ai-factory/.claude-plugin/plugin.json` |
| Codex CLI | `.agents/plugins/marketplace.json` | `plugins/ai-factory/plugin.json` |

### Plugin

`plugins/ai-factory/` is the only shipped artifact. Skills live in `skills/<name>/SKILL.md` and are shared by both agents; there is no per-agent skill code. Hooks live in `hooks/` and are shared by both agents, like skills.

### Documentation

- `README.md`: installation, upgrade, and skill index for end users.
- `docs/skills/`: one page per skill, linked from the README.
- `.github/CONTRIBUTING.md`: contributor workflow.

### Local AI instructions

`.ai-factory/` holds instructions for agents working on this repository, separate from the shipped plugin. `instructions.md` is the single source; each `adapters/<agent>/` directory symlinks it to the file that agent expects (`AGENTS.md` for Codex, `CLAUDE.md` for Claude). `publish.sh <agent>` copies the adapter into the root, dereferencing symlinks. Published files are git-ignored.

Adding an agent means adding an adapter directory; the publisher needs no changes.

## Invariants

- Plugin name, version, and description stay in sync across both plugin manifests and both marketplaces.
- Skills are agent-neutral.
- Hooks are agent-neutral: `hooks.json` uses only fields both agents support, and `${CLAUDE_PLUGIN_ROOT}` for paths.
- Edit `.ai-factory/` sources, never the published root files.
- Every skill has a doc page in `docs/skills/` and a row in the README usage table.
