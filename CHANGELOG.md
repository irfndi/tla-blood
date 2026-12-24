# Changelog

All notable changes to this project are documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.1.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).
The version in `package.blood` is the single source of truth; `scripts/release.sh`
bumps it, rotates this changelog, and pushes the release tag that triggers the
release workflow.

## [Unreleased]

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

[Unreleased]: https://github.com/irfndi/tla-blood/compare/v0.0.1...HEAD
[0.0.1]: https://github.com/irfndi/tla-blood/releases/tag/v0.0.1
