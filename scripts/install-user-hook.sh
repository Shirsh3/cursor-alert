#!/bin/bash
# Install agent-done-notify into ~/.cursor for all projects (macOS only).

set -euo pipefail

ROOT="$(cd "$(dirname "$0")/.." && pwd)"
TARGET="$HOME/.cursor/hooks"
HOOKS_JSON="$HOME/.cursor/hooks.json"

mkdir -p "$TARGET"
cp "$ROOT/hooks/speak-done.sh" "$TARGET/"
chmod +x "$TARGET/speak-done.sh"

if [[ -f "$HOOKS_JSON" ]]; then
  echo "Note: ~/.cursor/hooks.json already exists."
  echo "Add this stop hook manually if needed:"
  cat "$ROOT/hooks/hooks.json"
else
  cp "$ROOT/hooks/hooks.json" "$HOOKS_JSON"
fi

echo "Installed to $TARGET/speak-done.sh"
echo "Restart Cursor, then run an agent task to test."
