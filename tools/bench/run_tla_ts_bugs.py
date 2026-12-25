#!/usr/bin/env python3
"""Run tla-blood against the vendored tla-ts bug corpus.

Two checks over tools/bench/corpus/tla-ts-bugs (fetched from tla-ts.com/bugs):

  --mode ts        `tla-blood check models/<slug>.ts` (TS frontend; exported
                   functions become actions, exported predicates invariants)
  --mode snippet   `tla-blood tla/<slug>.tla --invariant <name>` on the module
                   slice the tla-ts site publishes. That slice omits the tla-ts
                   runtime and imported library lines, so this measures parsing
                   and how far the checker gets without the hidden definitions.
  --mode full      check fully compiled TLA+ modules under --full-dir (written
                   by tools/bench/build_tla_ts_bugs.py), with runtime modules.

Every report describes a real bug, so the expected verdict is `violated`.

Usage:
  python3 tools/bench/run_tla_ts_bugs.py --bin ./tla-blood --mode ts
  python3 tools/bench/run_tla_ts_bugs.py --bin ./tla-blood --mode snippet
  python3 tools/bench/run_tla_ts_bugs.py --bin ./tla-blood --mode full \
      --full-dir /tmp/tla-ts-bugs-full
"""
import argparse
import concurrent.futures
import json
import os
import re
import subprocess
import sys
import time
from collections import Counter
from pathlib import Path

BENCH = Path(__file__).resolve().parent
CORPUS = BENCH / "corpus" / "tla-ts-bugs"


def load_manifest():
    return json.loads((CORPUS / "manifest.json").read_text())


def run(cmd, timeout):
    t0 = time.monotonic()
    try:
        p = subprocess.run(cmd, capture_output=True, text=True, timeout=timeout)
        return p.returncode, p.stdout, p.stderr, int((time.monotonic() - t0) * 1000), False
    except subprocess.TimeoutExpired as exc:
        out = exc.stdout.decode() if isinstance(exc.stdout, bytes) else (exc.stdout or "")
        err = exc.stderr.decode() if isinstance(exc.stderr, bytes) else (exc.stderr or "")
        return -1, out, err, int((time.monotonic() - t0) * 1000), True


def parse_json_lines(stdout):
    items = []
    for line in stdout.splitlines():
        line = line.strip()
        if line.startswith("{"):
            try:
                items.append(json.loads(line))
            except json.JSONDecodeError:
                pass
    return items


def normalize_error(msg):
    msg = msg.split("\n")[0]
    msg = re.sub(r"line \d+, column \d+", "line N, column N", msg)
    msg = re.sub(r"\bat (?:line )?\d+\b", "at N", msg)
    return msg


def evaluate_ts(binary, entry, timeout):
    path = CORPUS / "models" / f"{entry['slug']}.ts"
    rc, out, err, ms, timed_out = run([binary, "check", str(path), "-json"], timeout)
    rec = {
        "slug": entry["slug"],
        "project": entry.get("project", ""),
        "expected_invariant": entry.get("invariant", ""),
        "expected_verdict": entry.get("expected_verdict", "violated"),
        "ms": ms,
        "rc": rc,
    }
    if timed_out:
        rec.update(outcome="timeout")
        return rec
    items = parse_json_lines(out)
    diags = [i for i in items if "severity" in i]
    errors = [d for d in diags if d.get("severity") == "error"]
    status = next((i for i in items if "status" in i), None)
    if errors:
        codes = [d.get("code", "?") for d in errors]
        rec.update(
            outcome="rejected",
            code=codes[0],
            codes=codes,
            message=normalize_error(errors[0].get("message", "")),
            errors=[
                {"code": d.get("code", "?"), "message": normalize_error(d.get("message", ""))}
                for d in errors
            ],
        )
        return rec
    if status is None:
        rec.update(outcome="no-result", message=normalize_error((err or out).strip()[:200]))
        return rec
    st = status.get("status")
    if st == "ok":
        rec.update(outcome="no-violation", message="invariant held (expected violation)")
    elif st in ("violated", "invariant-violated", "invariant_violated"):
        rec.update(outcome="matched", invariant=status.get("invariant", ""))
    elif st == "error":
        rec.update(outcome="error", message=normalize_error(status.get("message", "")))
    else:
        rec.update(outcome=str(st), message=normalize_error(status.get("message", "")))
    return rec


def evaluate_snippet(binary, entry, timeout):
    path = CORPUS / "tla" / f"{entry['slug']}.tla"
    cmd = [binary, str(path), "-json"]
    if entry.get("invariant"):
        cmd += ["--invariant", entry["invariant"]]
    rc, out, err, ms, timed_out = run(cmd, timeout)
    rec = {
        "slug": entry["slug"],
        "project": entry.get("project", ""),
        "invariant": entry.get("invariant", ""),
        "expected_state_count": entry.get("stateCount"),
        "ms": ms,
        "rc": rc,
    }
    if timed_out:
        rec.update(outcome="timeout")
        return rec
    items = parse_json_lines(out)
    status = next((i for i in items if "status" in i), None)
    msg = status.get("message", "") if status else (err or out).strip()[:200]
    if msg.startswith("parse error"):
        rec.update(outcome="parse-error", message=normalize_error(msg))
    elif status is None:
        rec.update(outcome="no-result", message=normalize_error(msg))
    elif status.get("status") == "ok":
        rec.update(outcome="no-violation")
    elif status.get("status") in ("violated", "invariant-violated", "invariant_violated"):
        rec.update(outcome="matched")
    else:
        rec.update(outcome="incomplete", message=normalize_error(msg))
    return rec


def evaluate_full(binary, entry, full_dir, timeout):
    slug = entry["slug"]
    spec = full_dir / slug / "ProgramCode.tla"
    cfg = full_dir / slug / "ProgramCode.cfg"
    rec = {
        "slug": slug,
        "project": entry.get("project", ""),
        "invariant": entry.get("invariant", ""),
        "expected_state_count": entry.get("stateCount"),
    }
    if not spec.exists():
        rec.update(outcome="not-built")
        return rec
    cmd = [
        binary,
        str(spec),
        "--cfg",
        str(cfg),
        "-DTLA-Library=" + str(spec.parent),
        "-json",
        "--max-states",
        "20000",
    ]
    rc, out, err, ms, timed_out = run(cmd, timeout)
    rec.update(ms=ms, rc=rc)
    if timed_out:
        rec.update(outcome="timeout")
        return rec
    items = parse_json_lines(out)
    status = next((i for i in items if "status" in i), None)
    msg = status.get("message", "") if status else (err or out).strip()[:300]
    if msg.startswith("parse error"):
        rec.update(outcome="parse-error", parse_ok=False, message=normalize_error(msg))
    elif status is None:
        rec.update(outcome="no-result", parse_ok=False, message=normalize_error(msg))
    elif status.get("status") in ("violated", "invariant-violated", "invariant_violated"):
        rec.update(
            outcome="matched",
            parse_ok=True,
            distinct=status.get("distinct"),
            generated=status.get("generated"),
        )
    elif status.get("status") == "ok":
        rec.update(outcome="no-violation", parse_ok=True, distinct=status.get("distinct"))
    else:
        rec.update(outcome="error", parse_ok=True, message=normalize_error(msg))
    return rec


def summarize(records):
    counts = Counter(r["outcome"] for r in records)
    buckets = {}
    if any(r["outcome"] == "rejected" for r in records):
        by_code = Counter()
        for r in records:
            for c in r.get("codes", []):
                by_code[c] += 1
        buckets["rejection_codes"] = by_code.most_common()
        by_msg = Counter(
            (e["code"], e["message"])
            for r in records
            for e in r.get("errors", [])
        )
        buckets["top_rejections"] = [
            {"code": c, "message": m, "count": n} for (c, m), n in by_msg.most_common(25)
        ]
    if any(r.get("message") for r in records if r["outcome"] in ("error", "incomplete", "parse-error")):
        by_msg = Counter(
            r["message"]
            for r in records
            if r["outcome"] in ("error", "incomplete", "parse-error", "no-result")
        )
        buckets["top_errors"] = [
            {"message": m, "count": n} for m, n in by_msg.most_common(25)
        ]
    projects = Counter(r.get("project", "") for r in records)
    return counts, buckets, projects


def write_markdown(mode, records, out_path, elapsed):
    counts, buckets, _ = summarize(records)
    lines = [f"# tla-ts bug corpus — `{mode}` sweep", ""]
    lines.append(f"{len(records)} reports, {elapsed:.1f}s.")
    lines.append("")
    lines.append("| outcome | count | share |")
    lines.append("|---|---:|---:|")
    total = max(len(records), 1)
    for k, v in counts.most_common():
        lines.append(f"| {k} | {v} | {100 * v / total:.1f}% |")
    lines.append("")
    if "rejection_codes" in buckets:
        lines.append("## Frontend rejection codes (a report can carry several)")
        lines.append("")
        lines.append("| code | count |")
        lines.append("|---|---:|")
        for c, n in buckets["rejection_codes"]:
            lines.append(f"| {c} | {n} |")
        lines.append("")
        lines.append("## Top rejection messages")
        lines.append("")
        lines.append("| code | count | message |")
        lines.append("|---|---:|---|")
        for item in buckets["top_rejections"]:
            lines.append(
                f"| {item['code']} | {item['count']} | `{item['message']}` |"
            )
        lines.append("")
    if "top_errors" in buckets:
        lines.append("## Top errors")
        lines.append("")
        lines.append("| count | message |")
        lines.append("|---:|---|")
        for item in buckets["top_errors"]:
            lines.append(f"| {item['count']} | `{item['message']}` |")
        lines.append("")
    out_path.write_text("\n".join(lines))


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--bin", default="./tla-blood")
    ap.add_argument("--mode", choices=["ts", "snippet", "full"], default="ts")
    ap.add_argument("--full-dir", type=Path, default=Path("/tmp/tla-ts-bugs-full"))
    ap.add_argument("--timeout", type=float, default=10)
    ap.add_argument("--workers", type=int, default=4)
    ap.add_argument("--limit", type=int, default=0)
    ap.add_argument("--out", default="")
    args = ap.parse_args()

    manifest = load_manifest()
    entries = manifest["entries"]
    if args.limit:
        entries = entries[: args.limit]
    binary = str(Path(args.bin).resolve())

    def work(entry):
        if args.mode == "ts":
            return evaluate_ts(binary, entry, args.timeout)
        if args.mode == "snippet":
            return evaluate_snippet(binary, entry, args.timeout)
        return evaluate_full(binary, entry, args.full_dir, args.timeout)

    t0 = time.monotonic()
    records = []
    with concurrent.futures.ThreadPoolExecutor(max_workers=args.workers) as pool:
        for i, rec in enumerate(pool.map(work, entries), 1):
            records.append(rec)
            if i % 100 == 0:
                print(f"  {i}/{len(entries)}", file=sys.stderr)
    elapsed = time.monotonic() - t0
    counts, buckets, _ = summarize(records)

    out_base = args.out or str(BENCH / f"results-tla-ts-bugs-{args.mode}")
    Path(out_base + ".json").write_text(
        json.dumps(
            {
                "mode": args.mode,
                "source": "tla-ts.com/bugs",
                "count": len(records),
                "counts": dict(counts),
                "buckets": buckets,
                "elapsed_seconds": round(elapsed, 1),
                "records": records,
            },
            indent=1,
        )
        + "\n"
    )
    write_markdown(args.mode, records, Path(out_base + ".md"), elapsed)

    print(f"{args.mode}: {dict(counts)}")
    if "rejection_codes" in buckets:
        print("rejection codes:", dict(buckets["rejection_codes"]))
    if "top_errors" in buckets:
        for item in buckets["top_errors"][:10]:
            print(f"  {item['count']:4d}  {item['message']}")
    print(f"results: {out_base}.json, {out_base}.md")


if __name__ == "__main__":
    main()
