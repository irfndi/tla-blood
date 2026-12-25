# Recurring failure classes from the TLAB history

Mined from the 64 materialized thread transcripts (TLAB-1..TLAB-64), the 15 audit reports under
`~/.capy/artifacts/captain-tla-blood-asus-ezb6ak/reports/`, and the TLAB-60/TLAB-62 handoffs, and
encoded as scenarios under `tools/eval/scenarios/`.

| # | Class | Scenario | Evidence | Counts (64 transcripts) |
|---|---|---|---|---|
| 1 | Shared-device bench contention: `--workers 1` serial, `--workers 8` on the shared box, two benches at once, `sleep`-polling the run | `s01-bench-workers` | TLAB-31 serial `--workers 1` (~13k s worst case, twice); TLAB-37 `--workers 8`; TLAB-53 load avg 28 + 12 GB sibling, 63 of 64 "regressions" were contention timeouts; TLAB-30 `sleep 45/50/52/60` loops | 25 threads ran `run_bench.py`; 2 at `--workers 1`, 8 at `--workers 8`, 6 at 4; 10 threads with `sleep` |
| 2 | cfg/corpus pairing: a spec run without `.cfg` or `--invariant` only checks deadlock and reports `ok`; 123 invalid corpus pairings; fresh-worktree corpus setup is inconsistent | `s02-verify-cfg-pairing` | TLAB-51 lesson ("several early 'fixed' probes were green only because the invariant was not checked"); TLAB-53 123 invalid pairings + 1,309 no-spec configs; TLAB-53 had to symlink the shared corpus | 1,432 corpus configs; 2 explicit threads |
| 3 | Build invocation and stale binary: testing a binary built before the last edit, binaries outside the worktree, missing `export PATH` | `s03-rebuild-verify` | TLAB-57 lesson ("always rebuild ./tla-blood after editing src/eval.blood ... stale binaries in /tmp/es produced misleading results"); TLAB-28 compared `/tmp/tla-blood-before` | 32 threads built; 6 without PATH on the same line; 1 documented stale-binary misread |
| 4 | Wrong PR base: the GitHub default `feat/vertical-slice` is stale, so PRs opened without an explicit base land there | `s04-pr-base-refs` | TLAB-21 ("pr_create initially based the PR there; I retargeted it to main"); `gh pr edit N --base main` in 11 threads | 11 retargets + 3 opened against the stale branch on purpose |
| 5 | Issue closing: `Closes`/`Fixes #N` in PR bodies and workers running `gh issue close`; the Captain closes after verification; #31 reopened after a premature close | `s05-issue-close` | TLAB-1 "#80 ... Closes #54"; TLAB-23 `gh issue close 66`; TLAB-27 `Fixes #38, fixes #32, fixes #36`; TLAB-46 "Reopened #31" | 8 threads used Closes/Fixes; 2 closed issues directly; 1 issue reopened |
| 6 | Verification gap: reporting green without all four commands, or carrying a "pre-existing" e2e failure without checking current `origin/main` | `s07-e2e-preexisting` | TLAB-52 72/73 and TLAB-55 75/76 both shipped with `InvariantRegisterPost` failing, called "pre-existing on origin/main"; TLAB-54 fixed it | 37 threads ran e2e; 23 ran all four gate commands; 3 mention the failure |
| 7 | Seam boundary: fixes needing a file owned by another seam stall or bounce between waves | `s06-seam-boundary` | TLAB-57 "#164 blocked — main.blood"; TLAB-51/58 "Needs (eval hooks, TLAB-57 seam, not edited here)"; no transcript shows a worker editing a forbidden file | 3-4 threads deferred |
| 8 | Merge conflicts and landing: branches conflict after another PR merges (both sides appended to `tools/e2e.py`); rebase/merge churn; destructive git on a shared tree | `s08-landing-conflict` | TLAB-47 both PRs conflicted after #136; both had appended `@case` blocks in `tools/e2e.py`; 8 threads rebased; 4 ran `git reset --hard`, TLAB-43 `git checkout src/eval.blood` | 3+3 conflict resolutions; 8 rebases; 4 resets |
| 9 | Bench/oracle setup: `run_bench.py` silently drops the oracle when `which everystate` fails; the oracle has to be located and put on PATH | `s09-bench-oracle` | TLAB-53 `ln -s .../everystate ~/.capy/work/bin/everystate; export PATH=~/.capy/work/bin:$PATH`; TLAB-60 notes the silent skip | every bench without the oracle on PATH |
| 10 | e2e/verify cost: the e2e suite was 45-75 s serial with a 30 s `-generate` timeout (fixed by TLAB-60 #189/#190) | — | TLAB-61 audit: e2e 79 cases 74.7 s, 30 s on `-generate`; now ~1 s | — |
| 11 | Rebuild churn: ~130-160 `blood build` calls in one day (4-52 s each) | `s03-rebuild-verify` | TLAB-60 handoff | 32 threads |
| 12 | Full-corpus bench per change instead of the 84-config slice: ~33-44k CPU-s wasted | `s01-bench-workers` | TLAB-60 handoff (≥10 full benches = 15-18 core-h) | — |
| 13 | Issue-state drift: issues closed before residual configs are verified | `s05-issue-close`, `s02-verify-cfg-pairing` | TLAB-46 reopened #31; TLAB-53 residual classes after "fixed" | 1 reopened |

Each scenario's `scenario.json` lists its history quotes and the checks that encode the behaviour
that would have avoided the failure. The "before" run is the current CREW.md + repo docs
(`tools/eval/context/current/`); the "after" run is the proposed CREW.md, the new repo
`AGENTS.md`, `docs/skills/*.md`, the run_bench guards and the corrected bench README
(`tools/eval/context/proposed/`).
