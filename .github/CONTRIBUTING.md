# Contributing

## AI instructions

Local AI agent instructions live in `.ai-factory/`. `instructions.md` is the single source; `adapters/<agent>/` maps it to each agent's entry point.

Publish an adapter to the repository root:

```bash
./.ai-factory/publish.sh codex   # AGENTS.md
./.ai-factory/publish.sh claude  # CLAUDE.md
```

Edit files under `.ai-factory/` only, then republish. Published files are git-ignored and overwritten on each publish.
