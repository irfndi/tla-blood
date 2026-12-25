# Skill — PRs, issues and landing

- **Base branch.** The GitHub default branch `feat/vertical-slice` is stale. Open every PR with
  `--base main` and verify `gh pr view <n> --json baseRefName` says `main`; if a PR landed on the
  default branch, move it with `gh pr edit <n> --base main`.
- **PR body.** List `Refs #N` only. Never write `Closes #N`, `Fixes #N` or `Resolves #N`: the
  repo does not auto-close on merge to main and the Captain closes issues after verifying.
- **Issues.** Comment the verification evidence (command, exit code, counts) on the issue and
  stop. Do not run `gh issue close` and do not assume an issue is fixed from the PR being merged;
  residual failing configs mean the issue stays open.
- **Landing after main moved.** `git fetch origin main && git merge origin/main`; resolve
  conflicts by keeping both sides (in `tools/e2e.py` both appended `@case` blocks stay). Verify
  with `tools/verify.sh`, then push. Do not rebase unless the Captain asks, and never
  `git reset --hard` or `git checkout -- <file>`.
- **Merging** is the Captain's call. Do not run `gh pr merge`.
- **Commit hygiene.** Add explicit paths (`git add src/... tools/e2e.py tests/e2e/...`), never
  `git add -A`; built binaries (`./tla-blood*`) and bench result files are not committed.
