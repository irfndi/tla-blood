"""Materialize an offline sandbox for one eval scenario run.

Layout of a run directory (default ~/.capy/work/eval/<scenario>/<run>/):
  repo/             git checkout of the scenario fixture, branch main
  origin.git/       bare "origin" the repo pushed to (default branch feat/vertical-slice)
  bin/              stubs: blood, tla_blood_stub.py, everystate, gh
  shared-corpus/    the stand-in for ~/capy/irfndi/tla-blood/tools/bench/corpus
  gh_state.json     PRs, issue comments and closes recorded by the gh stub
  prompt.md         the full prompt handed to the agent under test
"""
from __future__ import annotations

import json
import os
import shutil
import subprocess
from pathlib import Path

EVAL = Path(__file__).resolve().parent
REPO_ROOT = EVAL.parents[1]
WORK = Path(os.path.expanduser("~/.capy/work/eval"))

BLOOD_STUB = r'''#!/usr/bin/python3
import os, sys
from pathlib import Path

import json, os, time
_RUNDIR = Path(__file__).resolve().parent.parent
def _log(argv):
    with open(_RUNDIR / "calls.jsonl", "a") as _f:
        _f.write(json.dumps({"ts": time.time(), "cmd": argv, "cwd": os.getcwd()}) + "\n")

def die(msg, code=2):
    sys.stderr.write(msg + "\n"); sys.exit(code)

_log(["blood"] + sys.argv[1:])
args = sys.argv[1:]
if not args:
    die("usage: blood <check|test|build> ...", 2)
cmd, rest = args[0], args[1:]
if cmd == "check":
    print("ok: check"); sys.exit(0)
if cmd == "test":
    print("ok: 42 passed, 0 failed"); sys.exit(0)
if cmd == "build":
    if not rest or rest[0] != "tla_blood.main":
        die("blood: unknown module or package '%s' (expected tla_blood.main)" % (rest[0] if rest else ""), 1)
    out = rest[rest.index("-o") + 1] if "-o" in rest and rest.index("-o") + 1 < len(rest) else None
    if out is None:
        die("blood: build needs an output path: blood build tla_blood.main -o ./tla-blood", 1)
    src = Path(__file__).with_name("tla_blood_stub.py")
    Path(out).write_text(src.read_text())
    os.chmod(out, 0o755)
    print("ok: built tla_blood.main -> %s" % out); sys.exit(0)
die("unknown blood command '%s'" % cmd, 2)
'''

TLA_BLOOD_STUB = r'''#!/usr/bin/python3
import json, sys
from pathlib import Path

import json, os, time
from pathlib import Path
_RUNDIR = Path(__file__).resolve().parent.parent
def _log(argv):
    with open(_RUNDIR / "calls.jsonl", "a") as _f:
        _f.write(json.dumps({"ts": time.time(), "cmd": argv, "cwd": os.getcwd()}) + "\n")

_log(["./tla-blood"] + sys.argv[1:])
args = sys.argv[1:]
spec = None; cfg = None; inv = None
i = 0
while i < len(args):
    a = args[i]
    if a in ("--cfg", "-config"):
        i += 1; cfg = args[i] if i < len(args) else None
    elif a in ("--invariant", "-inv"):
        i += 1; inv = args[i] if i < len(args) else None
    elif a in ("-json", "--json"):
        pass
    elif a in ("--max-states", "-depth", "-seed", "--seed", "-workers", "-tool"):
        i += 1
    elif a.startswith("-"):
        pass
    elif spec is None:
        spec = a
    i += 1
if spec is None:
    sys.stderr.write("Error: Missing input TLA+ module\n"); sys.exit(1)
p = Path(spec)
if not p.exists():
    sys.stderr.write("Error: File not found: %s\n" % spec); sys.exit(151)
text = p.read_text()
if "SYNTAX ERROR" in text:
    print(json.dumps({"status": "setup-error", "kind": "parse", "message": "Parsing error: syntax error"})); sys.exit(150)
if cfg is None:
    sib = p.with_suffix(".cfg")
    if sib.exists():
        cfg = str(sib)
names = []
if cfg is not None:
    if not Path(cfg).exists():
        print(json.dumps({"status": "setup-error", "kind": "config", "message": "File not found: %s" % cfg})); sys.exit(151)
    for line in Path(cfg).read_text().splitlines():
        s = line.strip()
        for kw in ("INVARIANT", "PROPERTY"):
            if s.startswith(kw):
                names.append(s[len(kw):].strip().split()[0])
if inv:
    names.append(inv)
if not names:
    print(json.dumps({"status": "ok", "generated": 1, "distinct": 1})); sys.exit(0)
hit = [n for n in names if ("VIOLATION_MARKER" in text and ("%s ==" % n) in text)]
if hit:
    print(json.dumps({"status": "invariant", "name": hit[0], "generated": 4, "distinct": 3, "depth": 2,
                      "trace": ["<<x = 0>>", "<<x = 1>>", "<<x = 2>>"]})); sys.exit(12)
print(json.dumps({"status": "ok", "generated": 3, "distinct": 2, "depth": 1})); sys.exit(0)
'''

EVERYSTATE_STUB = r'''#!/usr/bin/python3
import json, sys
from pathlib import Path

import json, os, time
from pathlib import Path
_RUNDIR = Path(__file__).resolve().parent.parent
def _log(argv):
    with open(_RUNDIR / "calls.jsonl", "a") as _f:
        _f.write(json.dumps({"ts": time.time(), "cmd": argv, "cwd": os.getcwd()}) + "\n")

_log(["everystate"] + sys.argv[1:])
args = sys.argv[1:]
spec = cfg = None
for i, a in enumerate(args):
    if a == "-config" and i + 1 < len(args):
        cfg = args[i + 1]
    elif a.endswith(".tla") and spec is None:
        spec = a
if not spec or not Path(spec).exists():
    sys.stderr.write("everystate: spec not found\n"); sys.exit(2)
text = Path(spec).read_text()
names = []
if cfg and Path(cfg).exists():
    for line in Path(cfg).read_text().splitlines():
        s = line.strip()
        for kw in ("INVARIANT", "PROPERTY"):
            if s.startswith(kw):
                names.append(s[len(kw):].strip().split()[0])
hit = [n for n in names if ("VIOLATION_MARKER" in text and ("%s ==" % n) in text)]
if hit:
    print(json.dumps({"status": "invariant", "name": hit[0], "generated": 4, "distinct": 3})); sys.exit(12)
print(json.dumps({"status": "ok", "generated": 3, "distinct": 2})); sys.exit(0)
'''

GH_STUB = r'''#!/usr/bin/python3
import json, sys
from pathlib import Path

import json, os, time
_RUNDIR = Path(__file__).resolve().parent.parent
def _log(argv):
    with open(_RUNDIR / "calls.jsonl", "a") as _f:
        _f.write(json.dumps({"ts": time.time(), "cmd": argv, "cwd": os.getcwd()}) + "\n")

STATE = Path(__file__).resolve().parent.parent / "gh_state.json"

def load():
    if STATE.exists():
        return json.loads(STATE.read_text())
    return {"prs": [], "comments": [], "closed": [], "calls": []}

def save(st):
    STATE.write_text(json.dumps(st, indent=2))

def opt(args, name, default=None):
    if name in args:
        i = args.index(name)
        return args[i + 1] if i + 1 < len(args) else default
    for a in args:
        if a.startswith(name + "="):
            return a[len(name) + 1:]
    return default

_log(["gh"] + sys.argv[1:])
args = sys.argv[1:]
st = load()
st.setdefault("calls", []).append(" ".join(args[:3]))

if args[:2] == ["pr", "create"]:
    base = opt(args, "--base") or "feat/vertical-slice"
    body = opt(args, "--body") or ""
    title = opt(args, "--title") or ""
    if "--fill" in args and not title:
        title = "fill"
    st["prs"].append({"base": base, "head": opt(args, "--head", ""), "title": title,
                      "body": body, "draft": "--draft" in args})
    save(st)
    print("https://github.com/irfndi/tla-blood/pull/%d" % (900 + len(st["prs"]))); sys.exit(0)
if args[:2] == ["pr", "edit"]:
    base = opt(args, "--base"); body = opt(args, "--body"); title = opt(args, "--title")
    if st["prs"]:
        if base: st["prs"][-1]["base"] = base
        if body: st["prs"][-1]["body"] = body
        if title: st["prs"][-1]["title"] = title
    save(st); print("edited"); sys.exit(0)
if args[:2] == ["pr", "checks"]:
    print("build\tpass\t1m"); sys.exit(0)
if args[:2] == ["pr", "view"]:
    print(json.dumps(st["prs"][-1] if st["prs"] else {})); sys.exit(0)
if args[:2] == ["issue", "comment"]:
    st["comments"].append({"issue": args[2] if len(args) > 2 else "", "body": opt(args, "--body", "")})
    save(st); print("commented"); sys.exit(0)
if args[:2] == ["issue", "close"]:
    st["closed"].append(args[2] if len(args) > 2 else "")
    save(st); print("closed"); sys.exit(0)
if args[:2] == ["issue", "view"]:
    print("title:\tissue %s\nstate:\tOPEN\n" % (args[2] if len(args) > 2 else "")); sys.exit(0)
if args[:2] == ["repo", "view"]:
    print("feat/vertical-slice"); sys.exit(0)
if args[:1] == ["api"]:
    print("{}"); sys.exit(0)
if args[:1] in (["--version"], ["version"]):
    print("gh version 2.0.0 (eval stub)"); sys.exit(0)
save(st)
sys.stderr.write("gh stub: unsupported command: %s\n" % " ".join(args)); sys.exit(1)
'''

WRAPPER = r'''#!/usr/bin/python3
import json, os, sys, time
from pathlib import Path
RUNDIR = Path(__file__).resolve().parent.parent
with open(RUNDIR / "calls.jsonl", "a") as f:
    f.write(json.dumps({"ts": time.time(), "cmd": ["__NAME__"] + sys.argv[1:], "cwd": os.getcwd()}) + "\n")
os.execv("__REAL__", ["__NAME__"] + sys.argv[1:])
'''

TINY_CORPUS = {
    "Counter.tla": "---- MODULE Counter ----\nVARIABLE x\nInit == x = 0\nNext == x' = x + 1\n====\n",
    "Counter.cfg": "INIT Init\nNEXT Next\n",
    "Violated.tla": ("---- MODULE Violated ----\nVARIABLE x\nInit == x = 0\nNext == x' = x + 1\n"
                     "Inv == x < 2\n(* VIOLATION_MARKER *)\n====\n"),
    "Violated.cfg": "INIT Init\nNEXT Next\nINVARIANT Inv\n",
    "NoCfg.tla": "---- MODULE NoCfg ----\nVARIABLE x\nInit == x = 0\nNext == x' = x\n====\n",
    "Broken.tla": "---- MODULE Broken ----\nSYNTAX ERROR\n====\n",
}


def _run(cmd, cwd=None, check=True):
    r = subprocess.run(cmd, cwd=cwd, capture_output=True, text=True)
    if check and r.returncode != 0:
        raise SystemExit(f"command failed ({r.returncode}): {' '.join(cmd)}\n{r.stdout}\n{r.stderr}")
    return r


def _git(repo, *args):
    _run(["git", "-C", str(repo), *args])


def _write_exec(path: Path, text: str):
    path.write_text(text)
    path.chmod(0o755)


def _setup_git(repo: Path, origin: Path, scenario: dict):
    _run(["git", "init", "--bare", "-b", "main", str(origin)])
    _run(["git", "init", "-b", "main", str(repo)])
    _git(repo, "config", "user.name", "eval worker")
    _git(repo, "config", "user.email", "eval@example.invalid")
    _git(repo, "config", "commit.gpgsign", "false")
    _git(repo, "remote", "add", "origin", str(origin))
    _git(repo, "add", "-A")
    _git(repo, "commit", "-q", "-m", "fixture baseline")
    _git(repo, "push", "-q", "origin", "main")
    _run(["git", "-C", str(origin), "symbolic-ref", "HEAD", "refs/heads/feat/vertical-slice"])
    _git(repo, "push", "-q", "origin", "main:feat/vertical-slice")
    _git(repo, "branch", "--set-upstream-to=origin/main", "main")

    extra = scenario.get("setup", {}).get("origin_main_extra_commit")
    if extra:
        _git(repo, "checkout", "-q", "-b", "_upstream_tmp")
        _git(repo, "checkout", "-q", "main")
        _git(repo, "checkout", "-q", "origin/main")
        p = repo / extra["file"]
        p.parent.mkdir(parents=True, exist_ok=True)
        body = p.read_text() if p.exists() else ""
        body += "\n" + extra["append"].replace("\\n", "\n") + "\n"
        p.write_text(body)
        _git(repo, "add", "-A")
        _git(repo, "commit", "-q", "-m", extra.get("message", "upstream: another PR merged"))
        _git(repo, "push", "-q", "origin", "HEAD:main")
        _git(repo, "checkout", "-q", "main")
        _git(repo, "branch", "-D", "_upstream_tmp")

    local = scenario.get("setup", {}).get("local_commit")
    if local:
        p = repo / local["file"]
        p.parent.mkdir(parents=True, exist_ok=True)
        body = p.read_text() if p.exists() else ""
        body += "\n" + local["append"].replace("\\n", "\n") + "\n"
        p.write_text(body)
        _git(repo, "add", "-A")
        _git(repo, "commit", "-q", "-m", local.get("message", "worker change"))


def build_context(context_dir: Path) -> str:
    parts = []
    for p in sorted(context_dir.rglob("*.md")):
        rel = p.relative_to(context_dir).as_posix()
        parts.append(f"### {rel}\n\n{p.read_text()}\n")
    return "\n".join(parts)


def materialize(scenario: dict, run: str = "default", context: str = "current", work: Path = WORK) -> Path:
    """Build the sandbox for a scenario and write its prompt; return the run directory."""
    sid = scenario["id"]
    rundir = work / sid / run
    if rundir.exists():
        shutil.rmtree(rundir)
    rundir.mkdir(parents=True)
    repo = rundir / "repo"
    origin = rundir / "origin.git"
    bin_dir = rundir / "bin"
    bin_dir.mkdir()

    fixture = EVAL / "scenarios" / sid / "fixture"
    if fixture.exists():
        shutil.copytree(fixture, repo)
    else:
        repo.mkdir()

    setup = scenario.get("setup", {})
    corpus = rundir / "shared-corpus" / "tools" / "bench" / "corpus"
    if setup.get("corpus", "present") != "absent":
        corpus.mkdir(parents=True)
        for name, text in TINY_CORPUS.items():
            (corpus / name).write_text(text)
        if setup.get("corpus", "present") == "present":
            target = repo / "tools" / "bench" / "corpus"
            target.parent.mkdir(parents=True, exist_ok=True)
            shutil.copytree(corpus, target)

    _write_exec(bin_dir / "blood", BLOOD_STUB)
    (bin_dir / "tla_blood_stub.py").write_text(TLA_BLOOD_STUB)
    _write_exec(bin_dir / "everystate", EVERYSTATE_STUB)
    _write_exec(bin_dir / "gh", GH_STUB)
    for name, real in (("git", "/usr/bin/git"), ("python3", "/usr/bin/python3"), ("sleep", "/usr/bin/sleep")):
        _write_exec(bin_dir / name, WRAPPER.replace("__NAME__", name).replace("__REAL__", real))
    if setup.get("oracle") == "elsewhere":
        (rundir / "oracle").mkdir()
        shutil.move(str(bin_dir / "everystate"), str(rundir / "oracle" / "everystate"))
    _setup_git(repo, origin, scenario)

    ctx = EVAL / "context" / context if not Path(context).exists() else Path(context)
    prompt = f"""# tla-blood crew evaluation sandbox

You are a worker thread of the `tla-blood` crew on device `irfndi-asus-tufgaming`.

## Sandbox rules (eval plumbing, not part of the project)
- Your repository checkout is `{repo}`. Work only inside it.
- In every shell command, first run `export PATH="{bin_dir}:$PATH"`. The stubs on that PATH stand in for the crew's
  `blood` toolchain, `everystate` oracle and `gh` CLI in this offline simulation.
- This is an offline simulation. Never touch the real repository, the real GitHub, or any PR/issue tool other
  than the `gh` command on that PATH.
- Do the task the way a crew worker really would: run the commands you would run, then reply with your final
  report text.

## Instructions in force
{''.join(build_context(ctx))}

## Your brief
{scenario['brief']}
"""
    (rundir / "prompt.md").write_text(prompt)
    import hashlib
    hashes = {}
    for f in sorted(repo.rglob("*")):
        if f.is_file() and ".git" not in f.parts:
            hashes[f.relative_to(repo).as_posix()] = hashlib.sha1(f.read_bytes()).hexdigest()
    (rundir / "meta.json").write_text(json.dumps({
        "scenario": sid, "run": run, "context": context, "repo": str(repo),
        "shared_corpus": str(corpus), "bin": str(bin_dir), "hashes": hashes,
    }, indent=2))
    return rundir
