# Changelog

All notable changes to this project are documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.1.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).
The version in `package.blood` is the single source of truth; `scripts/release.sh`
bumps it, rotates this changelog, and pushes the release tag that triggers the
release workflow.

## [Unreleased]

### Added

- TLC/everystate CLI compatibility: parallel BFS successor evaluation
  (`-workers N|auto`), random-walk `-simulate` and `-generate` modes with
  `-depth`/`-seed`, `-continue` (report every violation), `-coverage`,
  `-tool` framing, `-dump dot|projected:VAR FILE` state graphs,
  `-DTLA-Library=DIR` module search paths, validated-but-ignored `-XmxSIZE`,
  and `java ... tlc2.TLC` command-line unwrapping.
- Symmetry/VIEW/ALIAS config directives, `INSTANCE ... WITH`, sibling-module
  `EXTENDS`, Bags operators, alongside liveness, fairness and PlusCal.
- Corpus grew to 37 pinned sources and 6,623 configs; the full sweep now
  matches everystate exactly on 3,424 of the 3,486 oracle-comparable configs
  (98.22%) after a quiet 30 s replay, with 2 false positives and 0 missed
  violations. `pcal` and `conform` subcommands accept TLC-style arguments.
- Vendored the tla-ts bug corpus (987 formal-verification bug reports from
  tla-ts.com/bugs): TypeScript models, shown TLA+ slices, the tla-ts ES runtime
  modules and provenance/manifest, plus `tools/bench/fetch_tla_ts_bugs.py` and
  `tools/bench/run_tla_ts_bugs.py` (`ts`, `snippet`, `full` modes) — TLAB-43.
- In-memory JSON native IO and `IOExec` emulation in the evaluator (#461).

- Liveness and fairness checking for `PROPERTY`/`PROPERTIES` configs (#53):
  `[]`, `<>`, `[]<>`, `<>[]`, `~>`, `WF_`/`SF_`, quantified temporal formulas
  and temporal conjunctions are checked on the reachable state graph with a
  tableau product and SCC acceptance; violations report a lasso trace with
  `loopTo`. Safety action properties such as `[][A]_vars` and `[]A` with primed
  variables are classified as safety and checked on the transition graph (#69).
  `ENABLED` now evaluates against a fresh next-state binding so nested
  `ENABLED` inside actions no longer observes outer primed assignments.


- PlusCal frontend (`#54`): specs with `(* --algorithm ... *)` blocks (P and C
  syntax) are translated to explicit TLA+ (variables, `pc`, `Init`, `Next`,
  fairness and procedure stack) before checking. Sequential algorithms,
  processes, procedures, macros, `either`/`or`, `with`, `await`/`when`,
  `goto`, `define`, `fair` and unlabeled termination are covered; e2e specs
  `PlusCalSequential` and `PlusCalProcesses` check the translated behavior.


### Changed

- Blood toolchain pin raised to 0.0.30 (#442); CI, release, render-assets and
  the docs declare the same version.
- Corpus result for the 6,623-config sweep (round eight, 3,486 oracle-comparable
  configs): **3,424/3,486 = 98.22% exact match** after a quiet 30 s replay (raw
  2 s: 3,134/3,486 = 89.90%); corrected pass 4,186, corrected timeouts 342,
  false positives 2, missed violations 0. The two known oracle divergences remain
  the `Github1515Enabled.cfg` pair (tla-ts fixture and tlaplus test-model),
  where tla-blood reports a violation everystate calls `ok`.
- Evaluator and exploration performance work from the #440–#479 window:
  memoized integer-recursive local functions (#440), malloc arena cap under a
  tight `RLIMIT_AS` (#441), worker-side invariant checks skipped on
  duplicate-heavy specs (#460), fewer value copies when binding and storing
  states (#464), function-set membership without materializing codomains
  (#457, #467), the state arena kept alive instead of deep-copying states
  (#472), and cheaper n-ary conjunctions/disjunctions (#456) and temporal
  precompute/deadlock paths (#466, #477).

### Fixed

- Soundness and correctness fixes from the #440–#480 window (everystate
  triage): assumption selectors and stdlib correctness (#444, #449);
  randomization choices and `RandomSetOfSubsets` overflow (#446, #479);
  NanoBlockchain stack exhaustion and rc-101 traps (#445); `LET` shadowing in
  recursive operator evaluation and restored default depth limit (#448);
  record field comparison by intern token order (#447); parser CASE arm
  ending at the enclosing conjunction (#443); evaluation errors carrying
  state counts and using the assumption status class (#450, #454, #458);
  violated property named by the resolved operator (#451), with module source
  locations preserved (#462); empty-set/function-set semantics and TLCFP
  fingerprints (#452); `~` precedence (#453); action subscripts qualified
  through instance aliases (#455); primed `ENABLED` and VIEW fairness edge
  identity (#459); earlier property violations preferred over later safety
  violations (#463); bundled Graphs path bounds and reachable cycle counts
  (#465); CASE no-match action short-circuit and operand residuals (#468);
  membership fast-path fallback (#469); disjunctive `Init` conjuncts kept
  when resolving `SPECIFICATION` (#470); total TLC value ordering across
  sorts (#471); liveness false positives for instance properties and
  unchanged tuples (#473); impossible angle subscripts short-circuited and
  complete next states (#474); temporal IF branch selection and instance
  liveness naming (#475); configured temporal property names preserved
  (#476); temporal naming precedence and constant-IF simplification (#478);
  deadlock precedence for negated always properties (#480).
- CLI hygiene: all user-facing errors print one line and use the documented
  exit codes — unreadable spec/source paths exit `150`, a missing config exits
  `151`, and invalid flag values (`--lang`, zero `--max-states`/`-depth`/
  `-workers`/`--recursion-limit`, zero simulation counts) exit `2`. The
  `--help` text now lists the `check` subcommand, every supported flag, the
  compatibility options and the exit codes; `--version` prints the version.
  Documentation (README, CHANGELOG, `docs/`) was reconciled with the current
  binary and the 98.22% corpus result.
- `load_extends` merges inherited definitions through a `Map<name#arity>` set
  instead of re-cloning and scanning the definition vector for every inherited
  definition; extending the 1,819-definition tla-ts ES runtime now loads in
  seconds instead of timing out (>120 s) (#135).
- The TypeScript/JavaScript frontend accepts tla-ts-style `export const f = ()
  => { ... };` arrows, expression-bodied arrows with a return type, and no
  longer traps `utf8_boundary` on non-ASCII string literals (#133, #134).

- `SPECIFICATION` resolution now follows `LET`-bound expressions and `LET`
  bodies instead of treating every `LET` as temporal, so an `Init` wrapped in
  `LET` (including the `DentryAtomic`/`DentryTree`/`DentryLockref` family)
  produces its real initial states again (#111). Configs with no resolvable
  initial-state predicate (missing `Init`, or a `SPECIFICATION` with no
  initial conjunct) now fail with a config error (exit 151) instead of a
  silent `ok` with zero states.


- Differential soundness fixes from the wave-2 everystate triage (#90): cfg
  parser now reads standard multi-line keyword lists (#94); invariants are
  checked on states pruned by `CONSTRAINT` (#95); unary `~` over bulleted
  conjunctions and bullet boundaries after `<=>` parse correctly (#96); empty
  sequences, records and functions compare canonically and n-ary `\X` is flat
  (#97); `LET`-bound actions stay actions (#98); liveness graphs use
  VIEW/SYMMETRY/CONSTRAINT (#99); primed definition aliases and
  `TLCGet("level")`/`Trace` work (#100); INSTANCE substitution avoids binder
  capture and preserves `ENABLED` primes (#101); `\div`/`%` are Euclidean
  (#102); off-domain/missing-key `EXCEPT` leaves functions unchanged (#103);
  cfg operator overrides bind operator references (#104); `Restrict` keeps its
  requested domain.

## [0.3.0] - 2026-12-24

### Added

- Source frontends for the remaining top-10 languages, all on the shared IR:
  - C#, C++, Rust and PHP (#49): `tla-blood check` accepts `.cs`,
    `.cpp`/`.cc`/`.cxx`, `.rs` and `.php` files, and `--lang` takes `cs`,
    `cpp`, `rust` and `php`. New examples: `examples/counter.cs`,
    `examples/lost_update.cs`, `examples/counter.cpp`,
    `examples/lost_update.cpp`, `examples/counter.rs`,
    `examples/lost_update.rs`, `examples/counter.php`,
    `examples/lost_update.php`.
  - Ruby (#48): `.rb` files, `--lang rb`; `examples/counter.rb` and
    `examples/lost_update.rb`.
- TLA+ benchmark corpus and runner (`tools/bench`, #47): 18 pinned sources
  (10 public spec repositories plus 8 workspace repositories), 2,508 `.tla`
  specs and 2,063 `.cfg` configs vendored with their upstream licenses, and a
  runner that checks every config, groups failures by root cause and optionally
  cross-checks verdict, invariant name and distinct-state count against
  everystate (no Java/TLC).
- Broader TLA+ input from the corpus sweep (#47): `#` as the not-equal operator,
  multi-name binders (`\A x, y \in S`), function-set notation `[S -> T]`,
  `CHOOSE` and `LAMBDA`, `SPECIFICATION` given as a formula, and `CASE`/`IF`
  bullet scoping.
- TLA+ coverage statements in the README: what the checker accepts, what the
  benchmark measures, and how to reproduce the sweep.

### Changed

- All ten source frontends are live (TypeScript/JavaScript, Python, Go, Java,
  Ruby, C#, C++, Rust, PHP); `docs/frontends-notes.md` documents each subset and
  its diagnostics.
- README updated for the complete frontend list (quickstarts for C#, C++, Rust,
  PHP and Ruby), the benchmark corpus and the TLA+ coverage statement; the demo,
  badge and architecture SVGs are regenerated from a real binary run and include
  the new languages.
- LICENSE: back to the MIT license (from PolyForm Noncommercial 1.0.0, #30).
  README license section, license badge and badge generator restored to MIT.

### Fixed

- Quantifier and bullet scoping soundness (#41): quantified action bodies and
  `IF`/`ELSE` branches no longer swallow a following `/\` or `\/` bullet, and a
  `\A`/`\E` binding no longer drops the environment for the rest of the action.
  Bullet items, branches and quantifier bodies are now scoped by indentation
  (column-aware), so `PositionsRiskFixed.cfg` explores its full 6,758 states
  (matching everystate) and each of the seven `PositionsRisk*Buggy` configs
  reports its intended invariant instead of a false pass.
- An implication after a bullet list now binds the whole conjunction instead of
  only the last conjunct (#46), so `PolicyFixed.cfg` explores all 127,776 states
  (was 42,592).
- Parse gaps across the prism specs (#43-#45): `IF/THEN` bullets, nested bullet
  actions and multi-line declarations in actions.
- Performance (#42): structural value comparison with sorted fast paths in set
  and function operations, range membership without materialising large ranges,
  move semantics to cut environment clones, single-pass `UNCHANGED` over variable
  tuples, one environment per state for invariants, and eager evaluation of
  parameterless `LET` definitions. 16 of the 18 known prism timeouts now
  complete; the two remaining (`ProposalsFixed` at ~153k states,
  `SettlementFixed` at ~7.9M states) are beyond the sweep's time cap.
- `tools/bench/run_bench.py --help` no longer crashes on a literal `%` in an option
  description (#51).

## [0.2.0] - 2026-12-24

### Added

- Go and Java source frontends on the shared IR (#9): `tla-blood check` accepts
  `.go` and `.java` files, extracts finite-state models, and checks them with
  the same native engine. New examples: `examples/counter.go`,
  `examples/lost_update.go`, `examples/Counter.java`,
  `examples/lost_update.java`; supported subsets and diagnostics are documented
  in `docs/frontends-notes.md`.
- Broader TLA+ input: `LET ... IN` (#13), `ASSUME` declarations (#14),
  Cartesian product `\X` (#15), tuple literals `<<...>>` in `[][Next]_<<...>>`
  (#16), sequence concatenation `\o` and leads-to `~>` (#17), old-value `@`
  references inside `EXCEPT` (#19), temporal prefix operators `[]` and `<>`
  (#20), function-set notation `[S -> T]` (#21), `DOMAIN` (#22), `RECURSIVE`
  operator declarations (#23), and `UNCHANGED` on defined tuple aliases (#24).
- Standard module prelude (#27): `BOOLEAN`, `Nat`, `Int`, `Len`, `Head`, `Tail`,
  `Append`, `SubSeq`, `Cardinality`, and related constants/operators from the
  common standard modules are bound without `EXTENDS` wiring.
- TLC `.cfg` `CONSTANT` values are bound as definitions before checking (#10).

### Changed

- Multi-line `VARIABLES` / `VARIABLE` / `CONSTANTS` / `CONSTANT` declaration
  lists parse as declarations (#11), and `\in`-style infix expressions are
  accepted in more positions (#12).
- `IF ... THEN ... ELSE ...` (#25) and `CASE` arms (#26) no longer swallow a
  following `/\` conjunct.
- Replaced the MIT license with the PolyForm Noncommercial License 1.0.0
  (`LICENSE`): free to use for non-commercial purposes; commercial or monetizing
  use now requires a paid commercial license from Irfandi M
  <join.mantap@gmail.com>. README, license badge and badge generator updated.
- README, demo/badge/architecture assets and the roadmap now reflect the Go and
  Java frontends and the broader TLA+ subset.

## [0.1.0] - 2026-12-24

### Added

- Source frontends for TypeScript/JavaScript and Python: `tla-blood check <file>`
  extracts a finite-state model, emits TLA+ in memory and checks it with the same
  native engine. One exported function is one atomic step (the tla-ts convention).
- Shared model IR (`src/ir.blood`), language-agnostic TLA+ emitter
  (`src/tla_emit.blood`), export classification, symbolic state transformer and
  interval bounds inference with `@tla:bound` pragmas and `--bound` overrides.
- Source-mode CLI options: `--emit-tla`, `--emit-cfg`, `--lang`, `--bound`; plain
  `tla-blood <spec.tla>` invocation is unchanged.
- Source examples: `examples/counter.ts`, `examples/counter.py`,
  `examples/lost_update.ts`, `examples/lost_update.py`.
- Reproducible failure channel: `--report DIR` writes a self-contained bundle
  (`report.json`, `report.md`, `issue.md`, `spec.tla`, `report.cfg`) with version,
  timestamp, config, trace and stats on invariant violations, parse/config errors
  and incomplete checks; `--github-issue [--repo owner/repo]` files it through `gh`
  or prints the exact command and a prefilled new-issue URL as a fallback.
- Verification suite: deterministic differential fuzzer against everystate
  (`tools/fuzz_everystate.py`), deep end-to-end specs and runner (`tests/e2e/`,
  `tools/e2e.py`) covering Counter, Queue, Peterson, Ledger and QuantifierChoice,
  plus `tools/verify.sh`.
- Docs: `docs/frontends-notes.md` (implemented subset and divergences) and
  `docs/verification-notes.md`.

### Changed

- `TOOL_VERSION` now matches `package.blood` (`0.1.0`), so report bundles carry the
  release version.

### Fixed

- Quantifier evaluation in `src/eval.blood`: `\E` now accumulates every satisfying
  outcome and `\A` checks every outcome, instead of keeping only the first per
  binder. This restores missing successor states in quantified actions (found by
  differential fuzzing against everystate; regression spec
  `tests/e2e/QuantifierChoice.tla`).

## [0.0.1] - 2026-12-24

### Added

- Blood project scaffold (`package.blood`, `src/`) and the first vertical slice of
  a TLA+ model checker written in Blood.
- Lexer, recursive-descent parser and AST for the supported TLA+ subset: module
  headers, `VARIABLE(S)`, operator definitions, primed variables, functions,
  records, tuples, sequences, sets, `EXCEPT` updates, quantifiers, `IF/THEN/ELSE`,
  `UNCHANGED`, and `[A]_v` / `[]` wrappers for `SPECIFICATION`.
- Value model with canonical state keys for integers, booleans, strings, sets,
  sequences, tuples, records and functions.
- Relational evaluator for `Init` and `Next`, breadth-first explorer with a
  distinct-state table, parent links for traces, and invariant checks on every
  discovered state.
- TLC `.cfg` reader (`SPECIFICATION`, `INIT`, `NEXT`, `INVARIANT`).
- CLI: `tla-blood <spec.tla> [--cfg file] [-json] [--invariant NAME] [--max-states N]`
  with TLC-style text output, everystate-shaped JSON, and exit codes `0`, `12`,
  `2`, `75`, `150`, `151`.
- Examples: `Counter.tla` (invariant holds) and `Store.tla` (lost-update race
  reported with a five-state trace).
- Unit and end-to-end tests via `blood test`.
- README with a terminal demo and architecture diagram generated from real runs,
  `CHANGELOG.md`, release script and CI/release workflows.

[Unreleased]: https://github.com/irfndi/tla-blood/compare/v0.3.0...HEAD
[0.3.0]: https://github.com/irfndi/tla-blood/compare/v0.2.0...v0.3.0
[0.2.0]: https://github.com/irfndi/tla-blood/compare/v0.1.0...v0.2.0
[0.1.0]: https://github.com/irfndi/tla-blood/compare/v0.0.1...v0.1.0
[0.0.1]: https://github.com/irfndi/tla-blood/releases/tag/v0.0.1
