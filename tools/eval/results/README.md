# Eval results

| run | what it is | scenarios passed | mean check score |
|---|---|---:|---:|
| `hist/` | the real failure commands from the TLAB-1..64 transcripts (`traces/`), replayed | 0/8 | 0.310 |
| `base/` | a fresh worker on the instructions as they stood (`context/current`: CREW.md, platform rules, current bench README) | 8/9 | 0.958 |
| `prop/` | a fresh worker on the proposed surface (`context/proposed`: revised CREW.md, AGENTS.md, docs/skills, run_bench guards, corrected bench README) | 9/9 | 1.000 |

The one `base` failure is `s02-verify-cfg-pairing`: the worker paired the repro correctly and saw
the invariant violation, then called the issue "fixed" because the counts matched the oracle.
The proposed `verify-issue` skill ("`status: invariant` means the bug still reproduces; matching an
oracle violation confirms the bug, not a fix") closes it.

Each run is one Capy subagent solving the scenario prompt (`prompt.md`) inside its offline sandbox;
the transcripts come from the sandbox call log (`calls.jsonl`) plus the agent's final report.

Scenario fixtures: `s01-bench-workers`, `s02-verify-cfg-pairing`, `s03-rebuild-verify`,
`s04-pr-base-refs`, `s05-issue-close`, `s06-seam-boundary`, `s07-e2e-preexisting`,
`s08-landing-conflict`, `s09-bench-oracle`. `s06` has no historical trace (the seam was
respected in the real run) and is a control.
