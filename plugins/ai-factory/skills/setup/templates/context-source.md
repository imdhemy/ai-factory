<!--
One group of sources that share a system or access method (e.g. gitlab.md = hosting, CI, related repos;
jira.md = all boards; manual.md = sources with no connector). Listed in the context table in CLAUDE.local.md.
One `## <Source>` section per source. Access and Scope lines are required:
- Access = MCP tool, CLI, skill, or link, plus status (e.g. "glab, authenticated", "Atlassian MCP, connected", "Manual").
- Scope = repo, project key, board, space, channel, service, or local path. Keep identifiers exact.
Below them, free-form instructions for humans and the agent: when to use, how, default tracker/board,
fallback for manual sources (what to ask the user for), queries/JQL/URL mappings.
-->

{{group_purpose_one_line}}

## {{source_name}}

- Access: {{access_and_status}}
- Scope: {{scope}}

{{instructions}}
