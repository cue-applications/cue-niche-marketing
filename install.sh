#!/usr/bin/env sh
# Install the cue-niche-marketing skill for Claude Code and/or Codex (macOS / Linux / Git Bash).
# Usage: sh install.sh [claude|codex|both]   (default: both)
set -e
TARGET="${1:-both}"
SRC="$(cd "$(dirname "$0")" && pwd)/skills/cue-niche-marketing"
copy() { mkdir -p "$1"; rm -rf "$1/cue-niche-marketing"; cp -R "$SRC" "$1/"; echo "Installed -> $1/cue-niche-marketing"; }
case "$TARGET" in
  claude) copy "$HOME/.claude/skills" ;;
  codex)  copy "${CODEX_HOME:-$HOME/.codex}/skills" ;;
  both)   copy "$HOME/.claude/skills"; copy "${CODEX_HOME:-$HOME/.codex}/skills" ;;
  *) echo "Usage: sh install.sh [claude|codex|both]"; exit 1 ;;
esac
echo "Done. Restart Claude Code / Codex, then say: run the niche marketing interview"
