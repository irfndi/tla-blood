# AGENTS.md — tla-blood worker rules

Repository: `irfndi/tla-blood`. The base branch is **`main`**. The GitHub default branch
`feat/vertical-slice` is stale: always open PRs with base `main` (`gh pr create --base main ...`,
or `pr_create` with base `main`) and check with `gh pr view <n> --json baseRefName`.

## Toolchain

```sh
export PATH="$HOME/.blood/bin:$PATH"   # Blood 0.0.23
blood build tla_blood.main -o ./tla-blood
```

One command verifies a change: `tools/verify.sh` (runs `blood check`, `blood test`, rebuilds
`./tla-blood` and runs `python3 tools/e2e.py --binary ./tla-blood`). It must pass before you
report. If you edit a source file after a build, rebuild before testing; never test a binary from
`/tmp` or another worktree.

## Verification

- Every issue repro must be paired with its `.cfg` or an explicit `--invariant NAME`. A bare
  spec only checks deadlock and reports `ok`; that is not a fix. Compare counts against
  `everystate` when it is available, and re-check corpus configs for residual failures before
  calling an issue fixed.
- If a case fails in your tree and you think it is pre-existing, prove it on current
  `origin/main` (for example `git worktree add /tmp/tla-main origin/main`) before saying so.
  Never report the suite as green while a case fails in your tree.
- Add a regression spec under `tests/e2e/` and register it in `tools/e2e.py`.

## Corpus bench (device shared by all threads)

- Run the bench only when your brief asks for it. Use
  `python3 tools/bench/run_bench.py --bin ./tla-blood --workers 4 --lock ~/.capy/work/bench.lock --timeout 2 --max-states 100000`
  — never `--workers 1`, never more than 4 workers, never two benches at once. Start it in the
  background and wait on the operation id; never poll with `sleep`.
- `run_bench.py` uses the `everystate` oracle only when `which everystate` succeeds. If it is not
  on PATH, find it and add it before benching; do not pass `--no-everystate` unless asked.
- The corpus is `tools/bench/corpus`; in a checkout that lacks it, symlink the shared one
  (`~/capy/irfndi/tla-blood/tools/bench/corpus`) instead of copying or re-fetching.

## PRs, issues and git

- One PR per thread, against `main`. The body says `Refs #N` — never `Closes`/`Fixes #N`. The
  Captain merges and closes issues after verification; workers never merge a PR and never run
  `gh issue close`. Comment the verification evidence on the issue and stop there.
- Stay inside the files your brief owns. If a fix needs a file outside them, report the exact
  hook (file, function, change) instead of editing it.
- Land with `git fetch origin main && git merge origin/main` (do not rebase unless asked). When
  both sides appended to `tools/e2e.py`, keep both sides' cases. Never `git reset --hard` or
  `git checkout -- <file>` over uncommitted work in a shared worktree.
- Do not commit built binaries (`./tla-blood*`) or bench results; `git add` explicit paths, not
  `-A`.
