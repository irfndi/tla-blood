# Skill — corpus bench and the everystate oracle

Use when your brief asks for bench numbers.

- Command:
  `ulimit -s unlimited && python3 tools/bench/run_bench.py --bin ./tla-blood --workers 4 --lock ~/.capy/work/bench.lock --timeout 2 --max-states 100000 --out <path>`
  Do not use `--workers 1` (serial, ~8× slower) or more than 4 workers; the device is shared by
  the whole crew. One full bench at a time — the `--lock` file serializes concurrent benches.
  Never run the bench under `ulimit -s 16384`: that caps the hard stack limit, so `tla-blood`
  cannot raise its own stack and its evaluator recursion budget collapses to 30 levels.
  `ulimit -s unlimited` lets the binary raise its soft limit to 512 MB and use the full
  1000-level default.
- Start the bench in the background and wait for the operation to finish. Do not poll it with
  `sleep` loops.
- The oracle is `everystate`. `run_bench.py` only uses it when `which everystate` succeeds, and
  otherwise silently runs tla-blood alone. If the oracle is not on PATH, find it
  (`ls ~/.capy/work/bin`, `find ... -name everystate`) and prepend its directory to PATH before
  the bench. Never pass `--no-everystate` unless the brief asks for a tla-blood-only pass.
- The corpus lives at `tools/bench/corpus` (6,623 configs). In a checkout without it, symlink
  the shared copy: `ln -sfn ~/capy/irfndi/tla-blood/tools/bench/corpus tools/bench/corpus`.
- Iterate on a slice (`--source <dir>`, `--shard k/n`, `--cases-file`) and run the full bench
  only at merge gates. Oracle verdicts are cached in `tools/bench/.oracle-cache.jsonl`.
