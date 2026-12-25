# CREW — tla-blood crew rules

Captain: tla-blood-asus (TLAB-46). Device: irfndi-asus-tufgaming (shared by all threads).

## Repo and toolchain
- Repository: `irfndi/tla-blood`. Base branch is **`main`**; the GitHub default branch
  `feat/vertical-slice` is stale — always fork from and open PRs against `main`.
- Blood toolchain: `export PATH="$HOME/.blood/bin:$PATH"` (v0.0.23). Build with
  `blood build tla_blood.main -o ./tla-blood`.
- Verify before reporting: `blood check`, `blood test`, and
  `python3 tools/e2e.py --binary ./tla-blood`. Run `blood test` at least once per PR.
- Corpus (6,623 configs, gitignored) lives at `~/capy/irfndi/tla-blood/tools/bench/corpus`;
  the runner is `tools/bench/run_bench.py`. Run it only with `--workers 4` and only when your
  brief asks for it. everystate is the oracle; never use Java or TLC.

## Working rules
- Stay inside your seam: do not edit files another open thread owns (each brief names yours).
  If a fix needs a file outside your seam, report it instead of editing it.
- One PR per thread, body says `Refs #N` (the repo default branch is not `main`, so GitHub
  will not auto-close issues on merge — the Captain closes them after merge).
- Tests: add a regression spec under `tests/e2e/` and register it in `tools/e2e.py` when
  practical; keep `blood test` and `tools/e2e.py` green.
- Do not reformat unrelated code, do not bump versions, do not touch `package.blood` except
  when the brief asks.

## Reporting
- Write `reports/<YOUR-CODE>.md` under `~/.capy/artifacts/captain-tla-blood-asus-ezb6ak/`:
  outcome, PR link, issues fixed vs still open, verification commands and output summary,
  cost, and any lesson.
- Reply to the Captain with the PR link and a one-line status; the full detail goes in the report.
