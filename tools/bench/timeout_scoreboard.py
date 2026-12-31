#!/usr/bin/env python3
"""Repeatable scoreboard for the configs that time out in a bench result.

Takes an existing run_bench results JSON (or `.partial.jsonl`), picks the
oracle-valid timeouts (or the configs named with --cfg-file), replays them
single-process at `--timeout` (default 30 s), escalates the misses to
`--escalate` (default 120 s), and reports how many recovered with an exact
everystate match, together with the projected corrected oracle score
(base matches + recovered). Configs whose everystate distinct count exceeds
`--max-states` are reported as cap-blocked instead of replayed: under the
bench state cap they stop at `incomplete` and cannot match.

Usage:
  python3 tools/bench/timeout_scoreboard.py \
      --results ~/.capy/artifacts/captain-tla-blood-asus-ezb6ak/logs/TLAB-237/full-main-corrected.json \
      --bin ./tla-blood --timeout 30 --escalate 120 --limit 120 \
      --out ~/.capy/work/scoreboard/run
"""
import argparse, csv, json, os, sys, time
from pathlib import Path

BENCH = Path(__file__).resolve().parent
if str(BENCH) not in sys.path:
    sys.path.insert(0, str(BENCH))
import run_bench as rb
import hot


def load_results(path):
    text = Path(path).read_text()
    try:
        data = json.loads(text)
    except ValueError:
        data = None
    if isinstance(data, dict) and "results" in data:
        return data.get("results", [])
    if isinstance(data, list):
        return data
    rows = []
    for line in text.splitlines():
        line = line.strip()
        if line:
            try:
                rec = json.loads(line)
            except ValueError:
                continue
            if isinstance(rec, dict) and "tb" in rec:
                rows.append(rec)
    return rows


def is_es_valid(r):
    return (r.get("es") or {}).get("verdict") in ("ok", "violated")


def base_score(results):
    rows = [r for r in results if is_es_valid(r)]
    matches = 0
    for r in rows:
        cmp = r.get("_cmp")
        if cmp is None:
            cmp = rb.compare(r)
        if cmp == "match":
            matches += 1
    return matches, len(rows)


def select_candidates(results, limit, cfg_file, max_states):
    wanted = None
    if cfg_file:
        wanted = set()
        for line in Path(cfg_file).read_text().splitlines():
            line = line.strip()
            if line and not line.startswith("#"):
                wanted.add(line)
    rows = [r for r in results if (r.get("tb") or {}).get("verdict") == "timeout"]
    if wanted is not None:
        rows = [r for r in rows if r.get("cfg") in wanted]
    rows = [r for r in rows if is_es_valid(r)]
    cap_blocked, keep = [], []
    for r in rows:
        d = (r.get("es") or {}).get("distinct")
        if isinstance(d, int) and d > max_states:
            cap_blocked.append(r)
        else:
            keep.append(r)
    rows = keep

    def key(r):
        es = r.get("es") or {}
        es_ms = es.get("ms") if isinstance(es.get("ms"), (int, float)) else -1
        es_distinct = es.get("distinct") if isinstance(es.get("distinct"), int) else -1
        return (-es_ms, -es_distinct, r.get("cfg", ""))

    rows = sorted(rows, key=key)
    if limit and limit > 0:
        rows = rows[:limit]
    return rows, cap_blocked


def case_for(r):
    return {"source": r.get("source", ""), "cfg": r["cfg"], "spec": r.get("spec")}


def run_stage(candidates, bin_path, timeout, max_states, partial, meta, resume):
    done = {}
    if resume and partial.exists():
        for line in partial.read_text().splitlines():
            try:
                rec = json.loads(line)
                if rec.get("_run") == meta:
                    done[(rec["cfg"], rec["stage"])] = rec
            except Exception:
                pass
    out = []
    stage = f"{timeout:g}"
    todo = [r for r in candidates if (r["cfg"], stage) not in done]
    with partial.open("a") as pf:
        for r in candidates:
            key = (r["cfg"], stage)
            if key in done:
                out.append(done[key])
        for r in todo:
            case = case_for(r)
            cfg_path = BENCH / case["cfg"] if case["cfg"] else None
            if cfg_path is None or not cfg_path.exists():
                tb = {"verdict": "no-spec"}
            else:
                if not case["spec"]:
                    spec = rb.pair_spec(cfg_path)
                    case["spec"] = None if spec is None else str(spec)
                if case["spec"] is None:
                    tb = {"verdict": "no-spec"}
                else:
                    tb, _, _, _ = hot.run_tla_blood(bin_path, case, timeout, max_states)
            es = r.get("es") or {}
            rec = {"cfg": r["cfg"], "spec": case.get("spec"), "source": r.get("source", ""),
                   "stage": stage, "timeout": timeout, "tb": tb, "es": es,
                   "match": rb.compare({"tb": tb, "es": es}), "_run": meta}
            pf.write(json.dumps(rec) + "\n")
            pf.flush()
            out.append(rec)
    return out


def main():
    ap = argparse.ArgumentParser(description=__doc__.splitlines()[0])
    ap.add_argument("--results", required=True,
                    help="run_bench results .json or .partial.jsonl with the timeout list")
    ap.add_argument("--cfg-file", default="",
                    help="replay only these cfg ids (from the results) instead of the top --limit")
    ap.add_argument("--limit", type=int, default=120,
                    help="number of top oracle-valid timeouts to replay (default 120; 0 = all)")
    ap.add_argument("--bin", default="./tla-blood")
    ap.add_argument("--timeout", type=float, default=30.0,
                    help="first replay cap in seconds (default 30)")
    ap.add_argument("--escalate", type=float, default=120.0,
                    help="second replay cap for misses, 0 disables (default 120)")
    ap.add_argument("--max-states", type=int, default=100000)
    ap.add_argument("--out", default=os.path.expanduser("~/.capy/work/scoreboard/run"),
                    help="output base: writes <out>.json, <out>.csv and <out>.jsonl partial")
    ap.add_argument("--resume", action="store_true")
    args = ap.parse_args()
    results = load_results(args.results)
    base_matches, base_denom = base_score(results)
    candidates, cap_blocked = select_candidates(results, args.limit, args.cfg_file,
                                                args.max_states)
    out_base = args.out[:-5] if args.out.endswith(".json") else args.out
    out_json = Path(out_base + ".json")
    out_csv = Path(out_base + ".csv")
    partial = Path(out_base + ".jsonl")
    out_json.parent.mkdir(parents=True, exist_ok=True)
    bin_path = str(Path(args.bin).resolve())
    if not candidates:
        print("error: no oracle-valid timeout candidates selected", file=sys.stderr)
        sys.exit(2)
    print(f"{len(candidates)} candidates, {len(cap_blocked)} cap-blocked (> {args.max_states} states), "
          f"base {base_matches}/{base_denom} exact matches", file=sys.stderr)
    if not args.resume and partial.exists():
        partial.unlink()
    meta1 = {"bin": rb.bin_tag(bin_path), "timeout": args.timeout,
             "max_states": args.max_states}
    t0 = time.time()
    load_start = round(hot.loadavg1(), 2)
    stage1 = run_stage(candidates, bin_path, args.timeout, args.max_states,
                       partial, meta1, args.resume)
    final = {r["cfg"]: r for r in stage1}
    misses = [c for c in candidates if final[c["cfg"]]["tb"].get("verdict") == "timeout"]
    if args.escalate and args.escalate > args.timeout and misses:
        meta2 = {"bin": rb.bin_tag(bin_path), "timeout": args.escalate,
                 "max_states": args.max_states}
        stage2 = run_stage(misses, bin_path, args.escalate, args.max_states,
                           partial, meta2, args.resume)
        for rec in stage2:
            final[rec["cfg"]] = rec
    rows = []
    for c in candidates:
        rec = final[c["cfg"]]
        es = rec.get("es") or {}
        rows.append({
            "config_id": c["cfg"],
            "repository": c.get("source", ""),
            "oracle_verdict": es.get("verdict", ""),
            "oracle_distinct": es.get("distinct", ""),
            "verdict": rec["tb"].get("verdict", ""),
            "name": rec["tb"].get("name", ""),
            "distinct": rec["tb"].get("distinct", ""),
            "generated": rec["tb"].get("generated", ""),
            "user_s": rec["tb"].get("user_s", ""),
            "wall_ms": rec["tb"].get("ms", ""),
            "stage_s": rec.get("timeout", ""),
            "oracle_match": rec.get("match", ""),
        })
    recovered = [r for r in rows if r["oracle_match"] == "match"]
    mismatches = [r for r in rows if r["verdict"] in ("ok", "violated")
                  and r["oracle_match"] != "match"]
    over = [r for r in rows if r["verdict"] == "timeout"]
    elapsed = round(time.time() - t0, 1)
    summary = {
        "results": str(args.results),
        "bin": bin_path,
        "bin_tag": meta1["bin"],
        "timeout_s": args.timeout,
        "escalate_s": args.escalate,
        "max_states": args.max_states,
        "elapsed_s": elapsed,
        "load_start": load_start,
        "load_end": round(hot.loadavg1(), 2),
        "base_match": base_matches,
        "base_denom": base_denom,
        "candidates": len(candidates),
        "cap_blocked": len(cap_blocked),
        "completed": len(recovered) + len(mismatches),
        "recovered_matches": len(recovered),
        "mismatches": len(mismatches),
        "still_timeout": len(over),
        "corrected_match": base_matches + len(recovered),
        "corrected_pct": round(100.0 * (base_matches + len(recovered)) / max(base_denom, 1), 2),
        "rows": rows,
        "cap_blocked_cfgs": [c["cfg"] for c in cap_blocked],
    }
    rb.atomic_write_text(out_json, json.dumps(summary, indent=1))
    with out_csv.open("w", newline="") as f:
        w = csv.DictWriter(f, fieldnames=list(rows[0].keys()))
        w.writeheader()
        w.writerows(rows)
    for r in rows:
        if r["verdict"] == "timeout":
            status = f"over {args.escalate:g}s"
        else:
            status = f"{r['verdict']} {r['user_s']}s"
        print(f"{Path(r['config_id']).name:40s} {status:24s} {r['oracle_match']:<16} "
              f"{r['config_id']}")
    print(f"\n{len(recovered)}/{len(candidates)} recovered and matched "
          f"({len(mismatches)} mismatches, {len(over)} still over {args.escalate:g}s); "
          f"{len(cap_blocked)} cap-blocked (> {args.max_states} states)")
    print(f"corrected oracle score: {base_matches} + {len(recovered)} = "
          f"{summary['corrected_match']}/{base_denom} ({summary['corrected_pct']}%), "
          f"elapsed {elapsed}s, load {load_start:.2f}->{summary['load_end']:.2f}")
    print(f"wrote {out_json} and {out_csv}")


if __name__ == "__main__":
    main()
