<!--
Rules index. Read in every session: keep it short, and give this file no frontmatter.
One row per rule file. Every file in .claude/rules/ (except this one) must be listed. No placeholder rows.
- Applies to = the rule's paths, comma-separated.
- Rule file = repo-root-relative path.
- Read when = the rule's description, verbatim: the tasks that should make you open the rule, not what it requires.
- Activation = model_decision. Always-on guidance belongs in CLAUDE.md.
-->

# Project rules index

| Applies to (path glob) | Rule file | Read when | Activation |
|------------------------|-----------|---------|------------|
| `README.md` | `.claude/rules/root-readme.md` | Read when creating or editing the repo-root README.md, or deciding whether content belongs in it. | model_decision |
| `plugins/ai-factory/skills/**` | `.claude/rules/skill-authoring.md` | Read when creating, editing, renaming, porting, or reviewing a skill, its description, or its references. | model_decision |

- `model_decision`: read the rule file and follow it when you work on a matching path or the task matches its `Read when`. This also applies before creating a new file at a matching path.
