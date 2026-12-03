# opencode configuration

This directory is linked into `~/.config/opencode` by `install/30-ai.sh`.

- `opencode.json` uses `{env:...}` substitution for secrets.
- Copy `.env.example` to `.env` or export the variables in your shell:
  - `ATLASSIAN_API_TOKEN`
  - `OBSIDIAN_API_TOKEN`
- Runtime files (`service.json`, `.jira-token`, logs, backups) are git-ignored and
  must never be committed.
- MCP servers: `context7`, `engram`, `jira`, `obsidian`, `codegraph`.
- `obsidian` expects the Obsidian Local REST API/MCP plugin at
  `http://127.0.0.1:27123/mcp/`.
