#!/usr/bin/env python3
"""Unit tests for run_bench.py load safety and schema compatibility.

Run: python3 -m unittest discover -s tools/bench -p 'test_*.py' -v
"""
import json, os, shutil, stat, subprocess, sys, tempfile, unittest
from pathlib import Path

BENCH = Path(__file__).resolve().parent
FAKE_BIN = r'''#!/usr/bin/env python3
import json, os, sys, time
args = sys.argv[1:]
cfg = args[args.index("--cfg") + 1] if "--cfg" in args else ""
with open(os.environ["COUNT_FILE"], "a") as f:
    f.write(cfg + "\n")
if "low" in cfg:
    time.sleep(5)
print(json.dumps({"status": "ok", "name": "", "distinct": 3, "generated": 5}))
'''
FAKE_ORACLE = r'''#!/usr/bin/env python3
import json, sys
print(json.dumps({"status": "ok", "name": "", "distinct": 3}))
'''


def make_env(root):
    bindir = root / "bin"
    bindir.mkdir()
    for name, body in (("tla-blood", FAKE_BIN), ("everystate", FAKE_ORACLE)):
        p = bindir / name
        p.write_text(body)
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


def run_tool(args, env_extra=None, cwd=None):
    env = dict(os.environ)
    env.update(env_extra or {})
    return subprocess.run([sys.executable] + [str(a) for a in args], text=True,
                          capture_output=True, env=env, cwd=str(cwd or BENCH))


class RunBenchLoadTest(unittest.TestCase):
    def setUp(self):
        self.tmp = Path(tempfile.mkdtemp(prefix="bench-test-", dir=os.path.expanduser("~/.capy/work")))
        self.bindir = make_env(self.tmp)
        self.corpus = make_corpus(self.tmp)
        self.count = self.tmp / "count.txt"

    def tearDown(self):
        shutil.rmtree(self.tmp, ignore_errors=True)

    def bench(self, extra, out=None):
        env = dict(os.environ)
        env["PATH"] = str(self.bindir) + os.pathsep + env["PATH"]
        env["COUNT_FILE"] = str(self.count)
        args = [sys.executable, str(BENCH / "run_bench.py"),
                "--bin", str(self.bindir / "tla-blood"),
                "--corpus", str(self.corpus), "--out", str(out or self.tmp / "res.json"),
                "--workers", "1", "--timeout", "0.5", "--no-lock",
                "--oracle-cache", ""] + list(extra)
        return subprocess.run(args, text=True, capture_output=True, env=env)

    def test_schema_and_load_fields(self):
        r = self.bench(["--max-load", "0"])
        self.assertEqual(r.returncode, 0, r.stderr)
        data = json.loads((self.tmp / "res.json").read_text())
        self.assertTrue(set(data["results"][0]["tb"]) >= {"rc", "ms", "verdict"})
        for key in ("elapsed_s", "everystate", "load_start", "load_end", "load_peak",
                    "skipped_load", "results"):
            self.assertIn(key, data)
        self.assertEqual(data["skipped_load"], [])
        self.assertEqual(len(data["results"]), 3)
        self.assertIn("_cmp", data["results"][0])
        self.assertIn("_run", data["results"][0])
        recalc = self.bench(["--recalc"], out=self.tmp / "res.json")
        self.assertEqual(recalc.returncode, 0, recalc.stderr)
        self.assertIn("tla-blood benchmark results", (self.tmp / "res.md").read_text())

    def test_high_load_skips_then_resume_runs(self):
        if os.getloadavg()[0] <= 0.0:
            self.skipTest("load average reports 0.0")
        r = self.bench(["--max-load", "0.0001", "--load-wait", "0", "--load-retries", "1"])
        self.assertEqual(r.returncode, 0, r.stderr)
        data = json.loads((self.tmp / "res.json").read_text())
        self.assertEqual(data["results"], [])
        self.assertEqual(len(data["skipped_load"]), 3)
        self.assertIn("skipped 3", r.stderr)
        self.assertIn("Load-gated", (self.tmp / "res.md").read_text())
        r = self.bench(["--max-load", "1000000", "--resume"])
        self.assertEqual(r.returncode, 0, r.stderr)
        data = json.loads((self.tmp / "res.json").read_text())
        self.assertEqual(len(data["results"]), 3)
        self.assertEqual(data["skipped_load"], [])


if __name__ == "__main__":
    unittest.main()
