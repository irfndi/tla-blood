#!/usr/bin/env python3
"""Fetch and vendor the TLA+ benchmark corpus under tools/bench/corpus/.

Every source repo is cloned at head, pinned by commit SHA in
tools/bench/corpus/manifest.json, and only its .tla/.cfg specs plus LICENSE are
copied. Re-run to refresh; the runner (run_bench.py) reads the manifest.

Usage: python3 tools/bench/fetch_corpus.py [--work /tmp/tla-bench-clone]
"""
import argparse, json, os, shutil, subprocess, sys
from pathlib import Path

BENCH = Path(__file__).resolve().parent
CORPUS = BENCH / "corpus"
MANIFEST = CORPUS / "manifest.json"

# (name, repo, paths to vendor, license note)
SOURCES = [
    ("everystate", "mattzcarey/everystate", ["examples", "lib", "test"], "MIT"),
    ("tla-ts", "aidenybai/tla-ts",
     ["packages/tla-ts/tests/fixtures", "packages/tla-ts/benchmarks",
      "packages/conformance/test/tlc/config/embedded"], "MIT"),
    ("tlaplus-examples", "tlaplus/Examples", ["specifications"], "MIT"),
    ("tlaplus", "tlaplus/tlaplus",
     ["tlatools/org.lamport.tlatools/test-model",
      "tlatools/org.lamport.tlatools/spec",
      "general/tests"], "MIT"),
    ("workspace-prism-liquidity-agent", "irfndi/prism-liquidity-agent", ["."], "see LICENSE"),
    ("workspace-aetherdex", "irfndi/AetherDEX", ["."], "see LICENSE"),
    ("workspace-perpflip", "irfndi/perpflip", ["."], "see LICENSE"),
    ("workspace-nexus-arc", "irfndi/nexus-arc", ["."], "see LICENSE"),
    ("workspace-open-polymarket", "irfndi/open-polymarket", ["."], "see LICENSE"),
    ("workspace-goflux", "irfndi/goflux", ["."], "see LICENSE"),
    ("workspace-beam-clmm", "irfndi/beam-clmm", ["."], "see LICENSE"),
    ("workspace-meets-match", "irfndi/meets-match", ["."], "see LICENSE"),
    ("community-tlaplus-communitymodules", "tlaplus/CommunityModules", ["tests", "modules"], "MIT"),
    ("community-kafka-tlaplus", "Vanlightly/kafka-tlaplus", ["."], "MIT"),
    ("community-tlaplus-specs", "mryndzionek/tlaplus_specs", ["."], "MIT"),
    ("community-fpaxos-tlaplus", "fpaxos/fpaxos-tlaplus", ["."], "MIT"),
    ("community-raft-tla", "ongardie/raft.tla", ["."], "MIT"),
    ("community-azure-cosmos-tla", "Azure/azure-cosmos-tla", ["."], "MIT"),
    # GitHub-wide expansion (2026-12-24): diverse protocols, PlusCal, std
    # modules, conformance/regression suites and another model checker corpus.
    ("community-ewd998", "tlaplus-workshops/ewd998", ["."], "MIT"),
    ("community-blockingqueue", "lemmy/BlockingQueue", ["."], "MIT"),
    ("community-raft-tlaplus", "Vanlightly/raft-tlaplus", ["."], "MIT"),
    ("community-bookkeeper-tlaplus", "Vanlightly/bookkeeper-tlaplus", ["."], "MIT"),
    ("community-vsr-tlaplus", "Vanlightly/vsr-tlaplus", ["."], "MIT"),
    ("community-s3-wal-tlaplus", "Vanlightly/s3-wal-collection", ["."], "MIT"),
    ("community-table-formats-tlaplus", "Vanlightly/table-formats-tlaplus", ["."], "MIT"),
    ("community-linux-formal", "brauner/linux-formal", ["."], "MPL-2.0"),
    ("community-irontla", "miolini/irontla", ["."], "BSD-2-Clause"),
    ("community-fuzztla", "tlaplus/fuzztla", ["."], "Apache-2.0"),
    ("community-tlx", "tlaplus-x/tlx", ["."], "MIT"),
    ("community-tezedge", "tezedge/tezedge-specification", ["."], "MIT"),
    ("community-tidb-tlaplus", "pingcap/tla-plus", ["."], "Apache-2.0"),
    ("community-pragmatic-formal", "ElliotSwart/pragmaticformalmodeling", ["."], "MIT"),
    ("community-jolt-tla", "CharlesHoskinson/jolt-tla", ["."], "Apache-2.0"),
    ("community-ceph-consensus", "afonsonf/ceph-consensus-spec", ["."], "MIT"),
    ("community-radix-tree", "mitchellh/tlaplus-radix-tree", ["."], "MIT"),
    ("community-mongodb-tla", "muratdem/MDBTLA", ["."], "MIT"),
    ("community-paxos-simple", "nano-o/PaxosMadeSimple", ["."], "MIT"),
]

# tla-ts conformance generated snippets: deterministic sample of 20 per
# category (54k files upstream; the sample keeps parser coverage measurable
# without vendoring 100 MB of one-line expressions).
TS_GENERATED = "tla-ts/packages/conformance/test/tlc/generated"
TS_GENERATED_PER_CATEGORY = 20


def run(cmd, cwd=None):
    return subprocess.run(cmd, cwd=cwd, check=True, text=True, capture_output=True).stdout


def copy_specs(src_root: Path, dst_root: Path, subs):
    count = 0
    for sub in subs:
        base = src_root / sub
        if not base.exists():
            continue
        if base.is_file():
            files = [base]
        else:
            files = [p for p in base.rglob("*") if p.is_file() and
                     (p.suffix in (".tla", ".cfg") or p.name.upper().startswith("LICENSE"))]
        for p in files:
            rel = p.relative_to(src_root)
            # keep workspace repos compact: only spec/cfg paths plus LICENSE
            out = dst_root / rel
            out.parent.mkdir(parents=True, exist_ok=True)
            shutil.copy2(p, out)
            if p.suffix in (".tla", ".cfg"):
                count += 1
    return count


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--work", default="/tmp/tla-bench-clone")
    args = ap.parse_args()
    work = Path(args.work)
    work.mkdir(parents=True, exist_ok=True)
    if CORPUS.exists():
        shutil.rmtree(CORPUS)
    CORPUS.mkdir(parents=True)
    entries = []
    for name, repo, subs, lic in SOURCES:
        clone = work / name
        if not clone.exists():
            print(f"cloning {repo}...", file=sys.stderr)
            run(["git", "clone", "--depth", "1", "-q", f"https://github.com/{repo}", str(clone)])
        commit = run(["git", "rev-parse", "HEAD"], cwd=clone).strip()
        # workspace repos at 145 MB: checkout only spec paths
        if name == "workspace-meets-match":
            run(["git", "sparse-checkout", "set", "--no-cone", "*.tla", "*.cfg", "LICENSE*"], cwd=clone)
        dst = CORPUS / name
        copied = copy_specs(clone, dst, subs)
        entries.append({"name": name, "repo": repo, "commit": commit,
                        "license": lic, "paths": subs, "files": copied})
        print(f"{name}: {copied} files @ {commit[:10]}", file=sys.stderr)

    # tla-ts generated conformance snippets, sampled deterministically
    ts_clone = work / "tla-ts"
    gen_src = ts_clone / TS_GENERATED
    gen_dst = CORPUS / "tla-ts-generated"
    n = 0
    if gen_src.exists():
        for cat in sorted(p for p in gen_src.iterdir() if p.is_dir()):
            files = sorted(cat.rglob("*.tla"))[:TS_GENERATED_PER_CATEGORY]
            for f in files:
                out = gen_dst / cat.name.replace("_", "-") / f.name
                out.parent.mkdir(parents=True, exist_ok=True)
                shutil.copy2(f, out)
                n += 1
        entries.append({"name": "tla-ts-generated", "repo": "aidenybai/tla-ts",
                        "commit": run(["git", "rev-parse", "HEAD"], cwd=ts_clone).strip(),
                        "license": "MIT", "paths": [TS_GENERATED + " (sampled)"],
                        "files": n, "note": f"first {TS_GENERATED_PER_CATEGORY} files per category"})
        print(f"tla-ts-generated: {n} sampled files", file=sys.stderr)

    MANIFEST.write_text(json.dumps({
        "generated_by": "tools/bench/fetch_corpus.py",
        "provenance": "Each source was cloned from GitHub and pinned by commit; only .tla/.cfg files and LICENSE notices were copied. No source was modified.",
        "sources": entries,
    }, indent=2) + "\n")
    print(f"wrote {MANIFEST}")


if __name__ == "__main__":
    main()
