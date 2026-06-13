#!/usr/bin/env bash
set -euo pipefail

REPO="benjimkh/github-mcp-lite"
TARGET=16

stars="$(gh api "repos/${REPO}" --jq '.stargazers_count')"
echo "Repository: https://github.com/${REPO}"
echo "Stars: ${stars} / ${TARGET} (Starstruck)"

if [[ "${stars}" -ge "${TARGET}" ]]; then
  echo "Target reached — check profile achievements."
  exit 0
fi

echo "Remaining: $((TARGET - stars))"
