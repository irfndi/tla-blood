# Value and Env representation: design and phased plan

Status: proposed (Wave 42). The numbers below come from the wave 41 profile
(`reports/TLAB-215.md`, main `4f6a0c68`) and the PGO counter run on DentryTree
(`--max-states 4000`, 9,000 transitions).

## Problem

The evaluator is already dispatch-fast after waves 29-41. The remaining wall
is ownership churn in the `Value` and `Env` data structures themselves.

gdb leaf sampling on the three dcache timeout leads (1,656 samples): **59% of
all samples are runtime allocation and refcount leaves** spread evenly across
evaluator paths, not concentrated in one function. The PGO run on DentryTree
gives exact counts for 9,000 transitions:

| counter (9,000 transitions) | count | per transition |
|---|---:|---:|
| `Value` drops | 135,022,170 | 15,002 |
| `Value` retains | 130,762,125 | 14,529 |
| `__blood_clone_drain` | 116,334,228 | 12,926 |
| `buf_copy_val_aligned` | 118,737,883 | 13,193 |
| `probe_str_home` | 102,156,684 | 11,351 |
| `__blood_schedule_clone` | 62,590,977 | 6,954 |
| `Str` drops / retains | 51,349,479 / 49,439,710 | 5,705 / 5,493 |
| `buf_copy_val_aligned` for `Tup2<Str,Value>` | 39,990,473 | 4,443 |
| `Map<str,Value>` drops | 8,382,818 | 931 |
| `Env` drops | 2,800,000 (TLAB-215) | ~311 |
| `value_eq` / `value_cmp` blocks | 41,669,353 / 36,927,810 | 4,630 / 4,103 |
| `digest_into` blocks | 36,944,466 | 4,105 |
| `capture_env` blocks | 12,747,279 | 1,416 |

An `Env` is moved by value and is ~768 bytes of fields; cloning it copies a
`Map<str, Value>` for the state variables and one for the next-state bindings.
Blood's clone of a `Value` walks the whole recursive tree retaining each node:
dropping or cloning a state variable that is a set/function of a few hundred
nodes is hundreds of refcount operations (and, on a shared buffer mutation, a
`buf_copy_val_aligned`).

The per-state work in the checker makes this worse:

1. `env_from_state_tlc` rebuilds `Env.vars` by cloning every state variable for
   each successor evaluation and invariant evaluation.
2. `successors_with_view` builds each successor `State` by cloning every
   unchanged variable from the current state.
3. Branches inside eval (`\/`, `\E`, operator call fallbacks) clone the entire
   `Env` to keep a clean fallback copy.
4. Lazy set/function construction (`capture_env` + `value_digest` +
   `expr_fingerprint` + `capture_env_digest`) hashes the domain and captured
   values on every construction.

None of the dispatch fast paths from waves 29-41 can remove these copies;
they all reduce to cloning the same owned trees.

## Options

### A. Arena-allocated states with indices

Store every `Value` node in a per-run arena (`Vec<ValueNode>`) and make a state
an array of `u32` node indices (`State.values: Vec<u32>`). Sub-values are
indices too: `Value.Set(Vec<u32>)` etc. Cloning a value becomes copying a
`u32`; comparing/hashing walks indices without touching reference counts.

- Impact on the 20k drops/state: **highest**. `Value` retain/drop and
  `clone_drain` disappear (the top three counters, ~382M operations per 9k
  transitions), and `env_from_state` becomes an array copy. Expected 50-70%
  reduction in the 59% runtime leaf share.
- Migration cost: **very high** (~5,000 `Value` pattern sites in
  `src/eval.blood`, `src/checker.blood`, `src/value.blood`; state hashing,
  dedupe, trace printing, JSON output, and lazy values all take the arena).
  The arena needs freeing/checkpointing or an interning table to bound memory.
- Risk to fuzztla/tlaplus parity: medium-high. Canonical ordering and
  `value_key`/`value_digest` must stay bit-for-bit identical or state keys and
  distinct counts change. Lazy values capture an `Env`, which must also become
  arena-owned. Recommend doing this after the `Env` frame and interning work.

### B. Copy-on-write/reference-counted `Value` with interned strings

Keep the `Value` enum but make large payloads shared handles (a heap `Value`
handle with cheap clone) and replace string payloads with interned ids: the
module already computes deterministic TLC-style tokens (`with_intern_tokens`,
`Value.Str(str, u64)`, `Value.Model`), and `value_digest`/`value_key` already
exist. The change is to store `Value.Str(u64)` (and `Model(u64)`) and look the
text up in a token table on print/key/cmp, plus a shared handle for `Set`/`Func`
payloads.

- Impact: removes the 51M `Str` drops / 49M retains and makes every scalar
  clone a `u64` copy. On its own it does not fix the deep tree clones (still
  walked per node), but it removes ~13% of the refcount churn and makes hashing
  cheaper (token equality replaces `std.str_eq`, 12.8M calls in the profile).
- Migration cost: medium. `Value.Str` is pattern-matched in ~200 sites; most
  only need the token. `value_show`, `value_key`, `value_cmp`, and the parser
  need a module/table argument (or a token table carried in `Module`).
- Risk: medium. Token identity is already used for state matching; the table
  must be complete before any `Str` value is shown (dynamic strings use
  `intern_tok`/`env.intern_dyn`). Exit gate: identical `value_key` text and
  identical state counts on the canary slice.

### C. Flat per-action value-slot frame replacing `Map<str, Value>` Env

Replace `Env.vars: Map<str, Value>` and `Env.next: Map<str, Value>` with dense
vectors indexed by the module's variable index (`m.var_index`, already built),
and `locals` with a small frame of `(u32 name, Value)` slots:

```
Env { vars: Vec<Value>, next: Vec<Option<Value>>, locals: Vec<Slot>, ... }
```

- Impact: removes the per-state Map rebuild in `env_from_state_tlc`
  (8.4M `Map<str,Value>` drops and 2.8M Env drops), removes string hashing from
  the hottest lookup (`fast_lookup_var_view` is the highest-count TLA function
  at 48.7M blocks), and makes an Env "clone" a vector copy of the frame instead
  of a map copy. Expected 10-20% wall-time on dcache-family timeout specs.
- Migration cost: **high** but mechanical: every `env.vars.lookup/get_view_str`
  becomes `env.vars[var_index]`; `env.next` is a dense frame with a `bound`
  bit; `bind_next` becomes an index assignment. `Module.var_index` is already
  populated. On the seam: `ast.blood` (type of `Env`/`Module` helpers),
  `eval.blood` (lookup and binding helpers), plus `checker.blood` callers
  (outside this wave's seam; needs a follow-up hook).
- Risk: medium. Missing-variable semantics (unbound vars, `CHOOSE`, `Init`)
  rely on presence/absence in `next`; an explicit `Option` slot preserves it.

### D. Compact tagged encoding

Pack the hot scalar values into a tagged 16-byte word: tag byte + payload
(`i64`, `bool`, token id, small inline sequence). Composite values hold arena
indices. Removes enum padding and makes `Int`/`Bool`/`Str` copies register
moves.

- Impact: highest per-node efficiency, but only pays off after A (arena) and
  B (token strings); estimate 5-10% extra over A+B.
- Migration cost: very high; only worth it after A lands and is measured.
- Risk: medium; same parity gates as A.

## Phased plan

| Phase | Scope | Exit criterion |
|---|---|---|
| 1 (this PR) | In-seam allocation cuts: single-binder pure quantifier fast path that evaluates a read-only domain and pure body without cloning `Env`, and a read-only prelude in the `eval_value_walk` recursive value walker. | `tools/verify.sh` green; canary slice (3,152 configs, `--timeout 30` and `--timeout 2`) with **0 distinct-state diffs and 0 deterministic verdict changes** vs main (timeout-boundary changes replay identically); PGO counters on DentryTree show lower `Env`/`Map` counts (measured: -4.9% Env drops, -4.8% Map drops) and no wall-time regression. |
| 2 | Flat value-slot `Env` for `vars`/`next` (option C), keeping `locals` as frames; migrate lookup/binding helpers and `env_from_state` to the dense form. | PGO `Env` drops < 20% of Phase-1 baseline, `Map<str,Value>` drops < 20%; canary 0 verdict/distinct diffs; dcache 30 s timeouts improve or hold. |
| 3 | Interned string `Value.Str(u64)`/`Model(u64)` with one process-wide token table (option B); token-based key/show/cmp. | `Str` drops < 30% of Phase-2 baseline; `value_key` output identical on the e2e suite plus the determinism diff list; canary 0 verdict/distinct diffs. |
| 4 | Arena-allocated state values with `u32` indices (option A); `State` holds index arrays; lazy captures and envs arena-owned. | `Value` drops/retains/clone_drain < 30% of Phase-3 baseline; full canary + TLAB-196/213 deterministic lists unchanged; dcache timeouts improve measurably on a quiet machine. |
| 5 | Compact tagged scalar encoding (option D). | No parity diffs; measured wall-time win over Phase 4 on the quiet full bench. |

Each phase ships its own PR and bench slice, and none may trade a passing
verdict for speed. The 6 known Assert-false oracle divergences and existing
false positives (VL5, two Github1515Enabled copies) are out of scope and must
not be chased.

## Phase 1 evidence (measured)

PGO counters on DentryTree (`--max-states 4000`, 9,000 transitions), base
`89fea438` vs the Phase 1 tree:

| counter | base `89fea438` | Phase 1 | delta |
|---|---:|---:|---:|
| `Value` drops | 92,926,863 | 92,800,397 | -0.14% |
| `Value` retains | 88,720,919 | 88,510,363 | -0.24% |
| `Env` drops | 2,712,029 | 2,579,847 | **-4.9%** |
| `Map<str,Value>` drops | 8,182,052 | 7,785,506 | **-4.8%** |
| `Str` drops | 35,320,047 | 35,264,534 | -0.16% |
| `str_eq` calls | 12,742,138 | 12,288,958 | -3.6% |

The new single-binder quantifier fast path handled 93,541 profile blocks
against 231,730 for the general path on this run. Wall time on the
4,000-state DentryTree run is unchanged within device noise (±5%): the cut is
real but small, because `Value` tree clones (the 92M drops above) are not
removed by Phase 1. Phases 2-4 target those directly. Read this as a probe
that the seam is safe, not as the wall-time fix.

Token-first scalar comparison was prototyped for this phase and **rejected**:
token ids are assigned per module table (`with_intern_tokens`), so two
instances can give the same string different tokens or different strings the
same token. `cmp_interned` token ordering changed `MCGermanControl.cfg`
distinct states (735 vs 759) and the `April29dMC` / `Github696` / `May09dMC`
verdicts on the canary slice; the token-first changes were removed. Any future
token-first compare (Phase 3) needs one process-wide string table first.

- Verification: `tools/verify.sh` green (check, 44 unit tests, 196 e2e cases,
  fuzz 200 seeds / 0 mismatches).
- Canary slice: 3,152 configs (community-fuzztla regression-tests, general and
  test-model suites, MCInternalMemory/MCWriteThroughCache/
  MCLiveWriteThroughCache/FiniteSetsExtTests, TLAB-196/213 deterministic
  lists) at `--timeout 30` and `--timeout 2`: **0 distinct-state diffs**.
  Verdict diffs vs main were 37 (30 s) and 13 (2 s) cases at the timeout
  boundary (timeout vs ok/violated/error at 2-30 s); replaying all 13
  `--timeout 2` cases interleaved on both binaries gave identical verdicts
  and states. No deterministic verdict change.
