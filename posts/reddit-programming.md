# Reddit — r/programming or r/opensource

**Suggested sub:** r/opensource (less strict than r/programming for self-posts)

**Title:**

```
github-mcp-lite: small GitHub MCP server (9 tools) for when the official one is overkill
```

**Body:**

```
The official github/github-mcp-server is great but ships 60+ tools. If your MCP host sends full tool schemas every turn, that's a lot of noise for everyday repo/PR/issue work.

I published a minimal alternative:

https://github.com/benjimkh/github-mcp-lite

- Python, PAT auth, stdio
- Nine tools: repo metadata, file read, code search, PRs, issues, comments
- Benchmark script to compare schema size vs the official server

Not trying to replace the official server — more like a fixed-scope option when you want a short tool list you can actually read.

Happy to drop tools or add one if there's a clear gap.
```

**Submit:** https://www.reddit.com/r/opensource/submit
