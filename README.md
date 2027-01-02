<div align="center">

<img src="docs/assets/badges.svg" alt="tla-blood badges: version v0.3.0, language Blood 0.0.30, license MIT, status pre-alpha" width="598">

# tla-blood

**A TLA+ model checker written in [Blood](https://blood-lang.org) — no JVM, no TLC.**

</div>

`tla-blood` checks plain `.tla` modules with TLC `.cfg` files, and extracts finite-state
models directly from source code in the top-10 languages: TypeScript/JavaScript, Python, Go,
Java, Ruby, C#, C++, Rust and PHP. It explores every reachable state breadth-first with a
distinct-state table, reports invariant violations with a TLC-style counterexample trace and exit
code `12`, and can bundle a reproducible failure report.

The goal is **"for Blood, any language"**: write code in the language you already use, extract a
finite-state model, emit TLA+, and check it with the same native engine. v0.3.0 ships all ten
frontends on one shared IR, PlusCal translation, liveness and fairness checking, and a
6,623-config TLA+ benchmark corpus; the checker matches everystate exactly on 98.2% of the
3,486 oracle-comparable configs (see [Benchmark corpus](#benchmark-corpus)).

<img src="docs/assets/demo.svg" alt="Terminal demo: tla-blood checks examples/Counter.tla (no error, exit 0), examples/Store.tla (NoLostUpdates violated with a 5-state trace, exit 12), and the source examples counter.ts, counter.py, counter.go, Counter.java, counter.cs, counter.cpp, counter.rs, counter.php and counter.rb (no error, exit 0)" width="820">

<div align="center"><sub>Recorded from a real run of the built binary — regenerate with <code>python3 scripts/render-assets.py --bin ./tla-blood</code>.</sub></div>

## What works today

- **Plain TLA+ checking** — `MODULE` headers, `VARIABLES`/`CONSTANTS` (including multi-line
  lists), `ASSUME`, `RECURSIVE`, `LET ... IN`, `CASE`, operator definitions, actions with
  primed variables, functions, records, tuples, sequences, sets, `EXCEPT` (with `@` old-value
  references), quantifiers with multi-name binders (`\A x, y \in S`), `IF/THEN/ELSE`,
  `UNCHANGED`, `#`, `\X`, `\o`, `DOMAIN`, `[S -> T]`, `CHOOSE`, `LAMBDA`,
  `INSTANCE ... WITH`, `EXTENDS` of sibling modules, `SPECIFICATION` written as a formula,
  and the standard module prelude (`BOOLEAN`, `Nat`, `Int`, `Len`, `Head`, `Tail`,
  `Append`, `SubSeq`, `Cardinality`, Bags operators, ...).
- **Liveness and fairness** — `PROPERTY`/`PROPERTIES` entries are checked on the reachable state
  graph for `[]`, `<>`, `[]<>`, `<>[]`, `~>`, quantified temporal formulas, conjunctions and
  `WF_`/`SF_` fairness; a violation prints a lasso trace with `loopTo` and exits `13`. Safety
  action properties such as `[][A]_vars` are checked as safety properties.
- **TLC `.cfg` files** — `SPECIFICATION`, `INIT`, `NEXT`, `CONSTANT` bindings, `INVARIANT`,
  `PROPERTY`/`PROPERTIES`, `CONSTRAINT`, `ACTION_CONSTRAINT`, `VIEW`, `SYMMETRY`, `ALIAS`
  and `CHECK_DEADLOCK`.
- **PlusCal** — `(* --algorithm ... *)` blocks (P and C syntax) are translated to TLA+ before
  checking; `tla-blood pcal` writes the translation into the spec.
- **Simulation, generation and graph dumps** — `-simulate`, `-generate`, `-depth`, `-seed`,
  `-continue`, `-coverage`, `-tool`, `-dump dot|projected:VAR FILE`, and parallel successor
  evaluation with `-workers N|auto`.
- **Source-code checking** — `tla-blood check <file>` for TypeScript/JavaScript
  (`.ts/.tsx/.mts/.cts/.js/.jsx/.mjs/.cjs`), Python (`.py`), Go (`.go`), Java (`.java`), C#
  (`.cs`), C++ (`.cpp/.cc/.cxx`), Rust (`.rs`), PHP (`.php`) and Ruby (`.rb`). One exported
  function is one atomic step (the tla-ts convention); bounds are inferred from initializers,
  guards and updates, with `@tla:bound` pragmas and `--bound` overrides. The generated TLA+ can
  be printed with `--emit-tla` / `--emit-cfg`.
- **Breadth-first exploration** — distinct-state table, parent links, traces from the initial
  state to the violating state; `-workers N|auto` evaluates a BFS batch's successors in parallel
  without changing the result.
- **TLC-style reports** — human-readable trace output, or everystate-shaped JSON with `-json`.
- **Reproducible failures** — `--report DIR` writes a self-contained bundle (`report.json`,
  `report.md`, `issue.md`, `spec.tla`, `report.cfg`); `--github-issue` files it through `gh`
  or prints the exact command and a prefilled new-issue URL when `gh` is unavailable.
- **CI-friendly exit codes** — `0` success, `2` usage error, `10` assumption false or
  postcondition failure, `11` deadlock, `12` safety/invariant violation, `13` temporal property
  violation, `14` assert failure, `75` evaluation error, `124` incomplete (max-states or depth
  limit), `150` parse/read/semantic error, `151` configuration error, `255` source model
  rejected by a frontend diagnostic.

## Install

### Build from source

Requires the [Blood](https://github.com/anomalyco/blood) toolchain (v0.0.30 at the time of
writing). The checked-in `install.sh` is a copy of Blood's own toolchain installer pinned to the
same version (`BLOOD_PINNED_VERSION="0.0.30"`), so `sh install.sh` without `--version` installs
exactly what CI, the release workflow and the docs use; the upstream copy works the same way:

```sh
curl -fsSLO https://github.com/anomalyco/blood/raw/HEAD/tools/install/install.sh
sh install.sh --version 0.0.30
export PATH="$HOME/.blood/bin:$PATH"

git clone https://github.com/irfndi/tla-blood.git
cd tla-blood
BLOOD_CC="$PWD/scripts/blood-cc.sh" blood build tla_blood.main -o ./tla-blood
./tla-blood --version
```

`scripts/blood-cc.sh` guards the build against the known Clang 23.1.0–23.1.7 loop-vectorization
miscompile at `-O2`/`-O3` (which `blood build` uses by default): for those drivers it compiles
with `-fno-vectorize -fno-slp-vectorize`, and passes every other Clang (16+, including 23.1.8+)
through unchanged. CI and the release workflow build through it.

### Prebuilt binary

Every release attaches a Linux x86_64 binary (`tla-blood-v<version>-linux-x86_64`):

```sh
curl -fsSL -o tla-blood https://github.com/irfndi/tla-blood/releases/download/v0.3.0/tla-blood-v0.3.0-linux-x86_64
chmod +x tla-blood
./tla-blood --version
```

Every `v*` tag runs the release workflow, which verifies the tag against `package.blood`, runs
the test suite and smoke-checks both examples before attaching the binary to a GitHub release
with generated notes. See [Releasing](#releasing).

## Quickstart

The default output starts with a TLC-compatible preamble (versions, parse and start lines) and
ends with the distinct-state counts, graph depth and wall time; the snippets below keep the
lines that matter.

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

State 2: <Next line 18, col 9 to line 18, col 44 of module Store>
/\ memory = 0
/\ read = ["a" |-> 0, "b" |-> 0]
/\ pc = ["a" |-> "save", "b" |-> "load"]

State 3: <Next line 18, col 9 to line 18, col 44 of module Store>
/\ memory = 0
/\ read = ["a" |-> 0, "b" |-> 0]
/\ pc = ["a" |-> "save", "b" |-> "save"]

State 4: <Next line 18, col 9 to line 18, col 44 of module Store>
/\ memory = 1
/\ read = ["a" |-> 0, "b" |-> 0]
/\ pc = ["a" |-> "done", "b" |-> "save"]

State 5: <Next line 18, col 9 to line 18, col 44 of module Store>
/\ memory = 1
/\ read = ["a" |-> 0, "b" |-> 0]
/\ pc = ["a" |-> "done", "b" |-> "done"]

13 states generated, 12 distinct states found, 4 states left on queue.
The depth of the complete state graph search is 5.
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
State 5: <Next line 6, col 9 to line 6, col 28 of module Counter>
/\ n = 4

5 states generated, 5 distinct states found, 1 states left on queue.
$ echo $?
12
```

### Read a violation trace

A text violation always prints `Error: Invariant NAME is violated.` (or `temporal property
NAME` for liveness), then `The behavior up to this point is:` followed by the trace from State 1
(`<Initial predicate>`) to the violating state. Each entry is one state, labelled with the
`Next` action clause that produced it (`<Next line ..., col ... of module ...>`), listing every
state variable as `/\ var = value`. The last state is the one that breaks the property; the
counts line below it reports generated/distinct states. A liveness violation is a lasso: the
JSON result adds `loopTo` (the trace index the loop returns to) and exits `13` instead of `12`.

### Choose workers

`-workers N|auto` sets how many workers evaluate the successors of a BFS batch in parallel.
The default is `auto`: `min(3, cores)`, or `min(2, cores)` when the process address-space
limit is 1.5 GiB or less, falling back to 1 for specs that use TLC registers or side-effecting
builtins. The explored states, distinct count, depth and printed trace are identical for every
worker count (covered by an e2e test across 1, 2 and 4 workers); `-workers 1` forces the
sequential path and `-workers 0` is rejected as a usage error.

### Where reports land

`--report DIR` writes `report.json`, `report.md`, `issue.md`, `spec.tla` and `report.cfg`
into `DIR` (created if missing) when the result is a violation, incomplete check, or setup
error; a passing check writes nothing. The normal output ends with
`Report bundle: DIR/report.json`, and `-json` carries the same path in its `"report"` field.
`--github-issue` without `--report` uses `./tla-blood-report`. If the directory cannot be
created, the check still prints its result and reports `Error: could not create report
directory` on stderr.

### Check source code

Point `check` at a source file in any of the top-10 languages. The extractor turns each exported
function into a guarded atomic step, infers bounds for the state variables, emits TLA+ in memory,
and runs the same engine:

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

The new v0.3.0 frontends take the same command — Ruby, C#, C++, Rust and PHP:

```console
$ ./tla-blood check examples/counter.rb
Model checking completed. No error has been found.
3 states generated, 3 distinct states found, 0 states left on queue.
$ echo $?
0

$ ./tla-blood check examples/counter.cs
Model checking completed. No error has been found.
3 states generated, 3 distinct states found, 0 states left on queue.
$ echo $?
0

$ ./tla-blood check examples/counter.cpp
Model checking completed. No error has been found.
3 states generated, 3 distinct states found, 0 states left on queue.
$ echo $?
0

$ ./tla-blood check examples/counter.rs
Model checking completed. No error has been found.
3 states generated, 3 distinct states found, 0 states left on queue.
$ echo $?
0

$ ./tla-blood check examples/counter.php
Model checking completed. No error has been found.
3 states generated, 3 distinct states found, 0 states left on queue.
$ echo $?
0
```

What each extractor reads as state:

| Language | State and constants | Exported steps | Notes |
| --- | --- | --- | --- |
| Ruby (`.rb`) | top-level `$globals`, uppercase constants; one `# @tla:model` class with `@ivars` | `def` methods; `name?` boolean readers as invariants | `return if` guards; `examples/counter.rb`, `examples/lost_update.rb` |
| C# (`.cs`) | `static` fields and auto-properties, `const`/`static readonly` | `public static` methods | switch → `If`; `async`/`lock`/`Thread` → `E_CONCURRENCY` |
| C++ (`.cpp`) | namespace variables, `const`/`constexpr`, `#define` literal macros | free functions | whitelisted includes, braces/vector initializers |
| Rust (`.rs`) | `static mut` and `static X: AtomicI32 = AtomicI32::new(..)`, `const` | `pub fn` | `load`/`store`/`fetch_add`/`fetch_sub`/`swap`, tail expressions |
| PHP (`.php`) | top-level `$vars`, `global`, `const`/`define` | functions | `===`/`!==`, `assert` |

A real race in source code is found the same way. `examples/lost_update.ts` and its twins in every
frontend (`examples/lost_update.py`, `.go`, `.java`, `.cs`, `.cpp`, `.rs`, `.php`, `.rb`) export
`read1`/`write1`/`read2`/`write2`, each one atomic step, plus the invariant `noLostUpdate`
(`NoLostUpdate` in C#/Java, `no_lost_update` in Ruby):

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

Every twin reports the same 5-state trace, `13 states generated, 12 distinct states found` and
exit code `12`.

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
exact command and a prefilled new-issue URL. Works for invariant violations, incomplete checks,
and parse, semantic and config setup errors, in both TLA+ and `check` source mode.

```console
$ ./tla-blood examples/Store.tla --report /tmp/tla-blood-report --github-issue
Error: Invariant NoLostUpdates is violated.
...
13 states generated, 12 distinct states found, 4 states left on queue.
Report bundle: /tmp/tla-blood-report/report.json
$ ls /tmp/tla-blood-report
issue.md  report.cfg  report.json  report.md  spec.tla
```

`report.json` carries the tool version, timestamp, spec/cfg, trace and stats; `report.md` is the
human-readable version and `issue.md` the ready-to-file issue body. The bundle contains no
environment variables or credentials.

### Machine-readable output

`-json` prints one everystate-shaped object on a single line:

```console
$ ./tla-blood examples/Counter.tla -json
{"status":"ok","generated":6,"distinct":6,"queue":0,"depth":6,"vars":["n"]}

$ ./tla-blood check examples/counter.ts -json
{"status":"ok","generated":3,"distinct":3,"queue":0,"depth":3,"vars":["count"]}
```

Fields: `status` (`ok`, `invariant`, `liveness`, `deadlock`, `incomplete`, `error`,
`assumption`, or `setup-error` for a parse/semantic/config setup failure with `kind` and
`message`), `name` and `message` when present, `generated`, `distinct`, `queue`, `depth`,
`vars`, an optional `report` path, `warnings`, and for a violation a `trace` array whose
entries each carry an `action` and a `state` map of variable name to rendered value. Liveness
results add `loopTo`; `-continue` adds a `violations` array. `-simulate` and `-generate`
report `mode`, `traces`, `seed` and `aril` with `distinct`/`queue` set to `-1`.

### CLI reference

```text
tla-blood <spec.tla> [options]
tla-blood check <source> [options]
tla-blood pcal [options] <spec.tla>
tla-blood conform -trace TRACE <spec.tla>
```

`tla-blood --help` prints the option summary, `tla-blood --version` prints `tla-blood 0.3.0`.
`tla-blood java <classpath> tlc2.TLC <options> <spec>` is unwrapped to the same core options so
existing TLC command lines work. Every user error prints one `Error: ...` line (usage errors add
the usage summary) and exits with a documented code; malformed values such as `--max-states 0`,
`-depth 0`, `-workers 0`, `--recursion-limit 0`, a zero `-simulate`/`-generate` count, an
invalid `--lang` or an unknown option exit `2`.

Core flags:

| Flag | Meaning |
| --- | --- |
| `--cfg FILE` | Use `FILE` as the `.cfg` (`-config` and `--config` are aliases). When omitted, `SPEC.cfg` (replacing the `.tla` suffix) is used if it exists. |
| `-json`, `--json` | Emit one JSON object with `status`, `name` (violated property), `message`, `generated`, `distinct`, `queue`, `depth`, `vars`, `trace` and `report` when a bundle was written. |
| `--invariant NAME` | Add an invariant on top of the `.cfg` entries. Repeatable. |
| `--max-states N` | Stop after `N` distinct states and report status `incomplete` (exit `124`). |
| `--recursion-limit N` | Set the evaluator's recursion budget to `N` levels explicitly; overrides the default 1000-level cap. Without the flag the budget is lowered when the hard process stack limit is too small to support 1000 levels (512 KB budgeted per level), so small-stack hosts still fail cleanly. Keep the hard stack limit at `unlimited` or at least 512 MB for deep-recursion specs. |
| `--report DIR` | Write the reproducible report bundle to `DIR` on failure/incomplete results. |
| `--github-issue` | File the report bundle as a GitHub issue via `gh`, with a printed fallback command and URL. |
| `--repo owner/repo` | Repository to use with `--github-issue` (otherwise inferred from the git remote). |
| `-version`, `--version` | Print `tla-blood <version>` and exit `0`. |
| `-h`, `-help`, `--help` | Print the usage summary and exit `0`. |

Source-check flags:

| Flag | Meaning |
| --- | --- |
| `--lang LANG` | Force the source language instead of inferring it from the extension: `ts\|js\|py\|go\|java\|cs\|cpp\|rust\|php\|rb` (`csharp`, `cxx`, `rs`, `ruby` are accepted aliases; `tla` forces TLA+ mode). Any other value is a usage error (exit `2`). |
| `--bound NAME=...` | Override an inferred bound (repeatable); `@tla:bound` works inline in the source. |
| `--emit-tla` | With `check`, print the generated TLA+ module instead of checking. |
| `--emit-cfg` | With `check`, print the generated `.cfg` (both flags print the module then its `.cfg`). |
| `--allow-import` | Allow imports in the source model instead of rejecting them with `E_IMPORT`. |

TLC / everystate compatibility flags:

| Flag | Meaning |
| --- | --- |
| `-workers N\|auto` | Parallel successor evaluation on the states of a BFS batch. Default is auto (`min(3, cores)`, or `min(2, cores)` under a 1.5 GiB address-space limit), falling back to 1 for specs using TLC registers or side-effecting builtins; `-workers 1` forces the sequential path. Results are identical for every worker count. |
| `-deadlock` | Do not report states with no successors as deadlocks (TLC/everystate semantics; deadlock exit code is 11). |
| `-depth N` | Cap the search or simulation depth at `N` levels (simulation default 100); a capped search reports `incomplete` (exit `124`). |
| `-simulate [num=N]` | Random-walk simulation of `N` traces (default 1000) with `-depth`, checking invariants and deadlocks; also accepts `file=PATH`. |
| `-generate [num=N]` | TLC's generator mode framing for random behaviours (`mode: "generate"`, reports as implemented via one random successor per step). |
| `-seed N` | Seed random simulation/generation; the same seed repeats the run (`-aril N` is the everystate ARIL selector). |
| `-continue` | Report every invariant violation and keep searching; exits with the violation code (`12`) when any violation was found. |
| `-tool` | Wrap output in TLC's `@!@!@STARTMSG`/`@!@!@ENDMSG` framing (cannot be combined with `-json`, exit `2`). |
| `-coverage [MIN]` | Record per-label coverage (label, init flag, distinct/generated counts) in the JSON result. |
| `-dump [dot\|projected:VAR] FILE` | Write the explored state graph as DOT or a value-projected JSON graph. |
| `-DTLA-Library=DIR` or `-DTLA-Library DIR` | Add `DIR` (or a `:`-separated list) to the TLA+ module library search path. |
| `-XmxSIZE` | Validated as a heap size (exit `2` when malformed), then ignored with a warning: there is no JVM heap to size. |
| `-store`, `-lncheck`, `-fp`, `-metadir` | Accepted and ignored (TLC/everystate compatibility); `-store sqlite:...` exits `2` because this build has no SQLite state store. |
| `-checkDeadlock`, `-frame`, `-github`, `-strictThrows`, `-calls` | Accepted tla-ts/everystate aliases (no effect on the native engine, except `-github` which enables `--github-issue`). |
| `-dfid`, `-fpmem`, `-maxSetSize`, `-view`, `-difftrace`, `-postCondition`, `-inv` | Accepted with a warning on stderr that the option has no effect in tla-blood. |
| unknown flags | Print `Error: unknown option '...'` plus the usage summary and exit `2`. |

Subcommands: `pcal [options] SPEC.tla` translates a PlusCal algorithm into explicit TLA+ in place
(exit `1` on a translation error); `conform -trace TRACE SPEC` and `test PATH|GLOB ...` are
small compatibility entry points for trace conformance and batch checking.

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
| [`counter.rb`](examples/counter.rb) | Ruby counter | `small` (`count < 3`) | 3 states, no error | `0` |
| [`lost_update.rb`](examples/lost_update.rb) | Same race in Ruby | `no_lost_update` | Violated, 5-state trace, 13 generated / 12 distinct | `12` |
| [`counter.cs`](examples/counter.cs) | C# `static` field with a `public static` step | `Small` (`count < 3`) | 3 states, no error | `0` |
| [`lost_update.cs`](examples/lost_update.cs) | Same race in C# | `NoLostUpdate` | Violated, 5-state trace, 13 generated / 12 distinct | `12` |
| [`counter.cpp`](examples/counter.cpp) | C++ namespace variable with a free function | `small` (`count < 3`) | 3 states, no error | `0` |
| [`lost_update.cpp`](examples/lost_update.cpp) | Same race in C++ | `noLostUpdate` | Violated, 5-state trace, 13 generated / 12 distinct | `12` |
| [`counter.rs`](examples/counter.rs) | Rust `static` atomic counter | `small` (`count < 3`) | 3 states, no error | `0` |
| [`lost_update.rs`](examples/lost_update.rs) | Same race in Rust | `noLostUpdate` | Violated, 5-state trace, 13 generated / 12 distinct | `12` |
| [`counter.php`](examples/counter.php) | PHP top-level `$count` counter | `small` (`count < 3`) | 3 states, no error | `0` |
| [`lost_update.php`](examples/lost_update.php) | Same race in PHP | `noLostUpdate` | Violated, 5-state trace, 13 generated / 12 distinct | `12` |

The deeper end-to-end specs live in [`tests/e2e/`](tests/e2e/) (477 `.tla` specs, 261
`tools/e2e.py` cases) covering every TLA+ feature above: Counter, Queue (ring buffer with
function `EXCEPT`), Peterson mutual exclusion, Ledger (nested quantifiers and multi-point
`EXCEPT`), QuantifierChoice, liveness and fairness lassos, PlusCal translations, symmetry/VIEW/
ALIAS, source frontends and the CLI contract. `tools/e2e.py` checks verdicts and distinct-state
counts against [everystate](https://github.com/mattzcarey/everystate) when it is installed, and
`tools/fuzz_everystate.py` runs deterministic differential fuzzing on generated specs.

## Benchmark corpus

`tools/bench` is a pinned, repeatable corpus of real TLA+ specs and `.cfg` configs from public
projects, plus a runner that checks every config and can cross-check verdict, violated invariant
and distinct-state count against [everystate](https://github.com/mattzcarey/everystate). No Java
or TLC is used anywhere.

- **37 sources**, each pinned to a commit with its paths and license in
  [`tools/bench/corpus/manifest.json`](tools/bench/corpus/manifest.json): `everystate`, `tla-ts`
  (including the vendored tla-ts bug corpus), `tlaplus` and `tlaplus/Examples`, 25
  `community-*` repositories (linux-formal, kafka-tlaplus, tezedge, tidb-tlaplus, tlx,
  tlaplus-communitymodules, fuzztla, irontla, ...) and 8 workspace repositories
  (prism-liquidity-agent, aetherdex, perpflip, nexus-arc, open-polymarket, goflux, beam-clmm,
  meets-match).
- **6,421 `.tla` files and 6,623 `.cfg` configs** vendored under `tools/bench/corpus/` together
  with each upstream `LICENSE`.

```sh
export PATH="$HOME/.blood/bin:$PATH"
blood build tla_blood.main -o ./tla-blood
npm install -g everystate            # optional differential oracle

# do not cap the hard stack limit: a 16 MB cap (ulimit -s 16384) lowers the
# evaluator recursion budget to 30 levels; unlimited gives the full 1000-level default
ulimit -s unlimited

# one source, tla-blood only (fast)
python3 tools/bench/run_bench.py --bin ./tla-blood --source everystate --no-everystate

# full sweep: writes tools/bench/results.md and results.json
python3 tools/bench/run_bench.py --bin ./tla-blood --timeout 2 --workers 4 --lock ~/.capy/work/bench.lock \
  --out tools/bench/results
```

`run_bench.py` pairs each `.cfg` with its sibling `.tla`, records exit code, verdict
(`ok` / `violated` / `error` / `timeout` / `incomplete`), violated invariant, distinct and
generated states and wall time for both checkers, then groups `tla-blood` errors by normalised
message with one minimal repro each. `tools/bench/fetch_corpus.py` re-fetches the pinned sources.
Additional runners: `hot.py` (targeted slice with resume), `slowest.py` (rank timeouts) and
`timeout_scoreboard.py` (replay a timeout list at 30 s). A 30 s replay in a quiet window is the
trusted figure for slow configs; 2 s sweeps under load under-report.

### TLA+ coverage at v0.3.0

Historical sweeps from the original 2,063-config corpus
([`tools/bench/results-v030.md`](tools/bench/results-v030.md)):

| sweep | binary | raw verdict (ok/violated) | oracle verdicts matched | exact match (verdict + invariant + distinct states) |
|---|---|---:|---:|---:|
| `results-before` | pre-benchmark core | 210 / 2063 (10.2%) | — | — |
| `results-after` | benchmark PR #47 | 545 / 2063 (26.4%) | 398 / 1230 (32.4%) | 318 / 1230 (25.9%) |
| `results-v030` | v0.3.0 | 568 / 2063 (27.5%) | 421 / 1212 (34.7%) | 355 / 1212 (29.3%) |

Current corpus (6,623 configs; 3,486 oracle-comparable), measured with Blood 0.0.30 and
everystate 0.4.13 (round eight, binary `3472ad1f`; #480 on `0a7ef95e` adds the last
temporal-naming fix):

| sweep | raw exact match (2 s, 4 workers) | **corrected exact match (30 s replay, quiet)** | corrected pass | FP | missed | corrected timeouts |
|---|---:|---:|---:|---:|---:|---:|
| current main | 3,134 / 3,486 (89.90%) | **3,424 / 3,486 (98.22%)** | 4,186 / 6,623 | 2 | 0 | 342 |

- A "corrected" match is a 2 s timeout replayed at 30 s in a quiet window; see
  [`tools/bench/README.md`](tools/bench/README.md) for the replay procedure.
- Corrected verdict counts on 6,623 configs: ok 1,995, violated 2,191, timeout 342, error 443,
  setup-error 216, no-spec 1,309, assumption 97, incomplete 30.
- Remaining non-matches against the 3,486 oracle-comparable set: 46 verdict mismatches, 12
  tool errors, 3 distinct-count mismatches, 1 property-name mismatch (fixed by #480), 2 false
  positives (`Github1515Enabled.cfg` pair), 0 missed violations.
- The 342 corrected timeouts are concentrated in `community-linux-formal/kernel` (142),
  `tlaplus-examples/specifications` (70), `community-kafka-tlaplus` (24),
  `tlaplus` (17), `community-tidb-tlaplus` (13) and `community-tezedge` (10).

## TLA+ coverage statement

`tla-blood` covers the subset listed under [Supported TLA+ subset](#supported-tla-subset): the
everyday core of a TLA+ model (declarations, operators, finite sets/functions/records/sequences/
tuples, quantifiers, `IF`/`CASE`/`LET`, `CHOOSE`/`LAMBDA`, `EXCEPT` with `@`, `UNCHANGED`,
`[A]_v` and `SPECIFICATION` formulas, `INSTANCE ... WITH`, sibling-module `EXTENDS`, the
standard module prelude), liveness and fairness properties (`[]`, `<>`, `[]<>`, `<>[]`, `~>`,
`WF_`/`SF_`), PlusCal translation, and `SYMMETRY`/`VIEW`/`ALIAS`/`CONSTRAINT`. The benchmark is
the honest measure of the boundary: on the 6,623-config corpus, 4,186 configs reach a verdict and
3,424 of the 3,486 oracle-comparable configs (98.22%) match everystate exactly on verdict,
property name and distinct-state count after a quiet 30 s replay. The remaining gaps are the 342
corrected timeouts above all, 46 verdict mismatches, 12 tool errors, 3 distinct-count mismatches
and 2 pre-existing false positives (`Github1515Enabled` pair); 0 violated specs are missed.
Run `run_bench.py` on the pinned corpus to reproduce these numbers.

## Architecture

```mermaid
flowchart LR
    subgraph Input
        T["examples/*.tla<br/>TLA+ modules"]
        C["examples/*.cfg<br/>SPECIFICATION · INIT · NEXT · INVARIANT"]
        S["source files<br/>TS/JS · Python · Go · Java<br/>Ruby · C# · C++ · Rust · PHP"]
    end
    subgraph Frontend
        L["lexer.blood<br/>tokenizer"]
        P["parser.blood<br/>recursive descent → ast.blood"]
        F["source frontends<br/>10 languages → ir.blood → tla_emit.blood"]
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
| `src/temporal.blood` | Liveness/fairness tableau and SCC acceptance, lasso traces |
| `src/pluscal.blood` | PlusCal P/C translation to TLA+ |
| `src/cfg.blood` | `.cfg` reader |
| `src/report.blood` | TLC-style text report and JSON output |
| `src/main.blood` | CLI (flags, subcommands, exit codes, report/GitHub-issue, workers, simulation) |
| `src/ir.blood`, `src/tla_emit.blood` | Shared source IR and TLA+ emitter |
| `src/frontend.blood`, `src/build_model.blood` | Model construction and bounds inference |
| `src/ts_frontend.blood`, `src/py_frontend.blood` | TypeScript/JavaScript and Python extractors |
| `src/go_frontend.blood`, `src/java_frontend.blood` | Go and Java extractors |
| `src/ruby_frontend.blood`, `src/cs_frontend.blood` | Ruby and C# extractors |
| `src/cpp_frontend.blood`, `src/rust_frontend.blood`, `src/php_frontend.blood` | C++, Rust and PHP extractors |
| `src/frontends.blood` | Source-mode dispatch (`tla-blood check`) |
| `src/tla_blood_tests.blood`, `src/frontend_tests.blood` | Unit and end-to-end tests (`blood test`: 44 tests) |
| `examples/` | `.tla/.cfg` specs and source examples for all ten frontends |
| `tests/e2e/`, `tools/e2e.py` | 477 specs and 261 e2e cases (CLI contract, language features, everystate parity) |
| `tools/fuzz_everystate.py` | Deterministic differential fuzzer vs everystate |
| `tools/bench/` | Pinned TLA+ corpus (37 sources, 6,623 configs), benchmark runners and `README.md` |
| `tools/verify.sh` | Full verification pass (`blood check`, `blood test`, `e2e.py --build`, optional fuzz) |
| `docs/blood-notes.md`, `docs/frontends-notes.md`, `docs/verification-notes.md` | Implementation notes and limitations |
| `docs/design/`, `docs/skills/`, `docs/crew/` | Design notes, contributor procedures and crew rules |
| `install.sh` | Vendored Blood toolchain installer (not needed to install tla-blood itself) |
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
  `%` / `\bmod`, `\o` (sequence concatenation), `SUBSET`, `UNION`, `IF ... THEN ... ELSE ...`,
  `CASE`, `\E x \in S : p`, `\A x \in S : p`, `UNCHANGED x` (including defined tuple aliases),
  Bags (`:`, `:>`, `@@`, `\oplus`), and the temporal operators `[]`, `<>`, `[]<>`, `<>[]`,
  `~>`, `[A]_v`, `WF_`, `SF_` (also accepted as `PROPERTY` entries).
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

export PATH="$HOME/.blood/bin:$PATH"

```sh
blood check                         # type/ownership check
blood test                          # unit + end-to-end tests (44 passing)
BLOOD_CC="$PWD/scripts/blood-cc.sh" blood build tla_blood.main -o ./tla-blood
python3 scripts/render-assets.py --bin ./tla-blood   # refresh docs/assets
sh tools/verify.sh                  # check + test + e2e + optional everystate fuzz
python3 tools/e2e.py --binary ./tla-blood --jobs 4
```

CI runs the same commands, smoke-checks both examples (asserting `Counter` exits `0` and `Store`
exits `12`), verifies the version literals against `package.blood` via
`scripts/check-version.sh`, and fails if `docs/assets/` differs from what the current binary
produces.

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

`v0.3.0` is already tagged; a new release is cut the same way:

```sh
git checkout main && git pull --ff-only
scripts/release.sh 0.4.0     # bumps package.blood, rotates CHANGELOG, commits, tags and pushes
# .github/workflows/release.yml then builds, tests and publishes the release.
```

## Roadmap

- **v0.1.0 — source frontends (shipped)**: TypeScript/JavaScript and Python extraction behind
  `tla-blood check <file>`, bounds inference, `--emit-tla`, the `--report` bundle and
  `--github-issue` channel, and the differential everystate fuzz/e2e suite.
- **v0.2.0 — Go and Java, broader TLA+ (shipped)**: Go and Java extractors on the shared IR;
  `LET ... IN`, `CASE`, `ASSUME`, `RECURSIVE`, `\X`, `[S -> T]`, `DOMAIN`, `\o`, `~>`, `@` in
  `EXCEPT`, temporal `[]`/`<>`, `.cfg` `CONSTANT` bindings, the standard module prelude, and
  bullet-boundary fixes for `IF/ELSE` and `CASE`.
- **v0.3.0 — all top-10 frontends, benchmark corpus, soundness fixes (shipped)**: Ruby, C#, C++,
  Rust and PHP extractors; the benchmark corpus and runner (now 37 sources, 6,623 configs);
  `#`, multi-name binders, `CHOOSE`/`LAMBDA`, `SPECIFICATION` formulas; column-aware
  bullet/quantifier scoping (PositionsRisk soundness) and the evaluator performance work that
  cleared 16 of 18 timeouts.
- **Post-0.3.0 fixes (shipped on main)**: liveness and fairness checking, PlusCal translation,
  `INSTANCE ... WITH`, sibling-module `EXTENDS`, `SYMMETRY`/`VIEW`/`ALIAS`, parallel workers
  (`-workers`), simulation/generation/dump/coverage flags, and the CLI hygiene this release
  documents. Corpus exact match rose from 29.3% on v0.3.0's subset to 98.22%.
- **Next — throughput**: close the 342 corrected timeouts (kernel specs, tlaplus-examples,
  kafka) and the remaining 46 verdict / 3 distinct-count mismatches; the goal is 99.5% exact
  match at the same 30 s budget.
- **Next — more languages**: Kotlin and Swift, in the same
  `extract → IR → TLA+ → engine` pipeline.

Not planned: a Java TLC dependency. Validation compares against
[everystate](https://github.com/mattzcarey/everystate) or against `tla-blood` itself.

## Acknowledgements

Inspired by [everystate](https://github.com/mattzcarey/everystate) (a fast TLA+ checker in Rust)
and [tla-ts](https://github.com/aidenybai/tla-ts) (TypeScript → TLA+ with a built-in checker),
built on [Blood](https://blood-lang.org).

## License

[MIT](LICENSE)

Third-party material, including any vendored corpus, keeps its own license.
