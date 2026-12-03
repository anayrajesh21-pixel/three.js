#!/bin/bash
# SessionStart: make sure the graphify CLI is installed and the code graph exists,
# so the graphify hooks and CLAUDE.md rules work in every session.
cd "${CLAUDE_PROJECT_DIR:-.}" || exit 0
export PATH="$HOME/.local/bin:$PATH"

if ! command -v graphify >/dev/null 2>&1; then
  if command -v uv >/dev/null 2>&1; then
    uv tool install -q graphifyy >/dev/null 2>&1
  elif command -v pipx >/dev/null 2>&1; then
    pipx install graphifyy >/dev/null 2>&1
  fi
fi
command -v graphify >/dev/null 2>&1 || exit 0

# Build or refresh the graph in the background (AST only, no LLM, ~1 min) so
# session start is not blocked. Incremental when a cache already exists.
nohup graphify update . >/tmp/graphify-update.log 2>&1 &
exit 0
