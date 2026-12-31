#!/usr/bin/env python3
"""Unit tests for hot.py and slowest.py (stdlib unittest, no binary needed).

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


class HotRunnerTest(unittest.TestCase):
    def setUp(self):
        self.tmp = Path(tempfile.mkdtemp(prefix="hot-test-", dir=os.path.expanduser("~/.capy/work")))
        self.bindir = make_env(self.tmp)
        self.corpus = make_corpus(self.tmp)
        self.count = self.tmp / "count.txt"

    def tearDown(self):
        shutil.rmtree(self.tmp, ignore_errors=True)

    def hot(self, extra, ids=(), env_extra=None):
        env = {"PATH": str(self.bindir) + os.pathsep + os.environ["PATH"],
               "COUNT_FILE": str(self.count)}
        env.update(env_extra or {})
        args = [BENCH / "hot.py", "--bin", self.bindir / "tla-blood",
                "--corpus", self.corpus, "--oracle-cache", "",
                "--out", self.tmp / "hot.json", "--timeout", "0.5"] + list(ids) + list(extra)
        r = run_tool(args, env_extra=env)
        return r

    def test_config_id_forms_and_report(self):
        ids_file = self.tmp / "ids.txt"
        ids_file.write_text("# comment\nsourceA/One.cfg\nsourceB/Two.cfg\n")
        r = self.hot(["--ids-file", ids_file])
        self.assertEqual(r.returncode, 0, r.stderr)
        data = json.loads((self.tmp / "hot.json").read_text())
        self.assertTrue(data["everystate"])
        self.assertEqual(len(data["results"]), 2)
        self.assertIn("load_start", data)
        self.assertIn("load_end", data)
        one = data["results"][0]
        self.assertEqual(Path(one["cfg"]).name, "One.cfg")
        self.assertEqual(one["tb"]["verdict"], "ok")
        self.assertEqual(one["tb"]["distinct"], 3)
        self.assertEqual(one["tb"]["generated"], 5)
        self.assertGreater(one["tb"]["user_s"], 0.0)
        self.assertEqual(one["es"]["verdict"], "ok")
        self.assertEqual(one["_cmp"], "match")
        self.assertIn("One.cfg", r.stdout)
        self.assertIn("match", r.stdout)

    def test_suffix_id_and_timeout(self):
        r = self.hot([], ids=["Slow.cfg"])
        self.assertEqual(r.returncode, 0, r.stderr)
        data = json.loads((self.tmp / "hot.json").read_text())
        self.assertEqual(len(data["results"]), 1)
        self.assertEqual(data["results"][0]["tb"]["verdict"], "timeout")
        self.assertEqual(data["results"][0]["_cmp"], "verdict-mismatch")
        self.assertGreater(data["results"][0]["tb"]["user_s"], 0.0)

    def test_unknown_id_fails(self):
        r = self.hot([], ids=["NoSuch.cfg"])
        self.assertEqual(r.returncode, 2)
        self.assertIn("not found", r.stderr)

    def test_resume_skips_completed(self):
        ids_file = self.tmp / "ids.txt"
        ids_file.write_text("sourceA/One.cfg\n")
        r = self.hot(["--ids-file", ids_file])
        self.assertEqual(r.returncode, 0, r.stderr)
        with self.count.open() as f:
            self.assertEqual(len(f.readlines()), 1)
        ids_file.write_text("sourceA/One.cfg\nsourceB/Two.cfg\n")
        r = self.hot(["--ids-file", ids_file, "--resume"])
        self.assertEqual(r.returncode, 0, r.stderr)
        with self.count.open() as f:
            lines = f.readlines()
        self.assertEqual(len(lines), 2)
        self.assertTrue(lines[1].strip().endswith("Two.cfg"))
        data = json.loads((self.tmp / "hot.json").read_text())
        self.assertEqual(len(data["results"]), 2)


class SlowestTest(unittest.TestCase):
    def setUp(self):
        self.tmp = Path(tempfile.mkdtemp(prefix="slowest-test-", dir=os.path.expanduser("~/.capy/work")))

    def tearDown(self):
        shutil.rmtree(self.tmp, ignore_errors=True)

    def write_results(self):
        rows = [
            {"source": "s", "cfg": "corpus/s/A.cfg", "spec": "corpus/s/A.tla",
             "tb": {"rc": None, "ms": 2000, "verdict": "timeout"},
             "es": {"rc": 0, "ms": 900, "verdict": "ok", "distinct": 100}},
            {"source": "s", "cfg": "corpus/s/B.cfg", "spec": "corpus/s/B.tla",
             "tb": {"rc": None, "ms": 2000, "verdict": "timeout"},
             "es": {"rc": 0, "ms": 5000, "verdict": "ok", "distinct": 50}},
            {"source": "s", "cfg": "corpus/s/C.cfg", "spec": "corpus/s/C.tla",
             "tb": {"rc": None, "ms": 2000, "verdict": "timeout"},
             "es": {"rc": None, "ms": 2000, "verdict": "timeout"}},
            {"source": "s", "cfg": "corpus/s/D.cfg", "spec": "corpus/s/D.tla",
             "tb": {"rc": 0, "ms": 10, "verdict": "ok"},
             "es": {"rc": 0, "ms": 9999, "verdict": "ok", "distinct": 1}},
        ]
        p = self.tmp / "full-main.json"
        p.write_text(json.dumps({"elapsed_s": 1.0, "everystate": True, "results": rows}))
        return p

    def test_top_timeouts_ranked_by_oracle_ms(self):
        p = self.write_results()
        cfg_out = self.tmp / "top.txt"
        r = run_tool([BENCH / "slowest.py", p, "--top", "2", "--cfg-out", cfg_out])
        self.assertEqual(r.returncode, 0, r.stderr)
        lines = r.stdout.splitlines()
        self.assertIn("B.cfg", lines[1])
        self.assertIn("A.cfg", lines[2])
        self.assertEqual(cfg_out.read_text().splitlines(),
                         ["corpus/s/B.cfg", "corpus/s/A.cfg"])

    def test_oracle_valid_only_and_jsonl_input(self):
        p = self.tmp / "partial.jsonl"
        rows = json.loads(self.write_results().read_text())["results"]
        p.write_text("".join(json.dumps(r) + "\n" for r in rows))
        json_out = self.tmp / "top.json"
        r = run_tool([BENCH / "slowest.py", p, "--oracle-valid-only", "--json-out", json_out])
        self.assertEqual(r.returncode, 0, r.stderr)
        top = json.loads(json_out.read_text())
        self.assertEqual([x["cfg"] for x in top], ["corpus/s/B.cfg", "corpus/s/A.cfg"])


if __name__ == "__main__":
    unittest.main()
