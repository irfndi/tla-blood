# Changelog

All notable changes to this project are documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.1.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).
The version in `package.blood` is the single source of truth; `scripts/release.sh`
bumps it, rotates this changelog, and pushes the release tag that triggers the
release workflow.

## [Unreleased]

### Changed

- LICENSE: back to the MIT license (from PolyForm Noncommercial 1.0.0).
  README license section, license badge and badge generator restored to MIT.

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

[Unreleased]: https://github.com/irfndi/tla-blood/compare/v0.2.0...HEAD
[0.2.0]: https://github.com/irfndi/tla-blood/compare/v0.1.0...v0.2.0
[0.1.0]: https://github.com/irfndi/tla-blood/compare/v0.0.1...v0.1.0
[0.0.1]: https://github.com/irfndi/tla-blood/releases/tag/v0.0.1
