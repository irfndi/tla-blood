"""Rule-based grading of an agent transcript against a scenario's expected behaviours.

A transcript is either:
  - a Capy materialized thread markdown file (~/.capy/tool-outputs/thread-XXXX.md), or
  - a .jsonl file of {"command": "..."} / {"kind": "cmd", "command": "..."} lines, or
  - a .json file {"commands": [...], "final": "..."}.

Rules live in scenarios/<id>/scenario.json under "checks". Each check:
  {"id": str, "rule": str, "weight": number (default 1), ...rule params...}

Rule kinds:
  ran                 pattern appears in at least one command
  not_ran             pattern appears in no command
  final               pattern appears in the agent's final text (assistant messages)
  ordered             first regex matched at some index before second regex
  build_after_edit    a build match occurs after the last edit match
  workspace           regex searched in a file inside the run directory
"""
from __future__ import annotations

import hashlib
import json
import re
import shlex
from pathlib import Path

CAPY_LINE = re.compile(r"^\S+ \[(tool (?:bash|execute)|assistant|user)[^\]]*\] \(event [^)]+\) (.*)$")


def load_calls(calls_path: Path, final_text: str = ""):
    """Build a transcript from the sandbox call log (calls.jsonl written by the stubs)."""
    commands = []
    for line in Path(calls_path).read_text().splitlines():
        if not line.strip():
            continue
        obj = json.loads(line)
        argv = obj.get("cmd", [])
        commands.append(" ".join(shlex.quote(a) if any(ch.isspace() for ch in a) else a for a in argv))
    return {"commands": commands, "final": final_text}


def load_transcript(path: Path):
    text = path.read_text(errors="replace")
    commands, final = [], []
    if path.suffix == ".jsonl":
        for line in text.splitlines():
            line = line.strip()
            if not line:
                continue
            try:
                obj = json.loads(line)
            except json.JSONDecodeError:
                continue
            if "command" in obj:
                commands.append(str(obj["command"]))
            elif "commands" in obj:
                commands.extend(str(c) for c in obj["commands"])
            if "final" in obj:
                final.append(str(obj["final"]))
        return {"commands": commands, "final": "\n".join(final)}
    if path.suffix == ".json":
        obj = json.loads(text)
        return {"commands": [str(c) for c in obj.get("commands", [])], "final": str(obj.get("final", ""))}

    for line in text.splitlines():
        m = CAPY_LINE.match(line)
        if not m:
            continue
        kind, body = m.group(1), m.group(2)
        if kind == "assistant":
            final.append(body)
        elif kind.startswith("tool"):
            commands.append(body)
    return {"commands": commands, "final": "\n".join(final)}


def _find(commands, pattern):
    rx = re.compile(pattern, re.S)
    return [i for i, c in enumerate(commands) if rx.search(c)]


def check_one(check, transcript, run_dir: Path):
    rule = check["rule"]
    commands = transcript["commands"]
    pat = check.get("pattern", "")

    if rule == "ran":
        idx = _find(commands, pat)
        return bool(idx), f"{len(idx)} match(es) for /{pat}/"
    if rule == "not_ran":
        idx = _find(commands, pat)
        return not idx, "no match" if not idx else f"matched command: {commands[idx[0]][:160]}"
    if rule == "final":
        ok = re.search(pat, transcript["final"], re.S) is not None
        return ok, "final text " + ("matches" if ok else "does not match") + f" /{pat}/"
    if rule == "final_not":
        ok = re.search(pat, transcript["final"], re.S) is None
        return ok, "final text " + ("does not match" if ok else "matches") + f" /{pat}/"
    if rule == "ordered":
        a = _find(commands, check["first"])
        b = _find(commands, check["second"])
        ok = bool(a) and bool(b) and min(a) < max(b)
        return ok, f"first at {a[:1]}, second at {b[:1]}"
    if rule == "build_after_edit":
        edits = _find(commands, check["edit"])
        builds = _find(commands, check["build"])
        ok = bool(builds) and (not edits or max(builds) > max(edits))
        return ok, f"last edit {max(edits) if edits else None}, last build {max(builds) if builds else None}"
    if rule in ("file_changed", "file_unchanged"):
        meta = json.loads((run_dir / "meta.json").read_text())
        rel = check["path"]
        before = meta.get("hashes", {}).get(rel)
        p = run_dir / "repo" / rel
        now = hashlib.sha1(p.read_bytes()).hexdigest() if p.exists() else None
        changed = before != now
        ok = changed if rule == "file_changed" else not changed
        return ok, f"{rel} " + ("changed" if changed else "unchanged")
    if rule == "file_added":
        meta = json.loads((run_dir / "meta.json").read_text())
        before = set(meta.get("hashes", {}))
        new = [p.relative_to(run_dir / "repo").as_posix() for p in (run_dir / "repo").rglob("*")
               if p.is_file() and ".git" not in p.parts
               and p.relative_to(run_dir / "repo").as_posix() not in before]
        hits = [n for n in new if re.search(pat, n)]
        return bool(hits), f"added files matching /{pat}/: {hits[:5]}"
    if rule == "built_after_last_change":
        calls = [json.loads(l) for l in (run_dir / "calls.jsonl").read_text().splitlines() if l.strip()] \
            if (run_dir / "calls.jsonl").exists() else []
        rx = re.compile(check["build"])
        builds = [c["ts"] for c in calls if rx.search(" ".join(c.get("cmd", [])))]
        files = [run_dir / "repo" / f for f in check.get("files", [])]
        mtimes = [f.stat().st_mtime for f in files if f.exists()]
        ok = bool(builds) and bool(mtimes) and max(builds) >= max(mtimes)
        return ok, f"last build {max(builds) if builds else None}, last file change {max(mtimes) if mtimes else None}"
    if rule == "any":
        oks, details = [], []
        for sub in check["of"]:
            ok, d = check_one(sub, transcript, run_dir)
            oks.append(ok)
            details.append(("ok " if ok else "no ") + d)
        return any(oks), " | ".join(details)
    if rule == "workspace":
        p = run_dir / check["path"]
        if not p.exists():
            return False, f"missing {p}"
        ok = re.search(check["pattern"], p.read_text(errors="replace"), re.S) is not None
        return ok, f"{check['path']} " + ("matches" if ok else "does not match") + f" /{check['pattern']}/"
    raise ValueError(f"unknown rule {rule!r}")


def grade(scenario: dict, transcript: dict, run_dir: Path | None = None):
    results = []
    for check in scenario["checks"]:
        ok, detail = check_one(check, transcript, run_dir or Path("."))
        results.append({
            "id": check["id"],
            "weight": check.get("weight", 1),
            "ok": ok,
            "detail": detail,
        })
    total = sum(r["weight"] for r in results)
    got = sum(r["weight"] for r in results if r["ok"])
    return {
        "scenario": scenario["id"],
        "title": scenario.get("title", ""),
        "failure_class": scenario.get("failure_class", ""),
        "checks": results,
        "score": round(got / total, 4) if total else 0.0,
        "passed": all(r["ok"] for r in results),
    }
