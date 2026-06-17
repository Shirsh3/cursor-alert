# agent-done-notify

macOS alert dialog + speech when the Cursor agent finishes. The message is built from the last user task in the conversation transcript.

## Quick install (one developer)

**Hook only:**
```bash
./scripts/install-user-hook.sh
```

**Skill only** (agent can help install/troubleshoot):
```bash
./scripts/install-skill.sh
```

**Both:**
```bash
./scripts/install-all.sh
```

Restart Cursor.

## Share with your team

### Option A — Team Marketplace (recommended for Payzy)

Requires **Cursor Teams or Enterprise**.

1. Push this folder to a GitHub/GitLab repo (monorepo or standalone).
2. In [Cursor Dashboard → Settings → Plugins](https://cursor.com/dashboard), add a **Team Marketplace**.
3. **Import from repo** and add the `agent-done-notify` plugin.
4. Set distribution: **Default On** or **Required** for your team group.

Docs: [cursor.com/docs/plugins](https://cursor.com/docs/plugins)

### Option B — Public Cursor Marketplace

For open-source sharing with review:

1. Publish the repo publicly.
2. Submit at [cursor.com/marketplace/publish](https://cursor.com/marketplace/publish).
3. Cursor manually reviews before listing.

### Option C — Install script in an internal repo

Add to your team onboarding docs:

```bash
git clone <your-repo-url>
cd agent-done-notify && ./scripts/install-user-hook.sh
```

### Option D — Project hooks (per repo)

Copy `hooks/speak-done.sh` into `.cursor/hooks/` and merge `hooks/hooks.json` into `.cursor/hooks.json` at the project root. Works for that repo only; not global.

## Skill vs plugin

| Approach | Auto-installs hooks? | Best for |
|----------|----------------------|----------|
| **Plugin** | Yes | Team-wide distribution |
| **Skill** | No (instructions only) | Helping the agent set up hooks on request |
| **install script** | Yes (manual run) | Small teams without Teams plan |

## Platform note

**macOS only.** Linux/Windows teammates need a different hook implementation.
