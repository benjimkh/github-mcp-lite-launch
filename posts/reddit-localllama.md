# Reddit — r/LocalLLaMA

**Title:**

```
Smaller GitHub MCP server (9 tools) — less schema overhead per turn
```

**Body:**

```
If you wire GitHub into an MCP client, the official server exposes a huge tool catalog. That can eat context on every request depending on how your host handles tools.

I open-sourced a trimmed server:

https://github.com/benjimkh/github-mcp-lite

Nine tools covering repos, files, code search, PRs, and issues. PAT + stdio. Includes a rough benchmark script comparing tool/schema footprint to the official GitHub MCP server.

Useful if you're self-hosting tools and care about keeping the tool surface small. Curious what others use for GitHub + MCP.
```

**Submit:** https://www.reddit.com/r/LocalLLaMA/submit
