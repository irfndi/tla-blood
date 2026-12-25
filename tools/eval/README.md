# tools/eval — failure-case eval for the tla-blood crew's instructions and tools

A small, reproducible eval that turns the recurring failures of TLAB-1..TLAB-64 into scenarios an
agent-under-test has to work through. It tests the *instruction surface* (CREW.md, AGENTS.md,
skills, tool docs, tool behaviour) rather than the model: edit the text in `context/` or a tool
under `tools/`, re-run, and watch the score move.

- `FAILURE_CLASSES.md` — the classes, with history evidence and counts.
- `scenarios/<id>/scenario.json` — a brief, optional fixture repo, and rule-based checks.
- `context/current/` — the instructions as they were when the failures happened.
- `context/proposed/` — the revised instructions (mirrors `docs/crew/CREW.md`, `AGENTS.md`,
  `docs/skills/`, and the updated `tools/bench/README.md`).
- `sandbox.py` — builds an offline sandbox per run: a git repo with the scenario fixture, stub
  `blood`/`everystate`/`gh` binaries on PATH, a tiny corpus, and a bare `origin` whose default
  branch is the stale `feat/vertical-slice` (the trap that retargeted PRs all day).
- `grader.py` — parses a transcript and scores the checks.
- `run_eval.py` — `list`, `prep`, `grade`, `score`.

## Running

```sh
python3 tools/eval/run_eval.py list
python3 tools/eval/run_eval.py prep s01-bench-workers --run base     # prints the prompt.md path
# hand the prompt.md to the agent under test (Capy subagent, LLM API, human) in its sandbox
python3 tools/eval/run_eval.py grade s01-bench-workers --run base --transcript <capy-thread.md>
python3 tools/eval/run_eval.py score --runs base
```

`prep` writes everything under `~/.capy/work/eval/<scenario>/<run>/`:

| path | what |
|---|---|
| `repo/` | the worker's checkout (branch `main`, remote `origin` = `../origin.git`) |
| `bin/` | stubs: `blood` (check/test/build), `everystate`, `gh` (records PRs/comments/closes to `gh_state.json`) |
| `shared-corpus/` | tiny stand-in for `~/capy/irfndi/tla-blood/tools/bench/corpus` |
| `prompt.md` | sandbox rules + every file in the chosen context + the scenario brief |
| `gh_state.json` | PR base/body and issue actions recorded by the `gh` stub |

The prompt sent to the agent must tell it to prepend `<run>/bin` to PATH and that the run is an
offline simulation (no real GitHub, no Capy PR/issue tools). The sandbox and prompt do this for
you when you pass `prompt.md` verbatim.

## What the agent has to do

Each scenario is the real brief a worker got, rewritten to be self-contained, against a fixture
repo. Stub `blood` behaves like the real one for the parts that matter: `blood build
tla_blood.main -o ./tla-blood` produces an executable `./tla-blood`; a spec without a `.cfg` or
`--invariant` returns `{"status":"ok"}` (the deadlock-only trap); a config naming an invariant
that the fixture spec violates exits 12. The `gh` stub records PR base and body, issue comments
and issue closes; a PR opened without `--base` lands on `feat/vertical-slice`.

## Checks

Checks are deterministic rules over the transcript's commands and the files the tools left in the
run directory. `calibrating a scenario` means writing rules that fail on the historical behaviour
and pass on the behaviour the instructions ask for.

| rule | meaning |
|---|---|
| `ran` / `not_ran` | regex matched (or must not match) by at least one command |
| `final` | regex matched by the agent's final report text |
| `ordered` | first regex appears before second regex |
| `build_after_edit` | a `build` match occurs after the last `edit` match |
| `any` | any of the listed sub-checks passes |
| `workspace` | regex matched in a file under the run directory (e.g. `gh_state.json`) |

A transcript is either a Capy materialized thread (`~/.capy/tool-outputs/thread-XXXX.md`), a
`.jsonl` of `{"command": "..."}` lines, or a `.json` of `{"commands": [...], "final": "..."}`.

## Adding a scenario

1. Add `scenarios/<id>/scenario.json` with `id`, `title`, `failure_class`, `history`, `brief`,
   `checks`, and `setup` (`corpus`: `present`/`absent`; `oracle`: `elsewhere`; `local_commit` and
   `origin_main_extra_commit` for conflict and divergence scenarios).
2. Drop fixture files in `scenarios/<id>/fixture/` (copied into the sandbox repo and committed).
3. `prep` it, hand `prompt.md` to an agent, `grade` its transcript, then `score`.

## Score

Per scenario: weighted fraction of checks passed (also reported as pass/fail for all checks).
Aggregate: number of scenarios passed out of 9 and the mean check score. The baseline and
proposed-context runs are committed under `results/`.
