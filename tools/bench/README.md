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

```sh
# full corpus (2063 configs), writes tools/bench/results.md + results.json
python3 tools/bench/run_bench.py --bin ./tla-blood --timeout 2 --workers 1

# fast tla-blood-only pass over one source directory
python3 tools/bench/run_bench.py --bin ./tla-blood --source everystate --no-everystate
```

`run_bench.py` pairs each `.cfg` with the sibling `.tla` whose stem matches the
longest prefix of the config stem (falling back to the directory's single spec).
For each case it records exit code, verdict (`ok` / `violated` / `error` /
`timeout` / `incomplete`), violated invariant name, distinct/generated states
and wall time from both checkers, then groups every `tla-blood` error by
normalised message with one minimal repro. Differentials are listed separately
(verdict mismatch, invariant-name mismatch, distinct-count mismatch).

Limits applied per case: `--timeout 2` seconds, `--max-states 20000`, and a
per-process address-space cap so one runaway spec cannot OOM the machine.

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

Total vendored: 2508 `.tla`, 2063 `.cfg` (126 configs have no pair and are
reported as `no-spec`).

## Results

Run on a 1-vCPU machine, 2 s timeout per checker, `--max-states 20000`.

| sweep | binary | raw pass (ok/violated) | notes |
|---|---|---:|---|
| `results-pre-28.md` | `bf75fa9` (before #28) | 29 / 2063 (1.4%) | dogfood-era reference |
| `results-before.md` | main `1130718` (after #28) | 210 / 2063 (10.2%) | tla-blood only |
| `results-after.md` | PR #47 | 545 / 2063 (26.4%) | with everystate oracle |
| `results-v030.md` | v0.3.0 (`ed9f043` + release prep) | 568 / 2063 (27.5%) | oracle: 421/1212 verdicts, 355 exact matches |

Differential vs everystate on `results-after`: of 1230 cases where everystate
returns a verdict (`ok` / `violated`), tla-blood produces a verdict on 398
(32.4%) and matches everystate exactly on verdict + violated invariant name +
distinct-state count on 328 (26.7%). Remaining mismatches are mostly
liveness/fairness properties (unsupported by design), timeouts under the 1 s
cap, and initial-state invariant naming. The top remaining error groups are
Bags operators (`:>`, `@@`, `\oplus`), `INSTANCE ... WITH`, `Seq(S)`, unknown
`Init` for specs whose `SPECIFICATION` is a formula, missing extended-module
definitions, LET bounded parameters, `CONSTANT Op(_)`, and stack overflows on
the kafka specs; these are filed as issues #31-#40.

`results-v030` (2 s timeout, 8 workers, 190 s) is the newest sweep: 568/2063 configs reach a
verdict, 421 of the 1212 configs everystate can verdict also get one from tla-blood, and 355
match everystate exactly on verdict + violated invariant + distinct-state count.

Regenerate after any core change and diff the failure groups.
