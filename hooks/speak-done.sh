#!/bin/bash
# Notify when the Cursor agent finishes a task (macOS). Single-file hook.

USER_ID="$(id -u)"
TITLE="Cursor"
# Only read stdin when Cursor pipes hook JSON (not when run manually from a terminal).
if [[ -t 0 ]]; then
  INPUT=""
else
  INPUT="$(cat)"
fi

MESSAGE="$(HOOK_INPUT="$INPUT" /usr/bin/python3 <<'PY'
import glob
import json
import os
import re
import sys

HOME = os.path.expanduser("~")
PROJECTS = os.path.join(HOME, ".cursor", "projects")


def truncate(text: str, limit: int = 200) -> str:
    text = " ".join(text.split())
    if len(text) <= limit:
        return text
    return text[: limit - 1].rstrip() + "…"


def clean_user_text(text: str) -> str:
    match = re.search(
        r"<user_query>\s*(.*?)\s*</user_query>",
        text,
        re.DOTALL | re.IGNORECASE,
    )
    return match.group(1).strip() if match else text.strip()


def resolve_transcript(payload: dict) -> str:
    transcript = payload.get("transcript_path") or ""
    if transcript and os.path.isfile(transcript):
        return transcript

    conversation_id = payload.get("conversation_id")
    if conversation_id:
        matches = glob.glob(
            os.path.join(PROJECTS, "*", "agent-transcripts", conversation_id, "*.jsonl")
        )
        if matches:
            return max(matches, key=os.path.getmtime)

    matches = glob.glob(
        os.path.join(PROJECTS, "*", "agent-transcripts", "*", "*.jsonl")
    )
    if not matches:
        return ""
    return max(matches, key=os.path.getmtime)


def last_user_message(transcript_path: str) -> str:
    last = ""
    try:
        with open(transcript_path, encoding="utf-8") as handle:
            for line in handle:
                line = line.strip()
                if not line:
                    continue
                try:
                    entry = json.loads(line)
                except json.JSONDecodeError:
                    continue
                if entry.get("role") != "user":
                    continue
                for part in entry.get("message", {}).get("content", []):
                    if part.get("type") != "text":
                        continue
                    cleaned = clean_user_text(part.get("text", ""))
                    if cleaned:
                        last = cleaned
    except OSError:
        return ""
    return last


raw = os.environ.get("HOOK_INPUT", "")
payload = json.loads(raw) if raw.strip() else {}
status = payload.get("status", "completed")
transcript = resolve_transcript(payload)
task = last_user_message(transcript) if transcript else ""

if status == "aborted":
    prefix = "Stopped"
elif status == "error":
    prefix = "Failed"
else:
    prefix = "Done"

if task:
    print(f"{prefix}: {truncate(task)}")
elif transcript:
    print(f"{prefix}: agent task complete")
else:
    print(f"{prefix}: agent task complete")
PY
)"

CURSOR_BUNDLE="com.todesktop.230313mzl4w4u92"

FRONTMOST_QUERY='tell application "System Events" to get bundle identifier of first application process whose frontmost is true'

parent="$(ps -o comm= -p "${PPID}" 2>/dev/null || true)"
is_cursor_hook=false
if [[ -n "$INPUT" ]] && echo "$INPUT" | /usr/bin/python3 -c "import json,sys; d=json.load(sys.stdin); sys.exit(0 if d.get('hook_event_name')=='stop' else 1)" 2>/dev/null; then
  is_cursor_hook=true
fi

if [[ "$is_cursor_hook" == true ]]; then
  frontmost="$(launchctl asuser "$USER_ID" /usr/bin/osascript -e "$FRONTMOST_QUERY" 2>/dev/null || true)"
else
  frontmost="$(/usr/bin/osascript -e "$FRONTMOST_QUERY" 2>/dev/null || true)"
fi

# Skip when Cursor is focused during a real agent hook (not manual terminal tests).
if [[ "$is_cursor_hook" == true ]] && [[ "$frontmost" == "$CURSOR_BUNDLE" ]]; then
  exit 0
fi

show_alert() {
  /usr/bin/osascript - "$TITLE" "$MESSAGE" <<'APPLESCRIPT'
on run argv
  display alert (item 1 of argv) message (item 2 of argv) as informational
end run
APPLESCRIPT
}

SPEAK_MESSAGE="Cursor agent work complete."

if [[ "$is_cursor_hook" == true ]]; then
  launchctl asuser "$USER_ID" /usr/bin/osascript - "$TITLE" "$MESSAGE" <<'APPLESCRIPT'
on run argv
  display alert (item 1 of argv) message (item 2 of argv) as informational
end run
APPLESCRIPT
  launchctl asuser "$USER_ID" /usr/bin/say "$SPEAK_MESSAGE"
else
  show_alert
  /usr/bin/say "$SPEAK_MESSAGE"
fi

exit 0
