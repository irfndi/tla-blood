# Skill — verify an issue repro

Use when you must decide whether an issue is fixed on `main`, or prove a fix.

0. Read the verdict, not the count match. `status: invariant` (a violated
   `INVARIANT`/`PROPERTY`, exit 12) means the bug still reproduces on this code: the issue is
   **not** fixed, even when the counts match the oracle exactly — the oracle agreeing on a
   violation confirms the bug, not a fix. The fixed outcome is `status: ok` with the invariant
   actually checked.
1. Build the binary you will test, after your last edit:
   `export PATH="$HOME/.blood/bin:$PATH"; blood build tla_blood.main -o ./tla-blood`
2. Pair the spec with its config. Either run `./tla-blood Spec.tla --cfg Spec.cfg -json`, or pass
   `--invariant NAME`. A spec run without a cfg or invariant only checks deadlock and returns
   `{"status":"ok"}` — never take that as a fix.
3. Prefer a config that names the failing property (`INVARIANT`/`PROPERTY`). Compare the JSON
   (`status`, `name`, `generated`, `distinct`, `depth`) with `everystate` when it is on PATH.
4. When the repro is a corpus config, also check the residual error classes (e.g. re-run the
   configs from the last bench results that mention the issue's symptom) before saying fixed.
5. Record the exact command, exit code and counts in the issue comment and the report. If a
   residual still fails, say the issue is partially fixed and list the residue.

Common traps: a bare-spec `ok` (deadlock-only), a stale `./tla-blood`, a spec whose sibling
`.cfg` belongs to a different module (invalid corpus pairing), and oracle disagreement that the
JSON status hides.
