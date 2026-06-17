#!/bin/bash
# Install hook + skill for agent-done-notify.

set -euo pipefail

ROOT="$(cd "$(dirname "$0")/.." && pwd)"

"$ROOT/scripts/install-user-hook.sh"
"$ROOT/scripts/install-skill.sh"

echo "Done. Restart Cursor."
