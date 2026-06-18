#!/usr/bin/env python3
"""Scope enforcement helper for scope-guard.sh. Reads the tool-call JSON on stdin,
the active agent from $ADM_AGENT, and the ownership map from .claude/scope-manifest.json.
Exit 0 = allowed, exit 2 = blocked (out of the active agent's lane)."""
import sys, os, json, re

root  = os.environ.get("CLAUDE_PROJECT_DIR", os.getcwd())
agent = os.environ.get("ADM_AGENT", "").strip()
if not agent:
    sys.exit(0)

try:
    data = json.load(sys.stdin)
except Exception:
    sys.exit(0)
path = (data.get("tool_input", {}) or {}).get("file_path", "")
if not path:
    sys.exit(0)

manifest_path = os.path.join(root, ".claude", "scope-manifest.json")
if not os.path.isfile(manifest_path):
    sys.exit(0)
agents = json.load(open(manifest_path)).get("agents", {})

rel = path
absroot, ap = os.path.abspath(root), os.path.abspath(path)
if ap.startswith(absroot + os.sep):
    rel = ap[len(absroot) + 1:]
rel = rel.replace(os.sep, "/")
if rel.startswith("./"):
    rel = rel[2:]

def to_regex(glob):
    out, i, n = "", 0, len(glob)
    while i < n:
        c = glob[i]
        if c == "*":
            if i + 1 < n and glob[i+1] == "*":
                out += ".*"; i += 2
                if i < n and glob[i] == "/": i += 1
                continue
            out += "[^/]*"
        elif c == "?":
            out += "[^/]"
        else:
            out += re.escape(c)
        i += 1
    return re.compile("^" + out + "$")

def matches(rel, globs):
    return any(to_regex(g).match(rel) for g in globs)

if agent not in agents:
    sys.stderr.write(f"scope-guard: unknown active agent '{agent}'; not enforced.\n")
    sys.exit(0)

allowed = agents[agent].get("writes", [])
if matches(rel, allowed):
    sys.exit(0)

owners = [a for a, spec in agents.items() if matches(rel, spec.get("writes", []))]
owner_hint = ", ".join(owners) if owners else "no agent (governance/other)"
sys.stderr.write(
    f"SCOPE-GUARD BLOCKED: the '{agent}' agent may not write to '{rel}'.\n"
    f"That path is owned by: {owner_hint}.\n"
    f"Stay in your lane. Hand this work back to the Orchestrator for routing "
    f"(agents communicate only with the Orchestrator; they never do each other's work).\n"
    f"Allowed write paths for '{agent}': {allowed}\n"
)
sys.exit(2)
