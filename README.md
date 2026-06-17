# cursor-alert

macOS alert dialog + short speech when the Cursor agent finishes. The dialog shows your last task; voice says **"Cursor agent work complete."**

**Requirements:** macOS, Cursor with hooks enabled.

## Install (one command)

```bash
git clone https://github.com/Shirsh3/cursor-alert.git
cd cursor-alert
./scripts/install-all.sh
```

Restart Cursor.

## Install options

| Script | Installs |
|--------|----------|
| `./scripts/install-user-hook.sh` | Hook only (`~/.cursor/hooks/`) |
| `./scripts/install-skill.sh` | Skill only (`~/.cursor/skills/agent-done-notify/`) |
| `./scripts/install-all.sh` | Hook + skill |

After installing the skill, use `/agent-done-notify` in Cursor chat for setup help.

## How it works

- When the **agent finishes** and you're **in another app** (Slack, browser, etc.) → dialog + speech
- When you're **already in Cursor** → silent (no interrupt)
- Dialog message is dynamic (your last prompt); speech is always short

## Manual test

Switch to another app, then run:

```bash
~/.cursor/hooks/speak-done.sh
```

## Uninstall

```bash
rm -f ~/.cursor/hooks/speak-done.sh
rm -rf ~/.cursor/skills/agent-done-notify
# Remove the "stop" entry from ~/.cursor/hooks.json if you added it
```

## Share with a team (Cursor Teams / Enterprise)

Import this repo in [Cursor Dashboard → Plugins → Team Marketplace](https://cursor.com/dashboard).

Docs: [cursor.com/docs/plugins](https://cursor.com/docs/plugins)

## Platform note

**macOS only** (`osascript`, `say`). Linux/Windows need a different implementation.
