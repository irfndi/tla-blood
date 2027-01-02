# Verification notes (TLAB-5)

Verification for `tla-blood` combines a differential fuzzer against
[everyState](https://github.com/mattzcarey/everystate), a small deep end-to-end suite on
real specs, and the CLI reproduction channel (`--report`, `--github-issue`). No Java or TLC
is used anywhere.

## Quick run

```sh
export PATH="$HOME/.blood/bin:$PATH"
blood test
python3 tools/e2e.py --build          # builds ./tla-blood and runs the e2e suite
sh tools/verify.sh                    # check + test + e2e + optional fuzz
python3 tools/fuzz_everystate.py --seeds 1000 --workdir ~/.capy/work/fuzz
```

The e2e suite currently has 261 cases over 477 specs in `tests/e2e/`.

`everystate` is installed with `npm install -g everystate` (prebuilt native binary).

## Differential fuzzing (`tools/fuzz_everystate.py`)

Each seed deterministically builds a small TLA+ model, emits `.tla`/`.cfg`, derives a
pure-Python reference explorer from the same structure, and runs both `tla-blood -json` and
`everystate -json -deadlock`. It compares:

- verdict (`ok` vs invariant violation) and the violated invariant name;
- distinct-state count on passing checks (tla-blood vs everystate vs Python reference);
- trace validity for both tools: first state satisfies `Init`, every step satisfies `Next`,
  and the final state violates the reported invariant.

Four model shapes are mixed by seed:

| Shape    | Variables / operators exercised |
|----------|---------------------------------|
| `arith`  | 2-3 integer variables, guarded actions, `IF`, arithmetic and boolean invariants |
| `func`   | function variable over a small key set, `EXCEPT ![k]`, `\E`/`\A`, nested quantifiers, set filters |
| `record` | record variable, `EXCEPT !.field`, multi-field updates, implication invariants |
| `set`    | set variable, `\cup`, `{x \in s : p}`, `\subseteq`, quantifier guards |

Findings are saved under `tools/fuzz-findings/` (ignored) with both tools' JSON; arithmetic
models are greedily shrunk while the disagreement persists.

### Results

- Final run: **1000 seeds** (`arith` 300, `func` 300, `record` 200, `set` 200), **0 mismatches**
  after one fix. Mix of `ok` and violated specs, all traces validated by the Python replay.
- Mismatch found and fixed: seed 24 (`func` shape) reported 7 distinct states in tla-blood vs
  27 in everystate. Root cause in `src/eval.blood`: `\E`/`\A` evaluated the body with
  `eval_single`, which keeps only the first outcome per binder. When the body was a
  disjunction of two enabled actions (as in `Next == \E k \in Keys : Act1(k) \/ Act2(k)`),
  alternative successors were dropped. `eval_quant` now iterates every outcome of the body
  and accumulates all true outcomes for `\E` (and checks all outcomes for `\A`).
  Regression: `tests/e2e/QuantifierChoice.tla` has 3 distinct states after the fix (2 before).

### Tool compatibility notes discovered while building the generator

- everyState requires the module name to match the file name and needs `EXTENDS Naturals`
  before using arithmetic/comparison operators. It accepts `\bmod`/`%` neither; the generator
  avoids modulo and uses bounded `IF`-capped updates instead.
- everyState reports a violation in an initial state as status `invariant-init`; the harness
  normalizes it to `invariant`.
- The parser is column-aware for bulleted actions after `IF/ELSE` and `CASE`, so an
  unparenthesized `IF ... THEN ... ELSE e` no longer swallows the rest of the conjunction; the
  fuzzer and emitter still parenthesize `IF` for portability.

## End-to-end suite (`tests/e2e`, `tools/e2e.py`)

The original five specs, each run through the built binary with assertions on exact counts,
trace states, text output and exit codes (the suite has since grown to 261 cases covering the
language, CLI and everystate contracts):

| Spec | What it exercises | Expected (tla-blood == everystate) |
|------|-------------------|------------------------------------|
| `Counter.tla` | bounded counter with reset and bounded step counter; `--invariant NeverFour` | ok: 16 generated / 15 distinct / depth 15; violation: 5-state trace ending `n = 4` |
| `Queue.tla` | ring-buffer queue over a function, `EXCEPT ![...]`, head/tail/size bounds; `--max-states 5` | ok: 19 / 12 / depth 8; incomplete: 5 distinct |
| `Peterson.tla` | two-process Peterson mutual exclusion with `\E` over processes and function EXCEPT | ok: 21 / 17 / depth 7, mutual exclusion holds |
| `Ledger.tla` | nested `\E` transfers with multi-point EXCEPT, `\A`/`\E` invariants; `--invariant NoZero` violation | ok: 148 / 28 / depth 5; violation: 3-state trace to a zero balance |
| `QuantifierChoice.tla` | regression for existential-disjunction successor loss | ok: 13 generated / 3 distinct / depth 2 |

The runner also checks:

- `--report DIR` writes `report.json`, `report.md`, `issue.md`, `spec.tla`, `report.cfg` on
  violation, parse error and incomplete runs; `-json` carries `"report": "<path>/report.json"`;
  passing runs do not create a bundle; the bundle never contains environment variables or
  credentials;
- `--github-issue` with a fake `gh` shim files via `gh issue create --repo ... --title ...
  --body-file <bundle>/issue.md`;
- `--github-issue` with `gh` missing prints the exact `gh` command and a prefilled
  `https://github.com/<repo>/issues/new?...` URL;
- optional `differential_match_everystate` confirms every e2e spec has identical distinct
  count and verdict in everyState when it is installed.

## Reproduction channel

- `tla-blood <spec.tla> --report DIR` writes a self-contained bundle whenever the check is
  not `ok`: invariant violation, parse error, config/eval error or `--max-states` incomplete.
  `report.json` contains `tool`, `version`, `timestamp`, `status`, invariant name/message,
  `spec_path`, `cfg_path`, `command`, `repro`, full `spec` and `cfg` text, `stats`, `vars`,
  the `trace`, and the same `generated`/`distinct`/`queue`/`depth` fields as `-json`.
  `report.md` is a human-readable version. No environment variables, credentials or tokens are
  ever collected.
- `tla-blood <spec.tla> --github-issue [--repo owner/repo]` implies a bundle (default
  `./tla-blood-report`) and files it with `gh issue create --title ... --body-file issue.md`.
  If `gh` is missing or `gh auth status` fails, it prints the exact command and a prefilled
  new-issue URL instead. `--repo` is optional when a GitHub remote is configured.
- Implementation detail: the CLI invokes `gh` and the clock through a small libc FFI
  declaration (`system`, `getrlimit`, `setrlimit`, `mallopt`) enabled in `package.blood`.
  The report bundle never collects environment variables or credentials.
