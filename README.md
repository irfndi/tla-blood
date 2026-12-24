<div align="center">

<img src="docs/assets/badges.svg" alt="tla-blood badges: version v0.0.1, language Blood 0.0.21, license MIT, status pre-alpha" width="430">

# tla-blood

**A TLA+ model checker written in [Blood](https://blood-lang.org) — no JVM, no TLC.**

</div>

`tla-blood` reads plain `.tla` modules and TLC `.cfg` files, explores every reachable state
breadth-first with a distinct-state table, and reports invariant violations with a TLC-style
counterexample trace and exit code `12`.

The long-term goal is **"for Blood, any language"**: extract a finite-state model from source
code in the language you already write, emit TLA+, and check it with the same native engine.
This release ships the first half — the TLA+ checker — and the multi-language frontends are
being built in parallel (see [Roadmap](#roadmap)).

<img src="docs/assets/demo.svg" alt="Terminal demo: tla-blood checks examples/Counter.tla (no error, exit 0) and examples/Store.tla (NoLostUpdates violated with a 5-state trace, exit 12)" width="820">

<div align="center"><sub>Recorded from a real run of the built binary — regenerate with <code>python3 scripts/render-assets.py --bin ./tla-blood</code>.</sub></div>

## What works today

- **Plain TLA+ checking** — `MODULE` headers, `VARIABLES`, operator definitions, actions with
  primed variables, functions, records, tuples, sequences, sets, `EXCEPT`, quantifiers,
  `IF/THEN/ELSE`, and `UNCHANGED`.
- **TLC `.cfg` files** — `SPECIFICATION`, `INIT`, `NEXT`, and one or more `INVARIANT` entries.
- **Breadth-first exploration** — distinct-state table, parent links, traces from the initial
  state to the violating state.
- **TLC-style reports** — human-readable trace output, or everystate-shaped JSON with `-json`.
- **CI-friendly exit codes** — `0` success, `12` safety/invariant violation, `2` usage error,
  `75` evaluation error, `150` parse error, `151` configuration error.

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

### Find a bug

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

### Machine-readable output

`-json` prints one everystate-shaped object on a single line:

```console
$ ./tla-blood examples/Counter.tla -json
{"status":"ok","generated":6,"distinct":6,"queue":0,"depth":6,"vars":["n"]}

$ ./tla-blood examples/Store.tla -json
{"status":"invariant","name":"NoLostUpdates","message":"Invariant violation","generated":13,"distinct":12,"queue":4,"depth":5,"vars":["memory","read","pc"],"trace":[{"action":null,"state":{"memory":"0","read":"[\"a\" |-> 0, \"b\" |-> 0]","pc":"[\"a\" |-> \"load\", \"b\" |-> \"load\"]"}}, ...]}
```

Each `trace` entry carries an `action` and a `state` map of variable name to rendered value.

### CLI reference

```text
tla-blood <spec.tla> [--cfg file] [-json] [--invariant NAME] [--max-states N]
```

| Flag | Meaning |
| --- | --- |
| `--cfg FILE` | Use `FILE` as the `.cfg`. When omitted, `SPEC.cfg` (replacing the `.tla` suffix) is used if it exists. |
| `-json` | Emit one JSON object with `status`, `name` (violated invariant), `message`, `generated`, `distinct`, `queue`, `depth`, `vars` and `trace`. |
| `--invariant NAME` | Add an invariant on top of the `.cfg` entries. Repeatable. |
| `--max-states N` | Stop after `N` distinct states and report status `incomplete`. |
| `-h`, `--help` | Print usage and exit `0`. |

> The binary does not expose a `--version` flag yet; the version lives in `package.blood` and is
> carried by git tags and releases. Wiring `--version` into the CLI is tracked in the roadmap.

## Planned: check source code, not just specs

The tla-ts-style half of tla-blood is **not in this release**. The design is complete and the
frontends are in progress on `feat/vertical-slice`; nothing below works in `v0.0.1` yet.

```sh
# PLANNED — not available in v0.0.1
tla-blood check counter.ts     # extract a model from source, check it, print a trace
tla-blood check counter.ts --emit-tla   # show the generated TLA+ and bounds
```

The plan is to extract a finite-state model from an exported function (one function call = one
atomic step, the tla-ts convention), infer bounds, emit TLA+ that the same `src/` engine checks,
and keep every extraction deterministic. Target languages, in rollout order:

| Tier | Languages |
| --- | --- |
| In progress | TypeScript, JavaScript, Python |
| Next | Go, Java, C#, PHP, Rust, Ruby, C++ |
| Later | Kotlin, Swift |

The design handoff (IR, extraction rules, bounds, samples for Python and Go) lives in the crew
artifacts; the implementation will land as its own PR and this section will be updated when
the commands exist.

## Examples

| Spec | What it models | Invariant | Result | Exit |
| --- | --- | --- | --- | --- |
| [`Counter.tla`](examples/Counter.tla) | `n` counts from 0 to 5 | `TypeOK` (`n \in 0..5`) | 6 states, no error | `0` |
| [`Counter.tla`](examples/Counter.tla) `--invariant NeverFour` | Same counter, extra invariant | `NeverFour` (`n /= 4`) | Violated at state 5 | `12` |
| [`Store.tla`](examples/Store.tla) | Two overlapping load/save requests | `NoLostUpdates` | Violated, 5-state trace, 13 generated / 12 distinct | `12` |

## Architecture

```mermaid
flowchart LR
    subgraph Input
        T["examples/*.tla<br/>TLA+ modules"]
        C["examples/*.cfg<br/>SPECIFICATION · INIT · NEXT · INVARIANT"]
        S["source files<br/>(planned: top-10 languages)"]
    end
    subgraph Frontend
        L["lexer.blood<br/>tokenizer"]
        P["parser.blood<br/>recursive descent → ast.blood"]
        F["source frontends<br/>(planned: extract → IR → TLA+)"]
    end
    subgraph Engine
        E["eval.blood<br/>relational actions · value.blood"]
        K["checker.blood<br/>BFS · distinct table · invariants · parent links"]
        G["cfg.blood<br/>.cfg reader"]
    end
    subgraph Output
        R["report.blood<br/>TLC-style trace · everystate JSON"]
        M["main.blood<br/>CLI flags · exit codes"]
    end
    T --> L --> P --> K
    E --> K
    C --> G --> K
    P --> E
    K --> R --> M
    S -.->|planned| F -.->|emits TLA+| P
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
| `src/main.blood` | CLI |
| `src/tla_blood_tests.blood` | Unit and end-to-end tests (`blood test`) |
| `examples/` | `Counter.tla/.cfg` and `Store.tla/.cfg` |
| `docs/blood-notes.md` | What Blood 0.0.21 could and could not do while building this |
| `docs/assets/` | Demo, badge and architecture SVGs generated from real runs |
| `scripts/render-assets.py` | Regenerates `docs/assets/*.svg` from a built binary |
| `scripts/release.sh` | Bumps the version, rotates the changelog, tags and pushes |
| `.github/workflows/` | CI (build, test, smoke, asset freshness) and Release (tag → release) |

## Supported TLA+ subset

- **Structure**: `---- MODULE Name ----` ... `====`, `EXTENDS` (ignored), `VARIABLES` / `VARIABLE`,
  zero-argument operator definitions (`Calls == ...`), parameterised operators (`Load(c) == ...`).
- **Expressions**: integer, boolean and string literals; variables and primed variables (`x'`);
  operator application `Op(a, b)`; function application `f[x]`; record field access `r.a`;
  records `[a |-> 1, b |-> 2]`; tuples `<<a, b>>` and `(a, b)`; sequences; sets `{a, b}`,
  set filters `{x \in S : p}`, set maps `{e : x \in S}`; function constructors
  `[x \in S |-> e]`; function/record updates `[f EXCEPT ![k] = v, !.a = v]`.
- **Operators**: `/\`, `\/`, `=>`, `<=>`, `~`, `=`, `/=`, `<`, `<=`, `>`, `>=`, `\in`, `\notin`,
  `\subseteq`, `\cup` / `\union`, `\cap` / `\intersect`, `..`, `+`, `-`, `*`, `/` / `\div`,
  `%` / `\bmod`, `IF ... THEN ... ELSE ...`, `\E x \in S : p`, `\A x \in S : p`,
  `UNCHANGED x`, and the temporal wrappers `[A]_v` / `[]` (parsed only, for `SPECIFICATION`).
- **Syntax niceties**: multi-line bulleted conjunctions/disjunctions, `\*` line comments and
  `(* ... *)` block comments.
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

## Development

```sh
blood check                         # type/ownership check
blood test                          # unit + end-to-end tests (12 passing)
blood build tla_blood.main -o ./tla-blood
python3 scripts/render-assets.py --bin ./tla-blood   # refresh docs/assets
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

### Cutting the first release after merge

```sh
git checkout main
git pull --ff-only
git tag -a v0.0.1 -m "tla-blood v0.0.1"
git push origin v0.0.1
# .github/workflows/release.yml creates the GitHub release with generated notes.
# Without Actions: gh release create v0.0.1 --title "tla-blood v0.0.1" --generate-notes --verify-tag
```

## Roadmap

- **v0.0.x — plain TLA+**: source frontends for the top-10 languages (TS/JS, Python first) behind
  `tla-blood check <file>`, `--emit-tla`, bounds inference, differential testing against
  everystate, and a reproducible `--report` bundle with `--github-issue` filing.
- **Next — broader TLA+**: `LET ... IN`, `CASE`, `CHOOSE`, `\o`, `SUBSET`, `UNION`, operator
  parameters, `--depth`, `--continue`, deadlock checking, graph dumps.
- **Later — liveness and scale**: fairness (`[]<>`, `~>`, `WF_`, `SF_`), `SYMMETRY` / `VIEW` /
  `ALIAS`, parallel workers, and less clone-heavy evaluation.

Not planned: a Java TLC dependency. Validation compares against
[everystate](https://github.com/mattzcarey/everystate) or against `tla-blood` itself.

## Acknowledgements

Inspired by [everystate](https://github.com/mattzcarey/everystate) (a fast TLA+ checker in Rust)
and [tla-ts](https://github.com/aidenybai/tla-ts) (TypeScript → TLA+ with a built-in checker),
built on [Blood](https://blood-lang.org).

## License

[MIT](LICENSE)
