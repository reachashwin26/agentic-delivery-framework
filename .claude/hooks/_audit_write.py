#!/usr/bin/env python3
"""Append one structured audit record (stdin = hook JSON) to context/audit/audit-log.jsonl."""
import sys, os, json, datetime
log = os.environ["AUDIT_LOG"]
try:
    d = json.load(sys.stdin)
except Exception:
    d = {}
ti = d.get("tool_input", {}) or {}
cmd = ti.get("command", "") or ""
rec = {
    "ts": datetime.datetime.now(datetime.timezone.utc).strftime("%Y-%m-%dT%H:%M:%SZ"),
    "event": d.get("hook_event_name", os.environ.get("FALLBACK", "event")),
    "agent": os.environ.get("AGENT", ""),
    "session": d.get("session_id", ""),
    "tool": d.get("tool_name", ""),
    "target": ti.get("file_path", "") or cmd[:200],
    "prompt": (d.get("prompt", "") or "")[:200],
    "reason": d.get("reason", "") or d.get("source", "") or d.get("trigger", ""),
}
os.makedirs(os.path.dirname(log), exist_ok=True)
with open(log, "a") as f:
    f.write(json.dumps(rec, ensure_ascii=False) + "\n")
