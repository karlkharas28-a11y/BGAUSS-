#!/usr/bin/env bash
set -euo pipefail

TOOL=""

usage() {
  echo "Usage: $0 --tool <tool-name>"
  echo "  --tool claude-code   Install Claude Code CLI"
  exit 1
}

while [[ $# -gt 0 ]]; do
  case "$1" in
    --tool) TOOL="$2"; shift 2 ;;
    *) usage ;;
  esac
done

[[ -z "$TOOL" ]] && usage

install_claude_code() {
  echo "Installing Claude Code..."

  if ! command -v node &>/dev/null; then
    echo "Error: Node.js is required. Install it from https://nodejs.org" >&2
    exit 1
  fi

  npm install -g @anthropic-ai/claude-code

  echo ""
  echo "Claude Code installed. Run 'claude' to get started."
  echo "To authenticate: claude auth login"
}

case "$TOOL" in
  claude-code) install_claude_code ;;
  *) echo "Unknown tool: $TOOL"; usage ;;
esac
