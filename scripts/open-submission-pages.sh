#!/usr/bin/env bash
# Opens submission pages in the default browser. You still paste text and publish.

set -euo pipefail

ROOT="$(cd "$(dirname "$0")/.." && pwd)"

open "https://news.ycombinator.com/submit" 2>/dev/null || xdg-open "https://news.ycombinator.com/submit" 2>/dev/null || true
open "https://www.reddit.com/r/opensource/submit" 2>/dev/null || true
open "https://www.reddit.com/r/LocalLLaMA/submit" 2>/dev/null || true
open "https://dev.to/new" 2>/dev/null || true

echo "Drafts live in: ${ROOT}/posts/"
echo "Copy from hacker-news.md, reddit-*.md, devto.md"
