# tla-ts bug corpus

Vendored snapshot of the public bug index at <https://tla-ts.com/bugs>:
987 JavaScript/TypeScript bugs that tla-ts found with formal verification.

Provenance:

- Reports fetched with `python3 tools/bench/fetch_tla_ts_bugs.py` on 2026-12-25
  from `https://tla-ts.com/bugs.json` and `https://tla-ts.com/bugs/<slug>.json`.
- Upstream repository: <https://github.com/aidenybai/tla-ts> at commit
  `d0afb9b5e14b57030eb83c9df4fa842eb5b4f83e`, MIT licence (copied as
  `LICENSE.tla-ts`). The models and generated TLA+ in each report keep that
  licence.
- Runtime modules under `runtime/` were generated from the same tla-ts commit:
  `ESNumber.tla` and `ESBigNat.tla` are copied from the upstream runtime sources,
  `ESCanonical.tla` comes from `CANONICAL_MODULE`, and `ESRuntime.tla` is the
  assembled runtime (`runtime.getView([...runtime.names], []).text`) including
  the overrides (`InitialObjects`, host hooks, etc.).

Layout:

- `index.json` — the raw index served by tla-ts.com (987 entries).
- `manifest.json` — per-slug metadata extracted from each report: project,
  source file, summary, guessed invariant, `stateCount`, `hiddenLines`,
  expected failing state/call, expected verdict (`violated`).
- `models/<slug>.ts` — the report's TypeScript model (`typescript.code`).
- `tla/<slug>.tla` — the report's **shown** TLA+ module slice (`tla.code`).
  The site hides the tla-ts ES runtime and the imported library code
  (`hiddenLines` is typically thousands of lines), so this slice parses but is
  not self-contained. Compile the TypeScript model with tla-ts (and the npm
  package source) to obtain the full module.
- `runtime/*.tla` — the tla-ts ES runtime modules required by a full compile.

Run it with:

```sh
python3 tools/bench/run_tla_ts_bugs.py --bin ./tla-blood --mode ts
python3 tools/bench/run_tla_ts_bugs.py --bin ./tla-blood --mode snippet
python3 tools/bench/run_tla_ts_bugs.py --bin ./tla-blood --mode full --full-dir /path/to/full
```
