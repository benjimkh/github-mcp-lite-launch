# dev.to article

**Title:** `A smaller GitHub MCP server when 60 tools is too many`

**Tags:** `opensource`, `mcp`, `python`, `github`, `showdev`

---

## Intro

The official [GitHub MCP server](https://github.com/github/github-mcp-server) covers almost everything in the GitHub API. That's the point — and also the problem if you only need files, pull requests, and issues.

Many MCP hosts attach tool names and JSON schemas to every turn. A large catalog adds overhead even when the model only calls two tools.

## What I built

[github-mcp-lite](https://github.com/benjimkh/github-mcp-lite) is a fixed nine-tool server:

- `get_repo`, `search_code`, `get_file_contents`
- `list_pull_requests`, `get_pull_request`
- `create_issue`, `comment_on_issue`, `list_issues`
- `search_repositories`

Python 3.10+, PAT auth, stdio transport. No OAuth dance — point your MCP client at the binary and set `GITHUB_TOKEN`.

## Install

```bash
git clone https://github.com/benjimkh/github-mcp-lite.git
cd github-mcp-lite
python3 -m venv .venv
source .venv/bin/activate
pip install -e .

export GITHUB_TOKEN=ghp_...
github-mcp-lite
```

Example MCP client config:

```json
{
  "mcpServers": {
    "github-mcp-lite": {
      "command": "/path/to/github-mcp-lite/.venv/bin/github-mcp-lite",
      "env": { "GITHUB_TOKEN": "ghp_..." }
    }
  }
}
```

## Benchmark

```bash
python3 benchmark/measure_schema_size.py
```

It's a rough estimate, not a lab benchmark — but the gap vs 60 tools is large enough to matter in long sessions.

## When to use which

| github-mcp-lite | Official server |
|-----------------|-----------------|
| Few repos, daily dev work | Org admin, security, Actions |
| You want a fixed tool list | You need the full API surface |

## Links

- Repo: https://github.com/benjimkh/github-mcp-lite
- Launch tracking (checklist): https://github.com/benjimkh/github-mcp-lite-launch

If this saves you context or setup time, a GitHub star helps others find it — but no pressure, issues and PRs are more valuable.

---

**Publish:** https://dev.to/new
