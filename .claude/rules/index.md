<!--
Rules index. Read in every session: keep it short, and give this file no frontmatter.
One row per rule file. Every file in .claude/rules/ (except this one) must be listed. No placeholder rows.
- Applies to = the rule's paths, comma-separated.
- Rule file = repo-root-relative path.
- Purpose = the rule's description, verbatim.
- Activation = model_decision. Always-on guidance belongs in CLAUDE.md.
-->

# Project rules index

| Applies to (path glob) | Rule file | Purpose | Activation |
|------------------------|-----------|---------|------------|
| `README.md` | `.claude/rules/root-readme.md` | Limits the repo-root README.md to a fixed set of sections; applies when creating or editing it. | model_decision |
| `plugins/ai-factory/skills/**` | `.claude/rules/skill-authoring.md` | Requires skills to be concise, measurable, and easy to read; applies when creating or editing files under the plugin's skills. | model_decision |

- `model_decision`: read the rule file and follow it when you work on a matching path or the task fits its purpose. This also applies before creating a new file at a matching path.
