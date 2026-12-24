#!/usr/bin/env python3
"""Fetch the tla-ts bug index (https://tla-ts.com/bugs) into a local corpus.

The index lists 989 JavaScript/TypeScript bugs that tla-ts found by formal
verification. Each per-slug report carries the TypeScript model (`.tla.ts`), the
generated TLA+ module (the lines the site shows; imported library and runtime
lines are trimmed), the expected failing states and `stateCount`.

Layout written under tools/bench/corpus/tla-ts-bugs/:

  index.json            the list from https://tla-ts.com/bugs.json
  models/<slug>.ts      the report's `typescript.code`
  tla/<slug>.tla        the report's shown `tla.code` module
  manifest.json         metadata per slug + provenance
  runtime/*.tla         tla-ts ES runtime modules (vendored separately, see README)
  LICENSE.tla-ts        MIT licence of the upstream tla-ts corpus

Usage: python3 tools/bench/fetch_tla_ts_bugs.py [--workers 16] [--source-dir DIR]
"""
import argparse
import concurrent.futures
import json
import re
import urllib.request
from datetime import date
from pathlib import Path

BENCH = Path(__file__).resolve().parent
OUT = BENCH / "corpus" / "tla-ts-bugs"
INDEX_URL = "https://tla-ts.com/bugs.json"
REPORT_URL = "https://tla-ts.com/bugs/{slug}.json"
TLA_TS_REPO = "aidenybai/tla-ts"


def fetch(url, retries=3):
    last = None
    for _ in range(retries):
        try:
            req = urllib.request.Request(url, headers={"User-Agent": "tla-blood-corpus"})
            with urllib.request.urlopen(req, timeout=60) as r:
                return r.read()
        except Exception as exc:  # noqa: BLE001 - retry transient network errors
            last = exc
    raise RuntimeError(f"failed to fetch {url}: {last}")


def report_model(report):
    for section in report:
        for block in section.get("blocks", []):
            if block.get("kind") == "model":
                return block
    raise ValueError("report has no model block")


EXPORT_RE = re.compile(
    r"export\s+(?:async\s+)?(?:function|const|let)\s+([A-Za-z_$][\w$]*)"
)
BOOL_RE = re.compile(
    r"export\s+(?:function|const|let)\s+([A-Za-z_$][\w$]*)[^=]*?(?::\s*boolean|=)[^\n]*",
)
INVARIANT_RE = re.compile(r"^([A-Za-z_$][\w$]*)\s*==\s*ApplyTo\(Check3,\s*<<heap>>\)", re.M)


def guess_invariant(ts_code, tla_code):
    match = INVARIANT_RE.search(tla_code)
    if match:
        return match.group(1)
    names = EXPORT_RE.findall(ts_code)
    if not names:
        return ""
    # tla-ts treats the last exported predicate as the invariant
    bools = []
    for name in names:
        m = re.search(
            rf"export\s+(?:function|const|let)\s+{re.escape(name)}[^\n]*?(?::\s*boolean\b|=>\s*[^\n]*[<>!=]=|return\s+\w+\s*[<>!=]=)",
            ts_code,
        )
        if m:
            bools.append(name)
    return bools[-1] if bools else ""


def extract(entry, report):
    model = report_model(report)
    ts_code = model["typescript"]["code"]
    tla_code = model["tla"]["code"]
    states = model.get("search", {}).get("states", [])
    failing = next((s for s in states if s.get("isFailing")), None)
    return {
        "slug": entry["slug"],
        "project": entry.get("project", ""),
        "file": entry.get("file", ""),
        "title": entry.get("title", ""),
        "summary": entry.get("summary", ""),
        "url": entry.get("url", ""),
        "invariant": guess_invariant(ts_code, tla_code),
        "stateCount": model.get("stateCount"),
        "hiddenLines": model.get("hiddenLines"),
        "expected_verdict": "violated",
        "failing_state": failing.get("text") if failing else None,
        "failing_call": failing.get("call") if failing else None,
        "ts_code": ts_code,
        "tla_code": tla_code,
    }


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--workers", type=int, default=16)
    ap.add_argument("--source-dir", type=Path, default=None,
                    help="optional local dir of already-downloaded <slug>.json reports")
    args = ap.parse_args()

    OUT.mkdir(parents=True, exist_ok=True)
    (OUT / "models").mkdir(exist_ok=True)
    (OUT / "tla").mkdir(exist_ok=True)

    index_raw = fetch(INDEX_URL)
    index = json.loads(index_raw)
    (OUT / "index.json").write_bytes(index_raw)

    def get_report(entry):
        slug = entry["slug"]
        if args.source_dir is not None:
            path = args.source_dir / f"{slug}.json"
            if path.exists():
                return slug, json.loads(path.read_text())
        return slug, json.loads(fetch(REPORT_URL.format(slug=slug)))

    with concurrent.futures.ThreadPoolExecutor(max_workers=args.workers) as pool:
        reports = dict(pool.map(get_report, index))

    entries = []
    for entry in index:
        item = extract(entry, reports[entry["slug"]])
        (OUT / "models" / f"{item['slug']}.ts").write_text(item.pop("ts_code"))
        (OUT / "tla" / f"{item['slug']}.tla").write_text(item.pop("tla_code"))
        entries.append(item)

    manifest = {
        "generated_by": "tools/bench/fetch_tla_ts_bugs.py",
        "source": "https://tla-ts.com/bugs",
        "index_url": INDEX_URL,
        "repo": f"https://github.com/{TLA_TS_REPO}",
        "commit": "d0afb9b5e14b57030eb83c9df4fa842eb5b4f83e",
        "license": "MIT",
        "fetched": date.today().isoformat(),
        "count": len(entries),
        "note": (
            "The published `tla.code` is the module slice the site shows: it omits "
            "the tla-ts ES runtime and the imported library code (see hiddenLines). "
            "Use the report's TypeScript model to compile the full module with tla-ts."
        ),
        "entries": entries,
    }
    (OUT / "manifest.json").write_text(json.dumps(manifest, indent=1) + "\n")
    print(f"wrote {len(entries)} tla-ts bug models to {OUT}")


if __name__ == "__main__":
    main()
