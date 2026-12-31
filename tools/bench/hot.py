#!/usr/bin/env python3
"""Run a small hot subset of corpus configs and report per-config cost and parity.

Takes config ids on the command line or from a file (one cfg path per line,
`#` comments allowed), runs tla-blood on each with a per-config wall timeout,
compares the verdict / invariant name / distinct count against the cached
everystate oracle, and prints user CPU, generated/distinct counts and the
comparison. Results are written as JSON in the run_bench.py schema so they can
be fed to `run_bench.py --recalc` or diffed like a full bench.

Usage:
  python3 tools/bench/hot.py --bin ./tla-blood --ids-file ~/.capy/work/hot.txt \
      --timeout 30 --out ~/.capy/work/hot/run.json [--resume]

Config ids are `corpus/<source>/.../X.cfg` (as in results.json), paths relative
to the corpus root (`<source>/.../X.cfg`), or a unique path suffix (`X.cfg`).
"""
import argparse, json, os, shutil, signal, sys, tempfile, threading, time
from concurrent.futures import ThreadPoolExecutor
from pathlib import Path

BENCH = Path(__file__).resolve().parent
if str(BENCH) not in sys.path:
    sys.path.insert(0, str(BENCH))
import run_bench as rb


def loadavg1():
    try:
        return os.getloadavg()[0]
    except (OSError, AttributeError):
        return 0.0


def read_ids(files, positional):
    ids = list(positional)
    for f in files:
        for line in Path(f).read_text().splitlines():
            line = line.strip()
            if line and not line.startswith("#"):
                ids.append(line)
    return ids


def resolve_cases(ids, corpus):
    cases = rb.discover(corpus)
    by_cfg = {c["cfg"]: c for c in cases}
    by_rel = {}
    corpus_root = Path(corpus).resolve()
    for c in cases:
        rel = c["cfg"]
        for prefix in ("corpus/", "tools/bench/corpus/"):
            if rel.startswith(prefix):
                by_rel[rel[len(prefix):]] = c
        cp = Path(rel)
        cp_abs = cp if cp.is_absolute() else (BENCH / rel)
        try:
            by_rel.setdefault(str(cp_abs.resolve().relative_to(corpus_root)), c)
        except (ValueError, OSError):
            pass
    resolved, missing, ambiguous = [], [], []
    seen = set()
    for raw in ids:
        s = raw.strip()
        if not s or s.startswith("#"):
            continue
        for prefix in ("./", "tools/bench/"):
            if s.startswith(prefix):
                s = s[len(prefix):]
        c = by_cfg.get(s) or by_cfg.get("corpus/" + s) or by_rel.get(s)
        if c is None:
            hits = [x for x in cases if x["cfg"].endswith("/" + s)]
            if len(hits) == 1:
                c = hits[0]
            elif len(hits) > 1:
                ambiguous.append((raw, [h["cfg"] for h in hits]))
                continue
        if c is None:
            missing.append(raw)
            continue
        key = (c["spec"], c["cfg"])
        if key not in seen:
            seen.add(key)
            resolved.append(c)
    return resolved, missing, ambiguous


def run_tla_blood(bin_path, case, timeout, max_states=100000):
    spec = BENCH / case["spec"]
    cfg = BENCH / case["cfg"]
    cmd = [bin_path, str(spec), "--cfg", str(cfg), "-json"]
    if max_states:
        cmd += ["--max-states", str(max_states)]
    tb = {}
    if not case["spec"]:
        return {"verdict": "no-spec"}, 0.0, 0.0, 0
    with tempfile.TemporaryFile(mode="w+") as so, tempfile.TemporaryFile(mode="w+") as se:
        t0 = time.monotonic()
        p = rb.spawn_limited(cmd, 700, stdout=so, stderr=se, start_new_session=True)
        deadline = t0 + timeout
        rc = None
        ru = None
        while True:
            pid, status, rusage = os.wait4(p.pid, os.WNOHANG)
            if pid != 0:
                rc = os.waitstatus_to_exitcode(status)
                ru = rusage
                break
            if time.monotonic() >= deadline:
                try:
                    os.killpg(os.getpgid(p.pid), signal.SIGKILL)
                except Exception:
                    try:
                        p.kill()
                    except Exception:
                        pass
                _, status, rusage = os.wait4(p.pid, 0)
                ru = rusage
                rc = None
                break
            time.sleep(0.005)
        p.returncode = rc if rc is not None else -9
        ms = int((time.monotonic() - t0) * 1000)
        so.seek(0)
        se.seek(0)
        out, err = so.read(), se.read()
    user_s = round(ru.ru_utime, 3) if ru is not None else 0.0
    sys_s = round(ru.ru_stime, 3) if ru is not None else 0.0
    tb["rc"] = rc
    tb["ms"] = ms
    tb["user_s"] = user_s
    tb["sys_s"] = sys_s
    if rc is None:
        tb["verdict"] = "timeout"
    else:
        j = rb.first_json(out)
        if j and isinstance(j, dict):
            tb["verdict"] = rb.VERDICT_MAP.get(j.get("status", ""), j.get("status", "unknown"))
            tb["name"] = j.get("name") or j.get("invariant") or ""
            tb["distinct"] = j.get("distinct")
            tb["generated"] = j.get("generated")
            if tb["verdict"] == "error":
                msg = j.get("message", "")
                tb["error"] = msg[:220]
                tb["key"] = rb.norm_err(msg)
        elif rc == 0:
            tb["verdict"] = "no-output"
            tb["error"] = "exited 0 without JSON output"
            tb["key"] = "no-output"
        else:
            tb["verdict"] = "error"
            msg = err.strip() or out.strip() or ""
            tb["error"] = msg.splitlines()[0][:220] if msg else ""
            tb["key"] = rb.norm_err(msg)
    return tb, user_s, sys_s, ms


def run_case(bin_path, case, timeout, use_es, max_states, oracle_cache, oracle_sink, oracle_tag):
    out = {"source": case["source"], "cfg": case["cfg"], "spec": case["spec"]}
    tb, _, _, _ = run_tla_blood(bin_path, case, timeout, max_states)
    out["tb"] = tb
    if use_es:
        key = (case["spec"], case["cfg"], timeout, max_states, oracle_tag) \
            if oracle_cache is not None else None
        if key is not None and key in oracle_cache:
            out["es"] = dict(oracle_cache[key])
        else:
            if case["spec"]:
                es = rb.run_oracle(BENCH / case["spec"], BENCH / case["cfg"], timeout)
            else:
                es = {"rc": None, "ms": 0, "verdict": "no-spec"}
            if key is not None:
                oracle_cache[key] = es
                if oracle_sink is not None:
                    oracle_sink(key, es)
            out["es"] = es
    return out


def fmt_val(v, name="", distinct=None, generated=None):
    s = v or "-"
    if name:
        s += "/" + str(name)
    if distinct is not None:
        s += f" d={distinct}"
    if generated is not None:
        s += f" g={generated}"
    return s


def print_table(results):
    print(f"{'cfg':<62} {'verdict':<22} {'user_s':>7} {'wall_ms':>7}  "
          f"{'oracle':<20} {'cmp'}")
    for r in results:
        cfg = r["cfg"]
        if cfg.startswith("corpus/"):
            cfg = cfg[len("corpus/"):]
        if len(cfg) > 60:
            cfg = "…" + cfg[-59:]
        tb = r["tb"]
        tbv = fmt_val(tb.get("verdict"), tb.get("name", ""),
                      tb.get("distinct"), tb.get("generated"))
        es = r.get("es") or {}
        esv = fmt_val(es.get("verdict"), es.get("name", ""), es.get("distinct"))
        print(f"{cfg:<62} {tbv:<22} {tb.get('user_s', 0):>7.2f} {tb.get('ms', 0):>7}  "
              f"{esv:<20} {r.get('_cmp', 'n/a')}")


def main():
    ap = argparse.ArgumentParser(description=__doc__.splitlines()[0])
    ap.add_argument("ids", nargs="*", help="config ids (see module docstring)")
    ap.add_argument("--ids-file", action="append", default=[],
                    help="file of config ids, one per line (repeatable)")
    ap.add_argument("--bin", default="./tla-blood")
    ap.add_argument("--timeout", type=float, default=30,
                    help="per-config wall timeout in seconds (default 30)")
    ap.add_argument("--max-states", type=int, default=100000)
    ap.add_argument("--workers", type=int, default=1,
                    help="parallel workers (default 1: trustworthy timings)")
    ap.add_argument("--allow-many-workers", action="store_true",
                    help="allow --workers above 4")
    ap.add_argument("--no-everystate", action="store_true")
    ap.add_argument("--oracle-cache", default=str(BENCH / ".oracle-cache.jsonl"),
                    help="jsonl cache of everystate oracle results ('' disables)")
    ap.add_argument("--corpus", default=str(BENCH / "corpus"))
    ap.add_argument("--out", default=os.path.expanduser("~/.capy/work/hot/hot"),
                    help="output base; writes <out>.json and <out>.partial.jsonl")
    ap.add_argument("--resume", action="store_true",
                    help="skip configurations already present in <out>.partial.jsonl")
    args = ap.parse_args()
    if args.workers > 4 and not args.allow_many_workers:
        print(f"warning: --workers {args.workers} exceeds the shared-device cap of 4; using 4",
              file=sys.stderr)
        args.workers = 4
    ids = read_ids(args.ids_file, args.ids)
    if not ids:
        ap.error("no config ids given (pass ids or --ids-file)")
    cases, missing, ambiguous = resolve_cases(ids, args.corpus)
    if missing:
        print(f"error: {len(missing)} config id(s) not found in corpus: "
              + ", ".join(missing[:10]), file=sys.stderr)
    for raw, hits in ambiguous:
        print(f"error: config id {raw!r} is ambiguous: " + ", ".join(hits[:5]),
              file=sys.stderr)
    if missing or ambiguous:
        sys.exit(2)
    out = args.out
    base = out[:-5] if out.endswith(".json") else out
    outjson = Path(base + ".json")
    partial = Path(base + ".partial.jsonl")
    outjson.parent.mkdir(parents=True, exist_ok=True)
    load_start = round(loadavg1(), 2)
    es_path = shutil.which("everystate")
    use_es = not args.no_everystate and es_path is not None
    if not args.no_everystate and es_path is None:
        print("warning: everystate is not on PATH; running without the oracle. Find it "
              "(ls ~/.capy/work/bin) and put its directory on PATH first.", file=sys.stderr)
    bin_path = str(Path(args.bin).resolve())
    meta = rb.run_meta(bin_path, args.timeout, args.max_states, use_es)
    oracle_tag = None
    oracle_cache = None
    oracle_sink = None
    cache_lock = threading.Lock()
    cache_stats = {"hit": 0, "miss": 0}
    if use_es and args.oracle_cache:
        esbin = shutil.which("everystate") or "everystate"
        try:
            st = os.stat(os.path.realpath(esbin))
            oracle_tag = f"{st.st_size}:{st.st_mtime_ns}"
        except OSError:
            oracle_tag = esbin
        oracle_cache = rb.load_oracle_cache(args.oracle_cache, oracle_tag)
        cache_file = Path(args.oracle_cache)
        cache_file.parent.mkdir(parents=True, exist_ok=True)

        def oracle_sink(key, es):
            with cache_lock:
                rb.append_oracle_record(cache_file, key, es)
    done = {}
    if args.resume and partial.exists():
        for line in partial.read_text().splitlines():
            try:
                rec = json.loads(line)
                if rec.get("_run") != meta:
                    continue
                done[(rec.get("spec"), rec.get("cfg"))] = rec
            except Exception:
                pass
    case_keys = {(c.get("spec"), c.get("cfg")) for c in cases}
    done = {k: v for k, v in done.items() if k in case_keys}
    todo = [c for c in cases if (c.get("spec"), c.get("cfg")) not in done]
    print(f"{len(cases)} configs, {len(done)} resumed, {len(todo)} to run, "
          f"timeout={args.timeout:g}s, everystate={'on' if use_es else 'off'}, "
          f"oracle cache {len(oracle_cache or {})} entries, load {load_start:.2f}",
          file=sys.stderr)
    results = list(done.values())
    write_lock = threading.Lock()
    t0 = time.time()
    with open(partial, "a" if args.resume else "w") as pf:
        def work(c):
            if oracle_cache is not None and c["spec"]:
                k = (c["spec"], c["cfg"], args.timeout, args.max_states, oracle_tag)
                with cache_lock:
                    if k in oracle_cache:
                        cache_stats["hit"] += 1
                    else:
                        cache_stats["miss"] += 1
            r = run_case(bin_path, c, args.timeout, use_es, args.max_states,
                         oracle_cache, oracle_sink, oracle_tag)
            r["_run"] = meta
            if use_es:
                r["_cmp"] = rb.compare(r)
            with write_lock:
                pf.write(json.dumps(r) + "\n")
                pf.flush()
            return r
        if args.workers <= 1:
            for c in todo:
                results.append(work(c))
        else:
            with ThreadPoolExecutor(max_workers=args.workers) as ex:
                for r in ex.map(work, todo):
                    results.append(r)
    order = {c["cfg"]: i for i, c in enumerate(cases)}
    results.sort(key=lambda r: order.get(r["cfg"], 1 << 30))
    for r in results:
        if use_es:
            r["_cmp"] = rb.compare(r)
    if oracle_cache is not None:
        print(f"oracle cache: {cache_stats['hit']} hits, {cache_stats['miss']} fresh runs "
              f"({args.oracle_cache})", file=sys.stderr)
    elapsed_s = round(time.time() - t0, 1)
    load_end = round(loadavg1(), 2)
    rb.atomic_write_text(outjson, json.dumps({
        "elapsed_s": elapsed_s,
        "everystate": use_es,
        "load_start": load_start,
        "load_end": load_end,
        "results": results,
    }, indent=1))
    print_table(results)
    total_user = sum(r["tb"].get("user_s", 0.0) for r in results)
    matched = sum(1 for r in results if r.get("_cmp") == "match")
    valid = sum(1 for r in results if (r.get("es") or {}).get("verdict") in ("ok", "violated"))
    timeouts = sum(1 for r in results if r["tb"].get("verdict") == "timeout")
    print(f"\n{len(results)} configs, {timeouts} timeout, {total_user:.2f}s user CPU, "
          f"elapsed {elapsed_s}s, load {load_start:.2f}->{load_end:.2f}")
    if use_es:
        print(f"oracle: {matched}/{valid} exact match on oracle-valid configs")
    print(f"wrote {outjson}")


if __name__ == "__main__":
    main()
