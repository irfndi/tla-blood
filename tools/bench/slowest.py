#!/usr/bin/env python3
"""List the top-N slowest timed-out configs from an existing bench result.

Reads a run_bench.py results JSON (e.g. ~/.capy/artifacts/.../full-main.json)
or a `.partial.jsonl` log, selects configs whose tla-blood verdict is
`timeout`, and ranks them by everystate wall time (`es.ms`, the best size
proxy available for a timed-out config), then `es.distinct`. Nothing is
re-run.

Usage:
  python3 tools/bench/slowest.py full-main.json --top 20 \
      [--oracle-valid-only] [--cfg-out ~/.capy/work/hot-top.txt] \
      [--json-out slowest.json]
"""
import argparse, json, sys
from pathlib import Path


def load_results(path):
    text = Path(path).read_text()
    try:
        data = json.loads(text)
    except ValueError:
        data = None
    if isinstance(data, dict) and "results" in data:
        return data.get("results", [])
    if isinstance(data, list) and data and isinstance(data[0], dict):
        return data
    rows = []
    for line in text.splitlines():
        line = line.strip()
        if not line:
            continue
        try:
            rec = json.loads(line)
        except ValueError:
            continue
        if isinstance(rec, dict) and "tb" in rec:
            rows.append(rec)
    return rows


def is_es_valid(r):
    return (r.get("es") or {}).get("verdict") in ("ok", "violated")


def rank_timeouts(results, oracle_valid_only=False):
    rows = [r for r in results if (r.get("tb") or {}).get("verdict") == "timeout"]
    if oracle_valid_only:
        rows = [r for r in rows if is_es_valid(r)]

    def key(r):
        es = r.get("es") or {}
        tb = r.get("tb") or {}
        es_ms = es.get("ms") if isinstance(es.get("ms"), (int, float)) else -1
        es_distinct = es.get("distinct") if isinstance(es.get("distinct"), int) else -1
        tb_ms = tb.get("ms") if isinstance(tb.get("ms"), (int, float)) else -1
        return (0 if is_es_valid(r) else 1, -es_ms, -es_distinct, -tb_ms, r.get("cfg", ""))

    return sorted(rows, key=key)


def main():
    ap = argparse.ArgumentParser(description=__doc__.splitlines()[0])
    ap.add_argument("results", help="run_bench.py results .json or .partial.jsonl")
    ap.add_argument("--top", type=int, default=20, help="number of configs to show (default 20)")
    ap.add_argument("--oracle-valid-only", action="store_true",
                    help="only configs with an everystate ok/violated verdict")
    ap.add_argument("--cfg-out", default="", help="write cfg paths (one per line) for run_bench/hot")
    ap.add_argument("--json-out", default="", help="write the selected rows as JSON")
    args = ap.parse_args()
    results = load_results(args.results)
    timeouts = rank_timeouts(results, args.oracle_valid_only)
    top = timeouts[:args.top] if args.top > 0 else timeouts
    print(f"{'#':>3} {'es_ms':>8} {'es_dist':>9} {'tb_ms':>7} {'oracle':<10} cfg")
    for i, r in enumerate(top, 1):
        es = r.get("es") or {}
        tb = r.get("tb") or {}
        es_ms = es.get("ms") if isinstance(es.get("ms"), (int, float)) else -1
        es_dist = es.get("distinct") if isinstance(es.get("distinct"), int) else -1
        tb_ms = tb.get("ms") if isinstance(tb.get("ms"), (int, float)) else -1
        esv = es.get("verdict", "-")
        print(f"{i:>3} {es_ms:>8} {es_dist:>9} {tb_ms:>7} {esv:<10} {r.get('cfg', '')}")
    total = sum(1 for r in results if (r.get("tb") or {}).get("verdict") == "timeout")
    valid = sum(1 for r in timeouts if is_es_valid(r))
    print(f"\n{len(timeouts)} timeouts ({valid} oracle-valid) in {args.results}; "
          f"showing {len(top)}", file=sys.stderr)
    if args.cfg_out:
        Path(args.cfg_out).parent.mkdir(parents=True, exist_ok=True)
        Path(args.cfg_out).write_text("".join(r.get("cfg", "") + "\n" for r in top))
        print(f"wrote {len(top)} cfg paths to {args.cfg_out}", file=sys.stderr)
    if args.json_out:
        Path(args.json_out).parent.mkdir(parents=True, exist_ok=True)
        Path(args.json_out).write_text(json.dumps(top, indent=1))
        print(f"wrote {args.json_out}", file=sys.stderr)


if __name__ == "__main__":
    main()
