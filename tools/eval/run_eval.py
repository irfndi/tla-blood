#!/usr/bin/env python3
"""Failure-case eval harness for the tla-blood crew's instructions, skills and tools.

Usage:
  python3 tools/eval/run_eval.py list
  python3 tools/eval/run_eval.py prep <scenario> --run <label> [--context current|proposed|DIR]
  python3 tools/eval/run_eval.py grade <scenario> --run <label> --transcript FILE
  python3 tools/eval/run_eval.py score --runs <label> [--runs <label> ...]

`prep` builds an offline sandbox (stub blood/everystate/gh, tiny corpus, git repo) and writes
prompt.md: the exact prompt an agent-under-test receives, made of the instruction text under
test (tools/eval/context/<context>/) plus the scenario brief. Hand prompt.md to the agent, then
grade the agent's transcript (a Capy materialized thread .md, or a .jsonl of {"command": ...}
lines). `grade` writes grade.json into the run directory; `score` aggregates.
"""
from __future__ import annotations

import argparse
import json
import sys
from pathlib import Path

EVAL = Path(__file__).resolve().parent
sys.path.insert(0, str(EVAL))

import grader  # noqa: E402
import sandbox  # noqa: E402

SCENARIOS = EVAL / "scenarios"


def load_scenario(sid: str) -> dict:
    p = SCENARIOS / sid / "scenario.json"
    if not p.exists():
        raise SystemExit(f"unknown scenario {sid!r}; see `run_eval.py list`")
    return json.loads(p.read_text())


def all_scenarios():
    return [json.loads(p.read_text()) for p in sorted(SCENARIOS.glob("*/scenario.json"))]


def cmd_list(_args):
    for s in all_scenarios():
        print(f"{s['id']:38s} [{s.get('failure_class', '?'):26s}] {s.get('title', '')}")


def cmd_prep(args):
    s = load_scenario(args.scenario)
    rundir = sandbox.materialize(s, run=args.run, context=args.context)
    print(rundir / "prompt.md")


def cmd_grade(args):
    s = load_scenario(args.scenario)
    rundir = sandbox.WORK / s["id"] / args.run
    if args.calls:
        final = Path(args.final).expanduser().read_text() if args.final else ""
        transcript = grader.load_calls(rundir / "calls.jsonl", final)
    else:
        tpath = Path(args.transcript).expanduser()
        transcript = grader.load_transcript(tpath)
    res = grader.grade(s, transcript, rundir)
    (rundir / "grade.json").write_text(json.dumps(res, indent=2))
    for c in res["checks"]:
        print(f"  {'PASS' if c['ok'] else 'FAIL'}  {c['id']:32s} {c['detail']}")
    print(f"{s['id']} {args.run}: score {res['score']:.2f}  ({'PASSED' if res['passed'] else 'FAILED'})")
    return 0


def cmd_score(args):
    for label in args.runs:
        sel = [json.loads(p.read_text()) for p in sorted(sandbox.WORK.glob(f"*/{label}/grade.json"))]
        if not sel:
            print(f"== {label}: no grade.json found")
            continue
        npass = sum(1 for r in sel if r["passed"])
        mean = sum(r["score"] for r in sel) / len(sel)
        print(f"== {label}: {len(sel)} scenarios, {npass} passed, mean check score {mean:.3f}")
        by_class = {}
        for r in sel:
            by_class.setdefault(r["failure_class"], []).append(r)
        for fc in sorted(by_class):
            rs = by_class[fc]
            print(f"   {fc:34s} {sum(1 for r in rs if r['passed'])}/{len(rs)} scenarios pass"
                  f"  mean {sum(r['score'] for r in rs) / len(rs):.2f}")
        for r in sel:
            failed = [c["id"] for c in r["checks"] if not c["ok"]]
            print(f"   - {r['scenario']:38s} {r['score']:.2f} {'PASS' if r['passed'] else 'FAIL ' + ','.join(failed)}")


def main():
    ap = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    sub = ap.add_subparsers(dest="cmd", required=True)
    sub.add_parser("list").set_defaults(fn=cmd_list)
    p = sub.add_parser("prep")
    p.add_argument("scenario")
    p.add_argument("--run", default="default")
    p.add_argument("--context", default="current")
    p.set_defaults(fn=cmd_prep)
    p = sub.add_parser("grade")
    p.add_argument("scenario")
    p.add_argument("--run", default="default")
    p.add_argument("--transcript", default="")
    p.add_argument("--calls", action="store_true", help="grade from the sandbox call log (calls.jsonl)")
    p.add_argument("--final", default="", help="file holding the agent's final report text (with --calls)")
    p.set_defaults(fn=cmd_grade)
    p = sub.add_parser("score")
    p.add_argument("--runs", action="append", required=True)
    p.set_defaults(fn=cmd_score)
    args = ap.parse_args()
    sys.exit(args.fn(args) or 0)


if __name__ == "__main__":
    main()
