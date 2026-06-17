---
name: agent-done-notify
description: Installs macOS dialog and speech alerts when the Cursor agent finishes, with dynamic messages from the task transcript. Use when the user asks to set up agent completion alerts, speak-up notifications, or share this hook with the team.
disable-model-invocation: true
---

# Agent Done Notify (macOS)

## Install for one developer

From the plugin repo:

```bash
./scripts/install-user-hook.sh
```

Restart Cursor.

## Requirements

- macOS only (`osascript`, `say`, `launchctl`)
- Python 3 (built in on macOS)
- Cursor hooks enabled (Settings → Hooks)

## Files

- `hooks/speak-done.sh` — single-file stop hook (dynamic dialog, short speech). Skips alert when Cursor is the frontmost app during agent runs.
- `hooks/hooks.json` — hook registration snippet for `~/.cursor/hooks.json`

## Install skill only

```bash
./scripts/install-skill.sh
```

Installs to `~/.cursor/skills/agent-done-notify/` — use `/agent-done-notify` in chat.

## Install hook + skill

```bash
./scripts/install-all.sh
```

## Team distribution

Prefer a **Cursor plugin** + **Team Marketplace** (Teams/Enterprise), not a skill alone. Skills teach the agent; plugins install hooks automatically.

See `README.md` in this plugin directory.
