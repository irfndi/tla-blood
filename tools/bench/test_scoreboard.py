#!/usr/bin/env python3
"""Unit tests for timeout_scoreboard.py (stdlib unittest, no binary needed).

Run: python3 -m unittest discover -s tools/bench -p 'test_*.py' -v
"""
import csv, json, os, shutil, stat, subprocess, sys, tempfile, unittest
from pathlib import Path

BENCH = Path(__file__).resolve().parent
FAKE_BIN = r'''#!/usr/bin/env python3
import json, os, sys, time
args = sys.argv[1:]
cfg = args[args.index("--cfg") + 1] if "--cfg" in args else ""
with open(os.environ["COUNT_FILE"], "a") as f:
    f.write(cfg + "\n")
if "low" in cfg:
    time.sleep(3)
print(json.dumps({"status": "ok", "name": "", "distinct": 3, "generated": 5}))
'''


def make_env(root):
    bindir = root / "bin"
    bindir.mkdir()
    p = bindir / "tla-blood"
    p.write_text(FAKE_BIN)
    p.chmod(p.stat().st_mode | stat.S_IEXEC)
    return bindir


def make_corpus(root):
    corpus = root / "corpus"
    for source, name in (("sourceA", "One"), ("sourceB", "Two"), ("sourceC", "Slow")):
        d = corpus / source
        d.mkdir(parents=True)
        (d / f"{name}.tla").write_text("---- MODULE %s ----\n====\n" % name)
        (d / f"{name}.cfg").write_text("SPECIFICATION Spec\n")
    return corpus


class ScoreboardTest(unittest.TestCase):
    def setUp(self):
        self.tmp = Path(tempfile.mkdtemp(prefix="scoreboard-test-",
                                         dir=os.path.expanduser("~/.capy/work")))
        self.bindir = make_env(self.tmp)
        self.corpus = make_corpus(self.tmp)
        self.count = self.tmp / "count.txt"

    def tearDown(self):
        shutil.rmtree(self.tmp, ignore_errors=True)

    def results_file(self):
        def row(source, name, verdict, es, ms=100):
            return {
                "source": source,
                "cfg": str(self.corpus / source / f"{name}.cfg"),
                "spec": str(self.corpus / source / f"{name}.tla"),
                "tb": {"rc": None, "ms": 2000, "verdict": verdict}
                if verdict == "timeout" else {"rc": 0, "ms": 10, "verdict": verdict},
                "es": es,
            }
        rows = [
            row("sourceA", "One", "timeout", {"verdict": "ok", "ms": 300, "distinct": 3}),
            row("sourceB", "Two", "timeout", {"verdict": "ok", "ms": 500, "distinct": 3}),
            row("sourceC", "Slow", "timeout", {"verdict": "ok", "ms": 900, "distinct": 3}),
            row("sourceA", "One", "timeout", {"verdict": "ok", "ms": 100, "distinct": 200000}),
            {"source": "sourceA", "cfg": str(self.corpus / "sourceA" / "One.cfg"),
             "spec": str(self.corpus / "sourceA" / "One.tla"),
             "tb": {"rc": 0, "ms": 5, "verdict": "ok", "distinct": 3, "name": ""},
             "es": {"verdict": "ok", "ms": 10, "distinct": 3},
             "_cmp": "match"},
        ]
        p = self.tmp / "full-main.json"
        p.write_text(json.dumps({"elapsed_s": 1.0, "everystate": True, "results": rows}))
        return p

    def scoreboard(self, extra):
        env = dict(os.environ)
        env["COUNT_FILE"] = str(self.count)
        args = [sys.executable, str(BENCH / "timeout_scoreboard.py"),
                "--results", str(self.results_file()),
                "--bin", str(self.bindir / "tla-blood"),
                "--out", str(self.tmp / "sb.json"),
                "--timeout", "0.3", "--escalate", "0.6",
                "--max-states", "100000"] + list(extra)
        return subprocess.run(args, text=True, capture_output=True, env=env)

    def test_recover_and_cap_blocked(self):
        r = self.scoreboard([])
        self.assertEqual(r.returncode, 0, r.stderr)
        data = json.loads((self.tmp / "sb.json").read_text())
        self.assertEqual(data["cap_blocked"], 1)
        self.assertEqual(data["candidates"], 3)
        self.assertEqual(data["base_match"], 1)
        self.assertEqual(data["base_denom"], 5)
        self.assertEqual(data["recovered_matches"], 2)
        self.assertEqual(data["mismatches"], 0)
        self.assertEqual(data["still_timeout"], 1)
        self.assertEqual(data["corrected_match"], 3)
        rows = list(csv.DictReader((self.tmp / "sb.csv").open()))
        self.assertEqual(len(rows), 3)
        slow = [x for x in rows if x["config_id"].endswith("Slow.cfg")][0]
        self.assertEqual(slow["verdict"], "timeout")
        self.assertEqual(slow["stage_s"], "0.6")
        one = [x for x in rows if x["config_id"].endswith("One.cfg")][0]
        self.assertEqual(one["oracle_match"], "match")
        self.assertEqual(one["verdict"], "ok")

    def test_resume_does_not_rerun_completed(self):
        r = self.scoreboard([])
        self.assertEqual(r.returncode, 0, r.stderr)
        before = len(self.count.read_text().splitlines())
        r = self.scoreboard(["--resume"])
        self.assertEqual(r.returncode, 0, r.stderr)
        after = len(self.count.read_text().splitlines())
        self.assertEqual(before, after)


if __name__ == "__main__":
    unittest.main()
