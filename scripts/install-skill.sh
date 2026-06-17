#!/bin/bash
# Install agent-done-notify skill into ~/.cursor/skills (macOS / any OS).

set -euo pipefail

ROOT="$(cd "$(dirname "$0")/.." && pwd)"
TARGET="$HOME/.cursor/skills/agent-done-notify"
SOURCE="$ROOT/skills/agent-done-notify/SKILL.md"

mkdir -p "$TARGET"
cp "$SOURCE" "$TARGET/SKILL.md"

echo "Installed skill to $TARGET/SKILL.md"
echo "In Cursor chat, use /agent-done-notify or ask the agent to install the hook."
