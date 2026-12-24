<div align="center">

<img src="docs/assets/badges.svg" alt="tla-blood badges: version v0.2.0, language Blood 0.0.21, license PolyForm NC 1.0.0, status pre-alpha" width="699">

# tla-blood

**A TLA+ model checker written in [Blood](https://blood-lang.org) — no JVM, no TLC.**

</div>

`tla-blood` checks plain `.tla` modules with TLC `.cfg` files, and extracts finite-state
models directly from TypeScript/JavaScript, Python, Go and Java source code. It explores every
reachable state breadth-first with a distinct-state table, reports invariant violations with a
TLC-style counterexample trace and exit code `12`, and can bundle a reproducible failure report.

The goal is **"for Blood, any language"**: write code in the language you already use, extract a
finite-state model, emit TLA+, and check it with the same native engine. v0.2.0 ships the
TypeScript/JavaScript, Python, Go and Java frontends; more languages are on the
[Roadmap](#roadmap).

<img src="docs/assets/demo.svg" alt="Terminal demo: tla-blood checks examples/Counter.tla (no error, exit 0), examples/Store.tla (NoLostUpdates violated with a 5-state trace, exit 12), and the source examples examples/counter.ts, examples/counter.py, examples/counter.go and examples/Counter.java (no error, exit 0)" width="820">

<div align="center"><sub>Recorded from a real run of the built binary — regenerate with <code>python3 scripts/render-assets.py --bin ./tla-blood</code>.</sub></div>

## What works today

- **Plain TLA+ checking** — `MODULE` headers, `VARIABLES`/`CONSTANTS` (including multi-line
  lists), `ASSUME`, `RECURSIVE`, `LET ... IN`, `CASE`, operator definitions, actions with
  primed variables, functions, records, tuples, sequences, sets, `EXCEPT` (with `@` old-value
  references), quantifiers, `IF/THEN/ELSE`, `UNCHANGED`, `\X`, `\o`, `~>`, `DOMAIN`,
  `[S -> T]` and the standard module prelude (`BOOLEAN`, `Nat`, `Int`, `Len`, `Head`, `Tail`,
  `Append`, `SubSeq`, `Cardinality`, ...).
- **Source-code checking** — `tla-blood check <file>` for TypeScript/JavaScript
  (`.ts/.tsx/.mts/.cts/.js/.jsx/.mjs/.cjs`), Python (`.py`), Go (`.go`) and Java (`.java`).
  One exported function is one atomic step (the tla-ts convention); bounds are inferred from
  initializers, guards and updates, with `@tla:bound` pragmas and `--bound` overrides. The
  generated TLA+ can be printed with `--emit-tla` / `--emit-cfg`.
- **TLC `.cfg` files** — `SPECIFICATION`, `INIT`, `NEXT`, `CONSTANT` bindings, and one or more
  `INVARIANT` entries.
- **Breadth-first exploration** — distinct-state table, parent links, traces from the initial
  state to the violating state.
- **TLC-style reports** — human-readable trace output, or everystate-shaped JSON with `-json`.
- **Reproducible failures** — `--report DIR` writes a self-contained bundle (`report.json`,
  `report.md`, `issue.md`, `spec.tla`, `report.cfg`); `--github-issue` files it through `gh`
  or prints the exact command and a prefilled new-issue URL when `gh` is unavailable.
- **CI-friendly exit codes** — `0` success, `12` safety/invariant violation, `2` usage error,
  `75` evaluation error, `150` parse/read error, `151` configuration error.

## Install

Requires the [Blood](https://github.com/anomalyco/blood) toolchain (v0.0.21 at the time of
writing).

```sh
curl -fsSLO https://github.com/anomalyco/blood/raw/HEAD/tools/install/install.sh
sh install.sh
export PATH="$HOME/.blood/bin:$PATH"

git clone https://github.com/irfndi/tla-blood.git
cd tla-blood
blood build tla_blood.main -o ./tla-blood
```

Every `v*` tag runs the release workflow, which verifies the tag against `package.blood`, runs
the test suite and smoke-checks both examples before attaching a Linux binary
(`tla-blood-v<version>-linux-x86_64`) to a GitHub release with generated notes. See
[Releasing](#releasing).

## Quickstart

### Check a spec that holds

`examples/Counter.tla` counts `n` from 0 to 5 and checks `TypeOK` from `examples/Counter.cfg`:

```console
$ ./tla-blood examples/Counter.tla
Model checking completed. No error has been found.
6 states generated, 6 distinct states found, 0 states left on queue.
$ echo $?
0
```

### Find a bug in a spec

`examples/Store.tla` models two concurrent requests that load, update and save a shared value;
`NoLostUpdates` is violated when both requests read the same initial value. `tla-blood` prints
the shortest violating trace and exits with code `12`:

```console
$ ./tla-blood examples/Store.tla
Error: Invariant NoLostUpdates is violated.
The behavior up to this point is:
State 1: <Initial predicate>
/\ memory = 0
/\ read = ["a" |-> 0, "b" |-> 0]
/\ pc = ["a" |-> "load", "b" |-> "load"]

State 2:
/\ memory = 0
/\ read = ["a" |-> 0, "b" |-> 0]
/\ pc = ["a" |-> "save", "b" |-> "load"]

State 3:
/\ memory = 0
/\ read = ["a" |-> 0, "b" |-> 0]
/\ pc = ["a" |-> "save", "b" |-> "save"]

State 4:
/\ memory = 1
/\ read = ["a" |-> 0, "b" |-> 0]
/\ pc = ["a" |-> "done", "b" |-> "save"]

State 5:
/\ memory = 1
/\ read = ["a" |-> 0, "b" |-> 0]
/\ pc = ["a" |-> "done", "b" |-> "done"]

13 states generated, 12 distinct states found, 4 states left on queue.
$ echo $?
12
```

Add an invariant from the command line — `Counter.tla` also defines `NeverFour`, which is not
listed in its `.cfg`:

```console
$ ./tla-blood examples/Counter.tla --invariant NeverFour
Error: Invariant NeverFour is violated.
The behavior up to this point is:
State 1: <Initial predicate>
/\ n = 0
...
State 5:
/\ n = 4

5 states generated, 5 distinct states found, 1 states left on queue.
$ echo $?
12
```

### Check source code

Point `check` at a TypeScript, JavaScript, Python, Go or Java file. The extractor turns each
exported function into a guarded atomic step, infers bounds for the state variables, emits TLA+
in memory, and runs the same engine:

```console
$ ./tla-blood check examples/counter.ts
Model checking completed. No error has been found.
3 states generated, 3 distinct states found, 0 states left on queue.
$ echo $?
0

$ ./tla-blood check examples/counter.py
Model checking completed. No error has been found.
3 states generated, 3 distinct states found, 0 states left on queue.
$ echo $?
0

$ ./tla-blood check examples/counter.go
Model checking completed. No error has been found.
3 states generated, 3 distinct states found, 0 states left on queue.
$ echo $?
0

$ ./tla-blood check examples/Counter.java
Model checking completed. No error has been found.
3 states generated, 3 distinct states found, 0 states left on queue.
$ echo $?
0
```

A real race in source code is found the same way. `examples/lost_update.ts` (and its Python, Go
and Java twins `examples/lost_update.py`, `examples/lost_update.go`, `examples/lost_update.java`)
exports `read1`/`write1`/`read2`/`write2`, each one atomic step, plus the invariant
`noLostUpdate`:

```console
$ ./tla-blood check examples/lost_update.ts
Error: Invariant noLostUpdate is violated.
The behavior up to this point is:
State 1: <Initial predicate>
/\ shared = 0
/\ r1 = 0
/\ r2 = 0
/\ p1 = 0
/\ p2 = 0

State 2:
/\ shared = 0
/\ r1 = 0
/\ r2 = 0
/\ p1 = 1
/\ p2 = 0

State 3:
/\ shared = 0
/\ r1 = 0
/\ r2 = 0
/\ p1 = 1
/\ p2 = 1

State 4:
/\ shared = 1
/\ r1 = 0
/\ r2 = 0
/\ p1 = 2
/\ p2 = 1

State 5:
/\ shared = 1
/\ r1 = 0
/\ r2 = 0
/\ p1 = 2
/\ p2 = 2

13 states generated, 12 distinct states found, 4 states left on queue.
$ echo $?
12
```

`--emit-tla` shows the model that was checked, and `--emit-cfg` prints the matching config:

```console
$ ./tla-blood check examples/counter.ts --emit-tla
---- MODULE Counter ----
EXTENDS Integers

VARIABLES count
vars == <<count>>

Init == count = 0

increment ==
  /\ ~(count >= 2)
  /\ count' = count + 1

Next == increment

Spec == Init /\ [][Next]_vars

small == count < 3

====

SPECIFICATION Spec
INVARIANT small
CHECK_DEADLOCK FALSE

$ ./tla-blood check examples/counter.py --emit-cfg
SPECIFICATION Spec
INVARIANT small
CHECK_DEADLOCK FALSE
```

The implemented source subset and the known divergences are documented in
[`docs/frontends-notes.md`](docs/frontends-notes.md). Unsupported constructs fail with a
diagnostic instead of silently producing a partial model.

### Reproducible failure reports

`--report DIR` writes a self-contained bundle next to the normal output. `--github-issue` files
it with `gh issue create` when `gh` is available and authenticated; otherwise it prints the
exact command and a prefilled new-issue URL. Works for parse errors, config errors, incomplete
checks and source-mode invariant violations.

```console
$ ./tla-blood examples/Store.tla --report /tmp/tla-blood-report --github-issue
Error: Invariant NoLostUpdates is violated.
...
13 states generated, 12 distinct states found, 4 states left on queue.
Report bundle: /tmp/tla-blood-report/report.json
$ ls /tmp/tla-blood-report
issue.md  report.cfg  report.json  report.md  spec.tla
```

`report.json` carries the tool version, timestamp, spec/cfg, trace and stats; `issue.md` is the
ready-to-file issue body. The bundle contains no environment variables or credentials.

### Machine-readable output

`-json` prints one everystate-shaped object on a single line:

```console
$ ./tla-blood examples/Counter.tla -json
{"status":"ok","generated":6,"distinct":6,"queue":0,"depth":6,"vars":["n"]}

$ ./tla-blood check examples/counter.ts -json
{"status":"ok","generated":3,"distinct":3,"queue":0,"depth":3,"vars":["count"]}
```

Each `trace` entry in a violating result carries an `action` and a `state` map of variable name
to rendered value.

### CLI reference

```text
tla-blood <spec.tla> [--cfg file] [-json] [--invariant NAME] [--max-states N]
                     [--report DIR] [--github-issue] [--repo owner/repo]

tla-blood check <source> [--lang ts|js|py] [--bound NAME=...] [-json]
                         [--invariant NAME] [--max-states N]
                         [--emit-tla] [--emit-cfg]
                         [--report DIR] [--github-issue] [--repo owner/repo]
```

| Flag | Meaning |
| --- | --- |
| `--cfg FILE` | Use `FILE` as the `.cfg`. When omitted, `SPEC.cfg` (replacing the `.tla` suffix) is used if it exists. |
| `-json` | Emit one JSON object with `status`, `name` (violated invariant), `message`, `generated`, `distinct`, `queue`, `depth`, `vars` and `trace`. |
| `--invariant NAME` | Add an invariant on top of the `.cfg` entries. Repeatable. |
| `--max-states N` | Stop after `N` distinct states and report status `incomplete`. |
| `--report DIR` | Write the reproducible report bundle to `DIR` on failure/incomplete results. |
| `--github-issue` | File the report bundle as a GitHub issue via `gh`, with a printed fallback command and URL. |
| `--repo owner/repo` | Repository to use with `--github-issue` (otherwise inferred from the git remote). |
| `--lang ts\|js\|py\|go\|java` | Force the source language instead of inferring it from the extension. |
| `--bound NAME=...` | Override an inferred bound (repeatable); `@tla:bound` works inline in the source. |
| `--emit-tla` | With `check`, print the generated TLA+ module (and config) instead of checking. |
| `--emit-cfg` | With `check`, print only the generated `.cfg`. |
| `-h`, `--help` | Print the usage summary and exit `0`. |

> The built-in `--help` text lists the core-mode flags; the `check` subcommand and the
> source-mode flags above are accepted by the binary. There is no `--version` flag yet; the
> version lives in `package.blood`, is stamped into report bundles, and is carried by git tags
> and releases.

## Examples

| Example | What it models | Invariant | Result | Exit |
| --- | --- | --- | --- | --- |
| [`Counter.tla`](examples/Counter.tla) | `n` counts from 0 to 5 | `TypeOK` (`n \in 0..5`) | 6 states, no error | `0` |
| [`Counter.tla`](examples/Counter.tla) `--invariant NeverFour` | Same counter, extra invariant | `NeverFour` (`n /= 4`) | Violated at state 5 | `12` |
| [`Store.tla`](examples/Store.tla) | Two overlapping load/save requests | `NoLostUpdates` | Violated, 5-state trace, 13 generated / 12 distinct | `12` |
| [`counter.ts`](examples/counter.ts) | Exported `increment` guards a `number` counter | `small` (`count < 3`) | 3 states, no error | `0` |
| [`counter.py`](examples/counter.py) | Same counter in Python with `global` | `small` (`count < 3`) | 3 states, no error | `0` |
| [`lost_update.ts`](examples/lost_update.ts) | Two read/write phases as separate exported steps | `noLostUpdate` | Violated, 5-state trace, 13 generated / 12 distinct | `12` |
| [`lost_update.py`](examples/lost_update.py) | Same race in Python | `no_lost_update` | Violated, 5-state trace, 13 generated / 12 distinct | `12` |
| [`counter.go`](examples/counter.go) | Exported `Increment` guards a Go `int` counter | `Small` (`count < 3`) | 3 states, no error | `0` |
| [`lost_update.go`](examples/lost_update.go) | Same race in Go | `NoLostUpdate` | Violated, 5-state trace, 13 generated / 12 distinct | `12` |
| [`Counter.java`](examples/Counter.java) | `public static` methods with `static` fields | `Small` (`count < 3`) | 3 states, no error | `0` |
| [`lost_update.java`](examples/lost_update.java) | Same race in Java | `noLostUpdate` | Violated, 5-state trace, 13 generated / 12 distinct | `12` |

The deeper end-to-end specs live in [`tests/e2e/`](tests/e2e/): Counter, Queue (ring buffer with
function `EXCEPT`), Peterson mutual exclusion, Ledger (nested quantifiers and multi-point
`EXCEPT`) and QuantifierChoice. `tools/e2e.py` checks every verdict and distinct-state count
against [everystate](https://github.com/mattzcarey/everystate), and
`tools/fuzz_everystate.py` runs deterministic differential fuzzing on generated specs.

## Architecture

```mermaid
flowchart LR
    subgraph Input
        T["examples/*.tla<br/>TLA+ modules"]
        C["examples/*.cfg<br/>SPECIFICATION · INIT · NEXT · INVARIANT"]
        S["source files<br/>TS/JS · Python · Go · Java"]
    end
    subgraph Frontend
        L["lexer.blood<br/>tokenizer"]
        P["parser.blood<br/>recursive descent → ast.blood"]
        F["source frontends<br/>ts · py · go · java frontends → ir.blood → tla_emit.blood"]
    end
    subgraph Engine
        E["eval.blood<br/>relational actions · value.blood"]
        K["checker.blood<br/>BFS · distinct table · invariants · parent links"]
        G["cfg.blood<br/>.cfg reader"]
    end
    subgraph Output
        R["report.blood<br/>TLC-style trace · everystate JSON · report bundle"]
        M["main.blood<br/>CLI flags · exit codes · gh issue filing"]
    end
    T --> L --> P --> K
    E --> K
    C --> G --> K
    P --> E
    K --> R --> M
    S --> F -->|emits TLA+| P
```

A polished SVG version lives at [`docs/assets/architecture.svg`](docs/assets/architecture.svg).
The whole package is plain Blood with no imports: every `.blood` file in `src/` compiles together
into one native binary.

### Layout

| Path | Role |
| --- | --- |
| `src/lexer.blood` | TLA+ tokenizer |
| `src/ast.blood` | Syntax tree |
| `src/parser.blood` | Recursive-descent parser |
| `src/value.blood` | Value model, canonical keys, rendering |
| `src/eval.blood` | Evaluator (values, predicates, actions) |
| `src/checker.blood` | BFS exploration, invariant checking, traces |
| `src/cfg.blood` | `.cfg` reader |
| `src/report.blood` | TLC-style text report and JSON output |
| `src/main.blood` | CLI and report/GitHub-issue channel |
| `src/ir.blood`, `src/tla_emit.blood` | Shared source IR and TLA+ emitter |
| `src/frontend.blood`, `src/build_model.blood` | Model construction and bounds inference |
| `src/ts_frontend.blood`, `src/py_frontend.blood` | TypeScript/JavaScript and Python extractors |
| `src/go_frontend.blood`, `src/java_frontend.blood` | Go and Java extractors |
| `src/frontends.blood` | Source-mode dispatch (`tla-blood check`) |
| `src/tla_blood_tests.blood`, `src/frontend_tests.blood` | Unit and end-to-end tests (`blood test`) |
| `examples/` | `.tla/.cfg` specs and `.ts/.py` source examples |
| `tests/e2e/`, `tools/e2e.py` | Deeper specs and the e2e runner compared with everystate |
| `tools/fuzz_everystate.py` | Deterministic differential fuzzer vs everystate |
| `tools/verify.sh` | Full verification pass (check, test, e2e, optional fuzz) |
| `docs/blood-notes.md`, `docs/frontends-notes.md`, `docs/verification-notes.md` | Implementation notes and limitations |
| `docs/assets/` | Demo, badge and architecture SVGs generated from real runs |
| `scripts/render-assets.py` | Regenerates `docs/assets/*.svg` from a built binary |
| `scripts/release.sh` | Bumps the version, rotates the changelog, tags and pushes |
| `.github/workflows/` | CI (build, test, smoke, asset freshness) and Release (tag → release) |

## Supported TLA+ subset

- **Structure**: `---- MODULE Name ----` ... `====`, `EXTENDS` (standard modules bound through the
  prelude), `VARIABLES` / `VARIABLE`, `CONSTANTS` / `CONSTANT` (multi-line lists allowed),
  `ASSUME`, `RECURSIVE` operator declarations, `LET ... IN`, `CASE`, zero-argument operator
  definitions (`Calls == ...`), parameterised operators (`Load(c) == ...`).
- **Expressions**: integer, boolean and string literals; variables and primed variables (`x'`);
  operator application `Op(a, b)`; function application `f[x]`; record field access `r.a`;
  records `[a |-> 1, b |-> 2]`; tuples `<<a, b>>` and `(a, b)`; sequences; sets `{a, b}`,
  set filters `{x \in S : p}`, set maps `{e : x \in S}`; function constructors
  `[x \in S |-> e]`; function/record updates `[f EXCEPT ![k] = v, !.a = v]` (including `@`
  old-value references); Cartesian product `\X`; function sets `[S -> T]`; `DOMAIN f`.
- **Operators**: `/\`, `\/`, `=>`, `<=>`, `~`, `=`, `/=`, `<`, `<=`, `>`, `>=`, `\in`, `\notin`,
  `\subseteq`, `\cup` / `\union`, `\cap` / `\intersect`, `\`, `..`, `+`, `-`, `*`, `/` / `\div`,
  `%` / `\bmod`, `\o` (sequence concatenation), `IF ... THEN ... ELSE ...`, `CASE`,
  `\E x \in S : p`, `\A x \in S : p`, `UNCHANGED x` (including defined tuple aliases), `~>`,
  and the temporal prefixes/wrappers `[]`, `<>`, `[A]_v` (parsed only, for `SPECIFICATION`).
- **Syntax niceties**: multi-line bulleted conjunctions/disjunctions (including after `IF/ELSE`
  and `CASE` arms), multi-line declaration lists, `\*` line comments and `(* ... *)` block
  comments.
- **Standard prelude**: `BOOLEAN`, `Nat`, `Int`, `Len`, `Head`, `Tail`, `Append`, `SubSeq`,
  `Cardinality` and related standard-module constants and operators are available without
  per-module wiring.
- **Values**: ints, booleans, strings, sets (canonical order and dedupe), sequences, tuples,
  records, and functions; each has a canonical string key used for state deduplication.

### Semantics

- `Init` is evaluated with unbound state variables; `x = e` and `x \in S` bind `x`, so an `Init`
  can describe several initial states.
- `Next` is evaluated in the current state; `x' = e` and `x' \in S` bind the next value of `x`.
  A variable not assigned in a step keeps its current value (TLA+ stuttering).
- Breadth-first search keeps a `Map<str, u64>` from canonical state key to node, tracks parent
  links for traces, and checks invariants as each new state is discovered.
- Traces start at the initial state and end at the violating state.
- Quantifiers collect every satisfying outcome (`\E`) and check every outcome (`\A`), so a
  quantified action can produce multiple successors.

## Development

```sh
blood check                         # type/ownership check
blood test                          # unit + end-to-end tests (26 passing)
blood build tla_blood.main -o ./tla-blood
python3 scripts/render-assets.py --bin ./tla-blood   # refresh docs/assets
tools/verify.sh                     # check + test + e2e suite + optional everystate fuzz
```

CI runs the same commands, smoke-checks both examples (asserting `Counter` exits `0` and `Store`
exits `12`), and fails if `docs/assets/` differs from what the current binary produces.

## Releasing

Versions follow [SemVer](https://semver.org/) and start at `v0.0.1`. The release flow is
deliberately small and needs no Node tooling:

- **Single source of truth**: the `version` field in `package.blood`.
- **Changelog**: [`CHANGELOG.md`](CHANGELOG.md) in [Keep a Changelog](https://keepachangelog.com/) format.
- **Next release**: `scripts/release.sh <version>` bumps `package.blood`, rotates the changelog
  from `## [Unreleased]`, commits `chore(release): v<version>`, creates the annotated tag and
  pushes `main` and the tag.
- **Publishing**: pushing a `v*` tag triggers `.github/workflows/release.yml`, which verifies the
  tag matches `package.blood`, runs `blood check` / `blood test`, smoke-tests both examples, builds
  the binary, and opens a GitHub release with generated notes and the Linux binary attached.

(Changesets were evaluated and rejected: this repository is a Blood package, not an npm package,
so changesets would need a synthetic `package.json` duplicating the version and would not publish
or attach the native binary.)

### Cutting the v0.2.0 release after merge

```sh
git checkout main
git pull --ff-only
git tag -a v0.2.0 -m "tla-blood v0.2.0"
git push origin v0.2.0
# .github/workflows/release.yml creates the GitHub release with generated notes.
# Without Actions: gh release create v0.2.0 --title "tla-blood v0.2.0" --generate-notes --verify-tag
```

## Roadmap

- **v0.1.0 — source frontends (shipped)**: TypeScript/JavaScript and Python extraction behind
  `tla-blood check <file>`, bounds inference, `--emit-tla`, the `--report` bundle and
  `--github-issue` channel, and the differential everystate fuzz/e2e suite.
- **v0.2.0 — Go and Java, broader TLA+ (shipped)**: Go and Java extractors on the shared IR;
  `LET ... IN`, `CASE`, `ASSUME`, `RECURSIVE`, `\X`, `[S -> T]`, `DOMAIN`, `\o`, `~>`, `@` in
  `EXCEPT`, temporal `[]`/`<>`, `.cfg` `CONSTANT` bindings, the standard module prelude, and
  bullet-boundary fixes for `IF/ELSE` and `CASE`.
- **Next — more languages**: C#, PHP, Rust, Ruby, C++, then Kotlin and Swift, in the same
  `extract → IR → TLA+ → engine` pipeline.
- **Next — broader TLA+**: `CHOOSE`, `SUBSET`, `UNION`, operator parameters, `--depth`,
  `--continue`, deadlock checking, graph dumps.
- **Later — liveness and scale**: fairness checking (`[]<>`, `~>`, `WF_`, `SF_`), `SYMMETRY` /
  `VIEW` / `ALIAS`, parallel workers, and less clone-heavy evaluation.

Not planned: a Java TLC dependency. Validation compares against
[everystate](https://github.com/mattzcarey/everystate) or against `tla-blood` itself.

## Acknowledgements

Inspired by [everystate](https://github.com/mattzcarey/everystate) (a fast TLA+ checker in Rust)
and [tla-ts](https://github.com/aidenybai/tla-ts) (TypeScript → TLA+ with a built-in checker),
built on [Blood](https://blood-lang.org).

## License

[PolyForm Noncommercial License 1.0.0](LICENSE) — free to use for non-commercial purposes.

Commercial or monetizing use requires a paid commercial license from
Irfandi M <join.mantap@gmail.com>.

Third-party material, including any vendored corpus, keeps its own license.
