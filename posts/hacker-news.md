# Hacker News — Show HN

**URL:** https://github.com/benjimkh/github-mcp-lite

**Title:**

```
Show HN: github-mcp-lite – nine-tool GitHub MCP server (Python, PAT, stdio)
```

**Text (optional body):**

```
I kept hitting context bloat with the official GitHub MCP server (60+ tools) when I only needed repos, files, PRs, and issues.

github-mcp-lite is a small Python server with nine fixed tools, PAT auth, and stdio transport. Works with any MCP host that spawns a subprocess.

Install:
  git clone https://github.com/benjimkh/github-mcp-lite
  pip install -e .
  GITHUB_TOKEN=... github-mcp-lite

Benchmark script included to compare schema footprint vs the official server.

Feedback welcome — especially on which tools are missing vs which should stay out.
```

**Submit:** https://news.ycombinator.com/submit
