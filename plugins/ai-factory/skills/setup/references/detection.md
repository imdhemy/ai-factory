# Detection

Record each source's access (CLI, MCP connector, skill, or manual) and status. For anything not installed, suggest the
install step.

## Git hosting

- Read `git remote -v`, prefer `origin`, and ask if remotes point to different hosts.
- Map `github.com` to GitHub (`gh`), `gitlab.com` to GitLab (`glab`), and `bitbucket.org` to Bitbucket.
- Ask which host it is when the domain is unknown.
- Check the CLI with `command -v <cli>`, then `gh auth status` or `glab auth status`.
- Read the default branch from `git symbolic-ref refs/remotes/origin/HEAD`, else ask.

## Issue trackers

- Look for trackers in MCP tools, CLIs (`gh`, `glab`, `jira`, `linear`), and the git host.
- Look for ticket keys in `git branch -a` and `git log --oneline -50`.
- Record the scope of each tracker: Jira site, project keys, and boards; GitHub or GitLab repo and labels; Linear team.
- Record the default tracker, default board, and ticket key format.

## Other sources

- Offer sources by category:
    - Docs and wikis: Confluence, Notion, Google Drive
    - Communication: Slack, Microsoft Teams
    - Observability: Datadog, ELK/Kibana, Grafana, Sentry, New Relic, Prometheus
    - CI/CD: GitHub Actions, GitLab CI, Jenkins
    - Design: Figma, Miro
    - APIs and runbooks: OpenAPI specs, Postman, runbook pages
- Ask where incidents are discussed, where specs and decisions live, and where logs and alerts are checked.
- Ask what gets linked in tickets, and what the user opens daily for this project.
- Ask what the agent would need each source for, and use the answer as its Need in `context/index.md`.
- For a manual or not-installed source, record what to ask the user for.

## IDE link

- JetBrains on macOS: use the latest version folder in `~/Library/Application Support/JetBrains/`, and ask if there are
  several products.
- JetBrains: after approval, run `ln -s ~/.ai-factory/<slug> "<config>/scratches/<slug>"`.
- JetBrains: skip a link that already points to `~/.ai-factory/<slug>`, and ask if it points elsewhere.
- VS Code: suggest adding `~/.ai-factory/<slug>` to the workspace.
