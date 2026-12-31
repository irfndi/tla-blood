# tools/bench — TLA+ benchmark corpus and runner

A repeatable corpus of real TLA+ specs + `.cfg` configs pulled from public
repositories, plus a runner that checks every config with `tla-blood` and
(optionally) cross-checks verdict, violated invariant and distinct-state count
against [everystate](https://github.com/mattzcarey/everystate). No Java / TLC
is used anywhere.

## Setup

```sh
export PATH="$HOME/.blood/bin:$PATH"
blood build tla_blood.main -o ./tla-blood

# one-time: corpus is checked in under corpus/, re-fetch with:
python3 tools/bench/fetch_corpus.py --work /tmp/tla-bench-clone

npm install -g everystate   # optional differential oracle
```

## Run

Run benches with an uncapped hard stack limit (`ulimit -s unlimited`). The binary
raises its soft limit to 512 MB (or the hard limit when lower), and the
evaluator's recursion budget is derived from that: 1000 levels at 512 MB, but a
hard 16 MB cap such as `ulimit -s 16384` collapses it to 30 levels and breaks
legitimate recursive specs.

```sh
ulimit -s unlimited

# full corpus (6,623 configs), writes tools/bench/results.md + results.json
python3 tools/bench/run_bench.py --bin ./tla-blood --timeout 2 --workers 4 \
  --lock ~/.capy/work/bench.lock

# fast tla-blood-only pass over one source directory
python3 tools/bench/run_bench.py --bin ./tla-blood --source everystate --no-everystate

# focused slice: only the configs listed in a file (one cfg path per line,
# e.g. the timeouts pulled from a previous results.json), ~84 configs in seconds
python3 tools/bench/run_bench.py --bin ./tla-blood --timeout 2 --workers 4 \
  --cases-file /tmp/timeouts.txt --out tools/bench/results-slice
```

Everystate oracle verdicts are deterministic, so they are cached in
`tools/bench/.oracle-cache.jsonl` (keyed by spec, cfg, timeout, max-states and
the oracle binary's size/mtime) and reused across runs and threads; a hit skips
the everystate subprocess entirely. Pass `--oracle-cache ''` to disable.

`run_bench.py` pairs each `.cfg` with the sibling `.tla` whose stem matches the
longest prefix of the config stem (falling back to the directory's single spec).
For each case it records exit code, verdict (`ok` / `violated` / `error` /
`timeout` / `incomplete`), violated invariant name, distinct/generated states
and wall time from both checkers, then groups every `tla-blood` error by
normalised message with one minimal repro. Differentials are listed separately
(verdict mismatch, invariant-name mismatch, distinct-count mismatch).

Limits applied per case: `--timeout 2` seconds, `--max-states 100000`, and a
per-process address-space cap so one runaway spec cannot OOM the machine.

## Hot-subset iteration

Scoring a targeted change does not need the full corpus. `hot.py` runs a list
of config ids and prints per-config user CPU, verdict, generated/distinct
counts and the everystate comparison, and resumes where it stopped:

```sh
export PATH="$HOME/.capy/work/tlab236/bin:$PATH"   # directory holding everystate
ulimit -s unlimited

# config ids as in results.json ("corpus/<source>/.../X.cfg"), corpus-relative
# ("<source>/.../X.cfg") or a unique basename ("X.cfg"); or --ids-file FILE
python3 tools/bench/hot.py --bin ./tla-blood --timeout 30 \
  --ids-file ~/.capy/work/hot.txt --out ~/.capy/work/hot/run.json

# interrupt or add configs, then continue where it left off
python3 tools/bench/hot.py --bin ./tla-blood --timeout 30 \
  --ids-file ~/.capy/work/hot.txt --out ~/.capy/work/hot/run.json --resume
```

- `user_s` is the child's own user CPU from `wait4`, so it stays comparable
  when the machine is busy; wall time (`ms`) and the verdict are still
  load-sensitive, hence `--workers 1` by default (up to 4 allowed) and the
  recorded `load_start` / `load_end`.
- The oracle uses the same cache and comparison rules as `run_bench.py`, so a
  30 s replay reuses warm oracle verdicts when the timeout matches.
- Output JSON is in the `run_bench.py` schema (`elapsed_s`, `everystate`,
  `results` with `tb`/`es`/`_run`/`_cmp`, plus `tb.user_s`/`tb.sys_s`), so it
  can be diffed against full-bench logs or re-rendered with
  `run_bench.py --recalc`.
- Partial progress is written to `<out>.partial.jsonl` as each config finishes;
  `--resume` skips completed ids run with the same binary, timeout, max-states
  and oracle setting.

### Picking timeout targets

`slowest.py` ranks the timed-out configs of an existing full bench without
re-running anything. With no tla-blood progress data, it uses the everystate
wall time (`es.ms`, then `es.distinct`) as the size proxy and puts
oracle-valid configs first:

```sh
python3 tools/bench/slowest.py \
  ~/.capy/artifacts/captain-tla-blood-asus-ezb6ak/logs/TLAB-237/full-main.json \
  --top 20 --oracle-valid-only \
  --cfg-out ~/.capy/work/hot-top.txt
# then feed the same list to the hot runner
python3 tools/bench/hot.py --bin ./tla-blood --timeout 30 \
  --ids-file ~/.capy/work/hot-top.txt --out ~/.capy/work/hot/top.json
```

It accepts a results `.json` or a `.partial.jsonl` log; pass `--json-out FILE`
to save the selected rows.

### Timeout scoreboard (one command, one binary)

`timeout_scoreboard.py` re-scores the current main against the timeout list of
an existing bench log: it takes the top oracle-valid timeouts (ranked by
everystate wall time, or the exact list in `--cfg-file`), replays them
single-process at `--timeout` (default 30 s), escalates misses to `--escalate`
(default 120 s), compares each result to the stored everystate verdict/name/
distinct, and prints the projected corrected score (`base matches + recovered`).
Configs whose everystate distinct count exceeds `--max-states` are reported as
cap-blocked instead of being replayed, since the bench state cap stops them at
`incomplete`.

```sh
ulimit -s unlimited
python3 tools/bench/timeout_scoreboard.py \
  --results ~/.capy/artifacts/captain-tla-blood-asus-ezb6ak/logs/TLAB-237/full-main-corrected.json \
  --bin ./tla-blood --timeout 30 --escalate 120 --limit 120 \
  --out ~/.capy/work/scoreboard/run
# re-score the same config list after the next wave (skips completed entries)
python3 tools/bench/timeout_scoreboard.py --resume \
  --results ~/.capy/artifacts/captain-tla-blood-asus-ezb6ak/logs/TLAB-237/full-main-corrected.json \
  --cfg-file ~/.capy/work/scoreboard/cfgs.txt --bin ./tla-blood \
  --timeout 30 --escalate 120 --out ~/.capy/work/scoreboard/run
```

Outputs `run.json` (summary + rows), `run.csv` (per-config verdict, user CPU,
wall ms, stage, oracle match) and the incremental `run.jsonl`. `--resume`
skips configs already completed by the same binary, timeout and max-states.
Use `slowest.py --cfg-out` to freeze a candidate list for repeated waves; the
score is only meaningful on a quiet machine (see the load gate below).

### Bench tooling tests

```sh
python3 -m unittest discover -s tools/bench -p 'test_*.py' -v
```

The tests use a fake checker/oracle and a tiny temporary corpus, so they need
no binary, corpus, or everystate.

## Compute budget and bench protocol

The device is shared by every crew thread (12 cores / 23 GB). A full
6,623-config bench with the oracle costs ~1,500 s wall at 4 workers (~6,000
CPU-s); the tla-blood side alone is ~4,300 CPU-s, and 1,605 configs time out at
2 s each (= 3,210 CPU-s, 75% of that side). The oracle is deterministic and
cached (see above), so a repeat bench only pays for tla-blood.

- **Iterate on a slice, bench fully at merge gates.** `--source <dir>` or
  `--shard k/n` gives a ~84-config check in ~100–200 CPU-s instead of ~5,500.
  TLAB-54's timeout slice was 84 configs; TLAB-53's full bench took 1,502 s.
- **One full bench at a time, at most 4 workers crew-wide.** Overlapping
  benches drove load average to 28–40 and produced 63 false "timeout
  regressions" in TLAB-53 that had to be re-verified. Pass
  `--lock ~/.capy/work/bench.lock` to serialize benches across worktrees.
- **Reuse the binary for a commit.** `blood build` costs 4–50 s (one clang
  invocation) and is still the biggest fixed cost per edit loop.
- **Wait on the operation, do not sleep-poll.** Long benches should be started
  in the background and awaited; sleep loops burned ~200 s per bench in TLAB-30.
- **Use the oracle cache.** First run populates `tools/bench/.oracle-cache.jsonl`;
  reruns skip everystate unless `--oracle-cache ''` is passed.
- **Let the load gate protect the numbers.** Keep the default `--max-load`
  (CPU count) on full benches; a load-gated config is reported in
  `skipped_load` and rerun with `--resume` instead of polluting the verdicts.

### Load safety

A full bench is only trustworthy when the device is quiet, so `run_bench.py`
watches the 1-minute load average:

- `--max-load X` (default: number of CPUs; `0` disables): while the 1-minute
  load average is above X, a config waits up to `--load-wait` seconds (default
  30) for the load to drop, then is deferred to a retry round
  (`--load-retries`, default 2). Configs still blocked after the retries are
  not run and are listed in the top-level `skipped_load` array (and marked
  load-gated in the `.md`); `--resume` picks them up once the machine is quiet.
- Every results JSON records `load_start`, `load_end`, `load_peak` and
  `max_load` alongside the existing `elapsed_s` / `everystate` / `results`
  fields, so a noisy run is visible from the log alone. All existing flags and
  fields are unchanged; older logs still re-render with `--recalc`.

## Corpus layout

`tools/bench/corpus/manifest.json` pins every source repo to the commit it was
fetched at, the paths that were vendored, the upstream license and file counts.
Only `.tla`, `.cfg` and upstream `LICENSE` files are copied; no source is
modified. Upstream licenses are kept beside their files and remain in force for
that material (tla-blood itself is MIT).

| source | repo | vendored paths | configs |
|---|---|---|---:|
| everystate | mattzcarey/everystate | examples, lib, test | 107 |
| tla-ts | aidenybai/tla-ts | packages/tla-ts/tests/fixtures, benchmarks, conformance config fixtures | 719 |
| tla-ts-generated | aidenybai/tla-ts | sample of conformance generated snippets (20 per category) | parse-only |
| tlaplus-examples | tlaplus/Examples | specifications | 242 |
| tlaplus | tlaplus/tlaplus | test-model, spec, general/tests | 724 |
| workspace-* | irfndi/prism-liquidity-agent, AetherDEX, perpflip, nexus-arc, open-polymarket, goflux, beam-clmm, meets-match | all .tla/.cfg (.cfg count:) | 166/23/19/9/5/5/1/1 |
| community-tlaplus-communitymodules | tlaplus/CommunityModules | tests, modules | 4 |
| community-kafka-tlaplus | Vanlightly/kafka-tlaplus | all specs/configs | 35 |
| community-tlaplus-specs | mryndzionek/tlaplus_specs | all specs/configs | 2 |
| community-fpaxos-tlaplus | fpaxos/fpaxos-tlaplus | all specs/configs | 1 |
| community-raft-tla | ongardie/raft.tla | all specs | parse-only (no cfg) |
| community-azure-cosmos-tla | Azure/azure-cosmos-tla | all specs | parse-only (no cfg) |
| community-ewd998 | tlaplus-workshops/ewd998 | all specs/configs | 9 |
| community-blockingqueue | lemmy/BlockingQueue | all specs/configs | 10 |
| community-raft-tlaplus | Vanlightly/raft-tlaplus | all specs/configs | 9 |
| community-bookkeeper-tlaplus | Vanlightly/bookkeeper-tlaplus | all specs/configs | 4 |
| community-vsr-tlaplus | Vanlightly/vsr-tlaplus | all specs/configs | 18 |
| community-s3-wal-tlaplus | Vanlightly/s3-wal-collection | all specs/configs | 15 |
| community-table-formats-tlaplus | Vanlightly/table-formats-tlaplus | all specs/configs | 2 |
| community-linux-formal | brauner/linux-formal | all specs/configs | 2208 |
| community-irontla | miolini/irontla | all specs/configs | 74 |
| community-fuzztla | tlaplus/fuzztla | all specs/configs | 1404 |
| community-tlx | tlaplus-x/tlx | all specs/configs | 692 |
| community-tezedge | tezedge/tezedge-specification | all specs/configs | 19 |
| community-tidb-tlaplus | pingcap/tla-plus | all specs/configs | 24 |
| community-pragmatic-formal | ElliotSwart/pragmaticformalmodeling | all specs/configs | 31 |
| community-jolt-tla | CharlesHoskinson/jolt-tla | all specs/configs | 10 |
| community-ceph-consensus | afonsonf/ceph-consensus-spec | all specs/configs | 11 |
| community-radix-tree | mitchellh/tlaplus-radix-tree | all specs/configs | 5 |
| community-mongodb-tla | muratdem/MDBTLA | all specs/configs | 13 |
| community-paxos-simple | nano-o/PaxosMadeSimple | all specs/configs | 2 |
| tla-ts-bugs | tla-ts.com/bugs (987 reports) | TS models + shown TLA+ model slices + ES runtime modules | 987 TS model checks |

Total vendored: 5430 `.tla`, 6623 `.cfg` across 37 sources (126 configs have no
pair and are reported as `no-spec`). The corpus spans PlusCal tutorials,
blockchain specs, Linux kernel protocols, consensus protocols, TLA+ fuzzing
regressions and another model checker's test suite; each source keeps its own
LICENSE file and commit in `corpus/manifest.json`.

## Results

Run on a 1-vCPU machine, 2 s timeout per checker, `--max-states 100000`.

| sweep | binary | raw pass (ok/violated) | notes |
|---|---|---:|---|
| `results-pre-28.md` | `bf75fa9` (before #28) | 29 / 2063 (1.4%) | dogfood-era reference |
| `results-before.md` | main `1130718` (after #28) | 210 / 2063 (10.2%) | tla-blood only |
| `results-after.md` | corpus expansion (TLAB-22) | 1172 / 6623 (17.7%) | tla-blood only; 1172 / 5452 (21.5%) of cases without unsupported PROPERTY |
| `results-v030.md` | v0.3.0 (`ed9f043` + release prep) | 568 / 2063 (27.5%) | oracle: 421/1212 verdicts, 355 exact matches |

The TLAB-22 sweep expands the corpus from 2,063 to 6,623 configs (37 sources)
and makes unsupported liveness `PROPERTY` configs fail closed instead of
silently ignoring them: 1,171 configs now report
`liveness properties are not supported: <name>`. Excluding those, 21.5% of
remaining configs produce a verdict. The largest remaining groups are liveness
(1,171), undeclared/state-constraint identifiers (300), specs with no `Init`
or unresolved `INSTANCE`/standard modules (221), parser gaps at `(` (207),
`RandomSubset` and other standard-module operators (125), unknown invariants
(106), and timeouts. Root causes are tracked in issues #53-#62 plus the
pre-existing #31-#40/#51 set.

`results-v030` (2 s timeout, 8 workers, 190 s) is the newest sweep: 568/2063 configs reach a
verdict, 421 of the 1212 configs everystate can verdict also get one from tla-blood, and 355
match everystate exactly on verdict + violated invariant + distinct-state count.

## tla-ts bug corpus (987 formal-verification bug reports)

`fetch_tla_ts_bugs.py` vendors the index at <https://tla-ts.com/bugs> (see
`corpus/tla-ts-bugs/README.md` for layout and provenance). `run_tla_ts_bugs.py`
runs it in three modes:

```sh
python3 tools/bench/fetch_tla_ts_bugs.py            # refresh corpus (network)
python3 tools/bench/run_tla_ts_bugs.py --bin ./tla-blood --mode ts
python3 tools/bench/run_tla_ts_bugs.py --bin ./tla-blood --mode snippet
python3 tools/bench/run_tla_ts_bugs.py --bin ./tla-blood --mode full --full-dir /tmp/tla-ts-bugs-full
```

- `ts` checks the `.tla.ts` models with `tla-blood check`. Current sweep
  (`results-tla-ts-bugs-ts.md`): 987/987 rejected. Every model imports the
  library function under test and calls it, which the single-file TS frontend
  rejects (`E_IMPORT`, `E_UNSUPPORTED_CALL`, plus `E_SYNTAX`, `E_UNSUPPORTED_EXPR`,
  `E_FLOAT`). Two small frontend fixes landed from this sweep (arrow exports,
  UTF-8 tokenizer); the remaining gap is opaque imported calls.
- `snippet` checks the TLA+ module slice published in each report. Current sweep
  (`results-tla-ts-bugs-snippet.md`): 987/987 parse cleanly and then stop on
  missing runtime/imported operators (`ApplyTo`, `Next`).
- `full` checks modules rebuilt with tla-ts and the npm package source
  (`results-tla-ts-bugs-full.md`). A sample of 114 studies that need no build
  step was rebuilt (77 compiled); they parse and load once the tla-ts ES runtime
  is available, but hit the known evaluation recursion limit (#112) on the first
  initial-state evaluation. The runtime module is 1,819 definitions, which also
  exposed and fixed the quadratic `EXTENDS` load (#135).

Regenerate after any core change and diff the failure groups.
