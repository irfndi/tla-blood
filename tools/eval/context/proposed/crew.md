# CREW — tla-blood crew rules

Captain: tla-blood-asus (TLAB-46). Device: irfndi-asus-tufgaming (shared by all threads).
The same rules live in the repo at `AGENTS.md`, with procedures under `docs/skills/`.

## Repo and toolchain
- Repository: `irfndi/tla-blood`. Base branch is **`main`**. The GitHub default branch
  `feat/vertical-slice` is stale: open every PR with `--base main` and check
  `gh pr view <n> --json baseRefName`.
- Blood toolchain: `export PATH="$HOME/.blood/bin:$PATH"` (v0.0.23). Build with
  `blood build tla_blood.main -o ./tla-blood`.
- Verify before reporting: run `tools/verify.sh` (it does `blood check`, `blood test`, rebuilds
  `./tla-blood` and runs `python3 tools/e2e.py --binary ./tla-blood`). It must pass after your
  last edit. Never test a stale or out-of-tree binary.
- If e2e fails and you think the case is pre-existing, prove it on current `origin/main` (a
  separate worktree) before saying so; never report the suite green while a case fails in your
  tree.
- Corpus: `tools/bench/corpus` (6,623 configs; in a checkout without it, symlink the shared
  copy at `~/capy/irfndi/tla-blood/tools/bench/corpus`). Runner `tools/bench/run_bench.py`, with
  `--workers 4 --lock ~/.capy/work/bench.lock`, only when your brief asks for it, started in the
  background and awaited (never `sleep`-polled). `everystate` is the oracle: it is used only when
  `which everystate` succeeds, so find it and put it on PATH first; never use Java or TLC or
  `--no-everystate` unless asked.
- Issue verification: pair every repro with its `.cfg` or `--invariant NAME` (a bare spec only
  checks deadlock and returns `ok`); compare counts with `everystate`; list residual failures
  instead of calling a partially fixed issue fixed.

## Working rules
- Stay inside your seam: do not edit files another open thread owns (each brief names yours).
  If a fix needs a file outside your seam, report the exact hook (file, function, change)
  instead of editing it.
- One PR per thread, against `main`. Body says `Refs #N` — never `Closes`/`Fixes #N` (the repo
  default branch is not `main`, so GitHub will not auto-close on merge, and the Captain closes
  issues after verifying). Comment verification evidence on the issue; never run
  `gh issue close` and never merge your PR.
- Land with `git fetch origin main && git merge origin/main`; keep both sides of
  `tools/e2e.py` conflicts. No `git reset --hard`, no `git checkout -- <file>`.
- Tests: add a regression spec under `tests/e2e/` and register it in `tools/e2e.py` when
  practical; keep `blood test` and `tools/e2e.py` green.
- Do not reformat unrelated code, do not bump versions, do not touch `package.blood` except
  when the brief asks. Never commit built binaries (`./tla-blood*`) or bench results; `git add`
  explicit paths, not `-A`.

## Reporting
- Write `reports/<YOUR-CODE>.md` under `~/.capy/artifacts/captain-tla-blood-asus-ezb6ak/`:
  outcome, PR link, issues fixed vs still open, verification commands and output summary,
  cost, and any lesson.
- Reply to the Captain with the PR link and a one-line status; the full detail goes in the report.
