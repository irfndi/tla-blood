#!/usr/bin/env python3
"""Run the vendored TLA+ corpus through tla-blood and (optionally) everystate.

Usage:
  python3 tools/bench/run_bench.py --bin ./tla-blood [--no-everystate]
         [--timeout 5] [--workers 8] [--out tools/bench/results]

For every .cfg in tools/bench/corpus/ a spec is paired by longest sibling
stem match. Both checkers are invoked with JSON output; verdicts, invariant
names, distinct-state counts and timings are recorded, then grouped by root
cause (normalised tla-blood error) in results.md.
"""
import argparse, fcntl, json, os, re, resource, shutil, signal, subprocess, sys, tempfile, threading, time
from collections import defaultdict
from concurrent.futures import ThreadPoolExecutor
from pathlib import Path

BENCH = Path(__file__).resolve().parent
CORPUS = BENCH / "corpus"


def pair_spec(cfg: Path, tl=None):
    d = cfg.parent
    stems = cfg.stem.split(".")
    stem = cfg.stem
    if tl is None:
        tl = {p.stem: p for p in d.glob("*.tla")}
    # exact base before first dot, then longest prefix
    for cand in [".".join(stems[:i]) for i in range(len(stems), 0, -1)]:
        if cand in tl:
            return tl[cand]
    # tla-ts generated test format: <name>.cfg paired with <name>.tla; fall
    # back to a single sibling spec if unambiguous
    if len(tl) == 1:
        return next(iter(tl.values()))
    # everystate tests sometimes share one spec among several cfgs
    prefix = [s for s in tl if stem.startswith(s)]
    if prefix:
        return tl[max(prefix, key=len)]
    return None


def discover(corpus=None):
    corpus_path = Path(corpus) if corpus else CORPUS
    cases = []
    tl_by_dir = {}
    for p in corpus_path.rglob("*.tla"):
        tl_by_dir.setdefault(p.parent, {})[p.stem] = p
    base = str(BENCH) + os.sep
    corpus = str(corpus_path) + os.sep

    def rel(p):
        s = str(p)
        return s[len(base):] if s.startswith(base) else s

    for cfg in sorted(corpus_path.rglob("*.cfg")):
        cfg_s = str(cfg)
        source = cfg_s[len(corpus):].split(os.sep)[0]
        spec = pair_spec(cfg, tl_by_dir.get(cfg.parent, {}))
        cases.append({"source": source, "cfg": rel(cfg),
                      "spec": None if spec is None else rel(spec)})
    return cases


def out_base(out):
    s = str(out)
    return s[:-5] if s.endswith(".json") else s


def loadavg1():
    try:
        return os.getloadavg()[0]
    except (OSError, AttributeError):
        return 0.0


def bin_tag(path):
    p = str(Path(path).resolve())
    try:
        st = os.stat(p)
        return f"{p}:{st.st_size}:{st.st_mtime_ns}"
    except OSError:
        return p


def run_meta(bin_path, timeout, max_states, everystate):
    return {"bin": bin_tag(bin_path), "timeout": timeout,
            "max_states": max_states, "everystate": bool(everystate)}


def atomic_write_text(path, text):
    path = Path(path)
    path.parent.mkdir(parents=True, exist_ok=True)
    fd, tmp = tempfile.mkstemp(prefix=path.name + ".", suffix=".tmp", dir=str(path.parent))
    try:
        with os.fdopen(fd, "w") as f:
            f.write(text)
            f.flush()
            os.fsync(f.fileno())
        os.replace(tmp, path)
    except BaseException:
        try:
            os.unlink(tmp)
        except OSError:
            pass
        raise


def append_oracle_record(path, key, es):
    path = Path(path)
    path.parent.mkdir(parents=True, exist_ok=True)
    line = (json.dumps({"key": list(key), "es": es}) + "\n").encode()
    with open(str(path) + ".lock", "a+") as lf:
        fcntl.flock(lf, fcntl.LOCK_EX)
        try:
            fd = os.open(str(path), os.O_RDWR | os.O_CREAT, 0o644)
            try:
                size = os.lseek(fd, 0, os.SEEK_END)
                if size > 0:
                    os.lseek(fd, size - 1, os.SEEK_SET)
                    if os.read(fd, 1) != b"\n":
                        os.lseek(fd, 0, os.SEEK_SET)
                        data = os.read(fd, size)
                        cut = data.rfind(b"\n") + 1
                        os.ftruncate(fd, cut)
                os.lseek(fd, 0, os.SEEK_END)
                os.write(fd, line)
                os.fsync(fd)
            finally:
                os.close(fd)
        finally:
            fcntl.flock(lf, fcntl.LOCK_UN)


VERDICT_MAP = {
    "ok": "ok", "no_error": "ok", "success": "ok", "passed": "ok",
    "invariant": "violated", "invariant_violated": "violated",
    "action_property": "violated", "deadlock": "violated",
    "property": "violated", "temporal": "violated", "liveness": "violated",
    "action-property": "violated", "error": "error",
}


PRLIMIT = shutil.which("prlimit")


def spawn_limited(cmd, mem_mb, **kwargs):
    limit = int(mem_mb) * 1024 * 1024
    if PRLIMIT:
        # Apply RLIMIT_AS before exec. Blood reserves a 16 GiB PROT_NONE arena at
        # startup; a limit lowered after that reservation makes the kernel refuse
        # even a single page of stack growth, crashing healthy specs with SIGSEGV.
        cmd = [PRLIMIT, f"--as={limit}", "--"] + list(cmd)
        return subprocess.Popen(cmd, **kwargs)
    try:
        return subprocess.Popen(
            cmd,
            preexec_fn=lambda: resource.setrlimit(resource.RLIMIT_AS, (limit, limit)),
            **kwargs)
    except (AttributeError, OSError, ValueError, subprocess.SubprocessError):
        return subprocess.Popen(cmd, **kwargs)


def run_checker(cmd, timeout, mem_mb=1200):
    t0 = time.monotonic()
    p = spawn_limited(cmd, mem_mb, stdout=subprocess.PIPE, stderr=subprocess.PIPE, text=True,
                      start_new_session=True)
    try:
        so, se = p.communicate(timeout=timeout)
        ms = int((time.monotonic() - t0) * 1000)
        return p.returncode, so, se, ms
    except subprocess.TimeoutExpired:
        try:
            os.killpg(os.getpgid(p.pid), signal.SIGKILL)
        except Exception:
            p.kill()
        try:
            p.communicate(timeout=2)
        except Exception:
            pass
        return None, "", "", int(timeout * 1000)


def first_json(text):
    text = text.strip()
    for line in reversed(text.splitlines()):
        line = line.strip()
        if line.startswith("{"):
            try:
                return json.loads(line)
            except Exception:
                pass
    return None


def norm_err(text):
    t = text.strip().splitlines()
    line = t[0] if t else ""
    line = re.sub(r"at line \d+: ", "", line)
    line = re.sub(r"'[^']*'", "'X'", line)
    line = re.sub(r'"[^"]*"', '"X"', line)
    line = re.sub(r"\b\d+\b", "N", line)
    line = re.sub(r" at line \d+.*", "", line)
    return line[:180]


def run_case(bin_path, case, timeout, everystate, max_states=100000,
             oracle_cache=None, oracle_sink=None, oracle_tag=None):
    out = dict(case)
    if not case["spec"]:
        out["tb"] = {"verdict": "no-spec"}
        return out
    spec = BENCH / case["spec"]
    cfg = BENCH / case["cfg"]
    tb_cmd = [bin_path, str(spec), "--cfg", str(cfg), "-json"]
    if max_states:
        tb_cmd += ["--max-states", str(max_states)]
    rc, so, se, ms = run_checker(tb_cmd, timeout, 700)
    tb = {"rc": rc, "ms": ms}
    if rc is None:
        tb["verdict"] = "timeout"
    else:
        j = first_json(so)
        if j and isinstance(j, dict):
            tb["verdict"] = VERDICT_MAP.get(j.get("status", ""), j.get("status", "unknown"))
            tb["name"] = j.get("name") or j.get("invariant") or ""
            tb["distinct"] = j.get("distinct")
            tb["generated"] = j.get("generated")
            if tb["verdict"] == "error":
                msg = j.get("message", "")
                tb["error"] = msg[:220]
                tb["key"] = norm_err(msg)
        elif rc == 0:
            tb["verdict"] = "no-output"
            tb["error"] = "exited 0 without JSON output"
            tb["key"] = "no-output"
        else:
            tb["verdict"] = "error"
            msg = (se.strip() or so.strip() or "")
            tb["error"] = msg.splitlines()[0][:220] if msg else ""
            tb["key"] = norm_err(msg)
    out["tb"] = tb

    if everystate:
        key = (case["spec"], case["cfg"], timeout, max_states, oracle_tag) if oracle_cache is not None else None
        if key is not None and key in oracle_cache:
            out["es"] = dict(oracle_cache[key])
        else:
            es = run_oracle(spec, cfg, timeout)
            if key is not None:
                oracle_cache[key] = es
                if oracle_sink is not None:
                    oracle_sink(key, es)
            out["es"] = es
    return out


def run_oracle(spec, cfg, timeout):
    # everystate resolves modules in the spec's directory
    cmd = ["everystate", "-workers", "1", "-json", str(spec), "-config", str(cfg)]
    t0 = time.monotonic()
    p = spawn_limited(cmd, 2200, stdout=subprocess.PIPE, stderr=subprocess.PIPE, text=True,
                      cwd=str(spec.parent), start_new_session=True)
    try:
        eso, ese = p.communicate(timeout=timeout)
        erc = p.returncode
    except subprocess.TimeoutExpired:
        try:
            os.killpg(os.getpgid(p.pid), signal.SIGKILL)
        except Exception:
            p.kill()
        try:
            p.communicate(timeout=2)
        except Exception:
            pass
        erc, eso, ese = None, "", ""
    es = {"rc": erc, "ms": int((time.monotonic() - t0) * 1000)}
    if erc is None:
        es["verdict"] = "timeout"
    else:
        j = first_json(eso)
        if j and isinstance(j, dict):
            es["verdict"] = VERDICT_MAP.get(j.get("status", ""), j.get("status", "unknown"))
            es["name"] = j.get("name") or ""
            es["distinct"] = j.get("distinct")
        elif erc == 0:
            es["verdict"] = "no-output"
            es["error"] = "exited 0 without JSON output"
        else:
            es["verdict"] = "error"
            es["error"] = (ese.strip() or eso.strip() or "").splitlines()[0][:200] if (ese.strip() or eso.strip()) else ""
    return es


def load_oracle_cache(path, tag):
    cache = {}
    if tag is not None and path and Path(path).exists():
        for line in Path(path).read_text().splitlines():
            try:
                rec = json.loads(line)
                spec, cfg, timeout, max_states, ctag = rec["key"]
                if ctag == tag:
                    cache[(spec, cfg, timeout, max_states, ctag)] = rec["es"]
            except Exception:
                pass
    return cache


def compare(r):
    tb, es = r.get("tb"), r.get("es")
    if not es:
        return "n/a"
    if tb.get("verdict") in ("error", "no-spec", "no-output"):
        return "tb-error"
    if es.get("verdict") in ("error", "no-output"):
        return "es-error"
    if es.get("verdict") not in ("ok", "violated"):
        return "es-nonvalid"
    if tb.get("verdict") != es.get("verdict"):
        return "verdict-mismatch"
    if tb.get("verdict") == "violated" and tb.get("name") != es.get("name"):
        return "name-mismatch"
    td, ed = tb.get("distinct"), es.get("distinct")
    if tb.get("verdict") == "ok" and isinstance(td, int) and isinstance(ed, int) and td != ed:
        return "distinct-mismatch"
    return "match"


def summarize(results):
    by_source = defaultdict(lambda: {"total": 0, "pass": 0, "violated": 0, "error": 0,
                                     "timeout": 0, "match": 0, "compared": 0,
                                     "mismatch": 0, "es_only": 0})
    groups = defaultdict(lambda: {"count": 0, "repro": None, "sources": defaultdict(int)})
    for r in results:
        s = by_source[r["source"]]
        s["total"] += 1
        v = r["tb"].get("verdict")
        if v == "ok":
            s["pass"] += 1
        elif v == "violated":
            s["pass"] += 1
            s["violated"] += 1
        elif v == "timeout":
            s["timeout"] += 1
        elif v == "no-spec":
            s["error"] += 1
        else:
            s["error"] += 1
            k = r["tb"].get("key") or "unknown error"
            g = groups[k]
            g["count"] += 1
            g["sources"][r["source"]] += 1
            if g["repro"] is None:
                g["repro"] = {"spec": r["spec"], "cfg": r["cfg"], "error": r["tb"].get("error", "")}
        es = r.get("es")
        if es:
            if es.get("verdict") in ("ok", "violated"):
                s["compared"] += 1
                if r.get("_cmp") == "match":
                    s["match"] += 1
                elif r.get("_cmp") in ("verdict-mismatch", "name-mismatch", "distinct-mismatch"):
                    s["mismatch"] += 1
            elif es.get("verdict") in ("error", "no-output") and v in ("ok", "violated"):
                s["es_only"] += 1
    return by_source, groups


def render_md(results, use_es, elapsed_s, skipped_load=None):
    by_source, groups = summarize(results)
    md = []
    total = sum(s["total"] for s in by_source.values())
    passing = sum(s["pass"] for s in by_source.values())
    valid = [r for r in results if r.get("es", {}).get("verdict") in ("ok", "violated")]
    vtb = [r for r in valid if r["tb"].get("verdict") in ("ok", "violated")]
    vmatch = [r for r in valid if r.get("_cmp") == "match"]
    md.append(f"# tla-blood benchmark results\n\nRaw: {passing}/{total} cases produce ok/violated ({100*passing/max(total,1):.1f}%), elapsed {elapsed_s:.0f}s, everystate={'on' if use_es else 'off'}.")
    if use_es:
        md.append(f"Valid-input oracle (everystate returns ok/violated): {len(vtb)}/{len(valid)} produce a verdict ({100*len(vtb)/max(len(valid),1):.1f}%); exact match (verdict, invariant name, distinct count): {len(vmatch)}/{len(valid)} ({100*len(vmatch)/max(len(valid),1):.1f}%).\n")
    if skipped_load:
        md.append(f"\n**Load-gated:** {len(skipped_load)} configs were skipped because the 1-minute load average stayed above the threshold; rerun with `--resume` (or raise `--max-load`) to cover them.\n")
    md.append("| source | cases | pass | violated | error | timeout | es compared | match | mismatch | es-error (tb ok) |")
    md.append("|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|")
    for src in sorted(by_source):
        s = by_source[src]
        md.append(f"| {src} | {s['total']} | {s['pass']} | {s['violated']} | {s['error']} | {s['timeout']} | {s['compared']} | {s['match']} | {s['mismatch']} | {s['es_only']} |")
    md.append("\n## Failure groups (tla-blood errors, normalised)\n")
    md.append("| count | error | sources | minimal repro |")
    md.append("|---:|---|---|---|")
    for key, g in sorted(groups.items(), key=lambda kv: -kv[1]["count"]):
        srcs = ", ".join(f"{k}({v})" for k, v in sorted(g["sources"].items(), key=lambda x: -x[1]))
        rp = g["repro"]
        err = (rp or {}).get("error", key).replace("|", "\\|")
        md.append(f"| {g['count']} | {err} | {srcs} | `{rp['spec']}` + `{rp['cfg']}` |" if rp else f"| {g['count']} | {err} | {srcs} | |")
    mismatches = [r for r in results if r.get("_cmp") in ("verdict-mismatch", "name-mismatch", "distinct-mismatch")]
    if mismatches:
        md.append("\n## Differentials vs everystate\n")
        md.append("| cmp | source | spec | cfg | tb | es |")
        md.append("|---|---|---|---|---|---|")
        for r in mismatches[:200]:
            md.append(f"| {r['_cmp']} | {r['source']} | {Path(r['spec']).name} | {Path(r['cfg']).name} | {r['tb'].get('verdict')} {r['tb'].get('name','')} {r['tb'].get('distinct','')} | {r['es'].get('verdict')} {r['es'].get('name','')} {r['es'].get('distinct','')} |")
    return "\n".join(md) + "\n", passing, total


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--bin", default="./tla-blood")
    ap.add_argument("--no-everystate", action="store_true")
    ap.add_argument("--timeout", type=float, default=3)
    ap.add_argument("--workers", type=int, default=0,
                    help="parallel workers (0 = auto: min(4, cpus))")
    ap.add_argument("--max-states", type=int, default=100000)
    ap.add_argument("--out", default=str(BENCH / "results"))
    ap.add_argument("--source", default="")
    ap.add_argument("--resume", action="store_true")
    ap.add_argument("--shard", default="", help="k/n: run only cases where index modulo n equals k")
    ap.add_argument("--oracle-cache", default=str(BENCH / ".oracle-cache.jsonl"),
                    help="jsonl cache of everystate oracle results reused across runs ('' disables)")
    ap.add_argument("--lock", default=os.path.expanduser("~/.capy/work/bench.lock"),
                    help="wait for an exclusive flock on this file before running (serializes benches across threads); default ~/.capy/work/bench.lock")
    ap.add_argument("--no-lock", action="store_true", help="do not take the bench lock")
    ap.add_argument("--allow-many-workers", action="store_true",
                    help="allow --workers above 4 (the shared device caps at 4)")
    ap.add_argument("--cases-file", default="", help="run only the configs listed in this file, one cfg path per line (from a results.json 'cfg' value or a corpus-relative path)")
    ap.add_argument("--corpus", default=str(CORPUS), help="corpus root directory (default: tools/bench/corpus)")
    ap.add_argument("--recalc", action="store_true", help="recompute <out>.md from an existing <out>.json without running cases")
    ap.add_argument("--max-load", type=float, default=-1.0,
                    help="skip/defer a config while the 1-minute load average is above this "
                         "(default: number of CPUs; 0 disables the gate)")
    ap.add_argument("--load-wait", type=float, default=30.0,
                    help="seconds to wait for load to drop below --max-load before deferring a config (default 30)")
    ap.add_argument("--load-retries", type=int, default=2,
                    help="retry rounds for load-deferred configs before skipping them (default 2)")
    args = ap.parse_args()
    if args.workers > 4 and not args.allow_many_workers:
        print(f"warning: --workers {args.workers} exceeds the shared-device cap of 4; using 4 "
              f"(pass --allow-many-workers to override)", file=sys.stderr)
        args.workers = 4
    base = out_base(args.out)
    outjson = Path(base + ".json")
    outmd = Path(base + ".md")
    partial = Path(base + ".partial.jsonl")
    if args.recalc:
        data = json.loads(outjson.read_text())
        results = data.get("results", [])
        use_es = bool(data.get("everystate"))
        if use_es:
            for r in results:
                r["_cmp"] = compare(r)
        text, _, _ = render_md(results, use_es, data.get("elapsed_s", 0),
                               data.get("skipped_load") or [])
        atomic_write_text(outmd, text)
        print(f"recomputed {outmd} from {outjson}")
        return
    partial.parent.mkdir(parents=True, exist_ok=True)
    out_lock_fh = open(partial, "a+")
    try:
        fcntl.flock(out_lock_fh, fcntl.LOCK_EX | fcntl.LOCK_NB)
    except BlockingIOError:
        print(f"error: output {base} is already being written by another bench run "
              f"(partial {partial} is locked); wait for it or choose a different --out", file=sys.stderr)
        sys.exit(2)
    lock_fh = None
    if args.lock and not args.no_lock:
        Path(args.lock).parent.mkdir(parents=True, exist_ok=True)
        lock_fh = open(args.lock, "a+")
        try:
            fcntl.flock(lock_fh, fcntl.LOCK_EX | fcntl.LOCK_NB)
        except BlockingIOError:
            print(f"bench lock {args.lock} is held; waiting for the running bench to finish", file=sys.stderr)
            fcntl.flock(lock_fh, fcntl.LOCK_EX)
    bin_path = str(Path(args.bin).resolve())
    cases = discover(args.corpus)
    if args.source:
        cases = [c for c in cases if c["source"] == args.source]
    if args.shard:
        k, n = args.shard.split("/")
        cases = [c for i, c in enumerate(cases) if i % int(n) == int(k)]
    if args.cases_file:
        wanted = set()
        for line in Path(args.cases_file).read_text().splitlines():
            line = line.strip()
            if not line or line.startswith("#"):
                continue
            wanted.add(line)
            wanted.add("tools/bench/" + line.lstrip("./"))
            wanted.add("corpus/" + line)
        cases = [c for c in cases if c["cfg"] in wanted]
    if not cases:
        print("error: no configs found under tools/bench/corpus. In a fresh checkout symlink the "
              "shared corpus: ln -sfn ~/capy/irfndi/tla-blood/tools/bench/corpus tools/bench/corpus",
              file=sys.stderr)
        sys.exit(2)
    es_path = shutil.which("everystate")
    use_es = not args.no_everystate and es_path is not None
    if not args.no_everystate and es_path is None:
        print("warning: everystate is not on PATH; running without the oracle. Find it "
              "(ls ~/.capy/work/bin) and put its directory on PATH first.", file=sys.stderr)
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
        oracle_cache = load_oracle_cache(args.oracle_cache, oracle_tag)
        cache_file = Path(args.oracle_cache)
        cache_file.parent.mkdir(parents=True, exist_ok=True)

        def oracle_sink(key, es):
            with cache_lock:
                append_oracle_record(cache_file, key, es)
    print(f"{len(cases)} cases, everystate={'on' if use_es else 'off'}, oracle cache {len(oracle_cache or {})} entries", file=sys.stderr)
    t0 = time.time()
    meta = run_meta(bin_path, args.timeout, args.max_states, use_es)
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
    max_load = args.max_load
    if max_load < 0:
        max_load = float(os.cpu_count() or 4)
    load_start = loadavg1()
    load_peak = [load_start]
    load_lock = threading.Lock()
    load_gate_lock = threading.Lock()

    def sample_load():
        v = loadavg1()
        with load_lock:
            if v > load_peak[0]:
                load_peak[0] = v
        return v

    def load_ok():
        if max_load <= 0:
            return True
        if sample_load() <= max_load:
            return True
        with load_gate_lock:
            deadline = time.monotonic() + max(0.0, args.load_wait)
            while True:
                if sample_load() <= max_load:
                    return True
                remaining = deadline - time.monotonic()
                if remaining <= 0:
                    return False
                time.sleep(min(1.0, remaining))

    print(f"{len(done)} resumed, {len(todo)} to run, load {load_start:.2f}"
          + (f", gate {max_load:g}" if max_load > 0 else ", gate off"), file=sys.stderr)
    results = list(done.values())
    write_lock = threading.Lock()
    with open(partial, "a" if args.resume else "w") as pf:
        def work(c):
            if not load_ok():
                return None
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
                r["_cmp"] = compare(r)
            with write_lock:
                pf.write(json.dumps(r) + "\n")
                pf.flush()
            return r
        workers = args.workers or min(4, os.cpu_count() or 1)

        def run_batch(batch):
            batch_results, skipped = [], []
            if workers <= 1:
                for c in batch:
                    r = work(c)
                    if r is None:
                        skipped.append(c)
                    else:
                        batch_results.append(r)
            else:
                with ThreadPoolExecutor(max_workers=workers) as ex:
                    futs = {ex.submit(work, c): c for c in batch}
                    for fut in futs:
                        r = fut.result()
                        if r is None:
                            skipped.append(futs[fut])
                        else:
                            batch_results.append(r)
            return batch_results, skipped

        pending = todo
        for attempt in range(max(0, args.load_retries) + 1):
            if not pending:
                break
            if attempt:
                print(f"load retry {attempt}/{args.load_retries}: {len(pending)} deferred, "
                      f"1-min load {sample_load():.2f} > {max_load:g}", file=sys.stderr)
            batch_results, pending = run_batch(pending)
            results.extend(batch_results)
        skipped_load = pending
        if skipped_load:
            print(f"warning: skipped {len(skipped_load)} configs: 1-min load "
                  f"{sample_load():.2f} stayed above {max_load:g} after {args.load_retries} "
                  f"retries; rerun with --resume (or raise --max-load)", file=sys.stderr)
    if oracle_cache is not None:
        print(f"oracle cache: {cache_stats['hit']} hits, {cache_stats['miss']} fresh runs ({args.oracle_cache})", file=sys.stderr)
    for r in results:
        if use_es:
            r["_cmp"] = compare(r)
    elapsed_s = round(time.time() - t0, 1)
    load_end = sample_load()
    atomic_write_text(outjson, json.dumps({"elapsed_s": elapsed_s,
                                           "everystate": use_es,
                                           "load_start": round(load_start, 2),
                                           "load_end": round(load_end, 2),
                                           "load_peak": round(load_peak[0], 2),
                                           "max_load": max_load if max_load > 0 else 0,
                                           "skipped_load": [c["cfg"] for c in skipped_load],
                                           "results": results}, indent=1))
    text, passing, total = render_md(results, use_es, elapsed_s,
                                     [c["cfg"] for c in skipped_load])
    atomic_write_text(outmd, text)
    print(f"load: start {load_start:.2f}, end {load_end:.2f}, peak {load_peak[0]:.2f}", file=sys.stderr)
    print(f"wrote {outjson} and {outmd}; pass {passing}/{total}"
          + (f"; skipped {len(skipped_load)} load-gated" if skipped_load else ""))


if __name__ == "__main__":
    main()
