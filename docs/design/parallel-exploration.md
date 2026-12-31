# Parallel exploration: where multi-core successor enumeration can pay off

Status: proposed (TLAB-245 design, 2027-01-01). Measurements and baselines are on
`main` `d9f73409`, built with the pinned Blood toolchain. This document is
design-only: no behaviour changes are proposed for the default path.

## Problem

The scoreboard standard is the corpus bench at a 2 s per-config timeout. The
corrected oracle-matched verdict rate is 92.08%, and the median remaining
timeout config needs roughly **3.4x more throughput** to finish under 2 s.
Single-thread per-state gains have flattened to 3-10% per wave (waves 60-67),
so the largest untouched lever is the 12 cores on the device.

A 2-4x multiplier is plausible, but not from "start N threads around the BFS
loop": the explorer serializes state dedupe, invariant checks, counters, error
reporting and output, while evaluation itself mutates caches inside `Module`.
This note maps what is shared, what each parallelization boundary needs, and
the smallest shippable step that does not change single-thread behaviour.

## What the tree already has

The repository is not starting from zero. `src/checker.blood` contains an
opt-in parallel successor path from PR #210:

- `check_with_config_parallel` reads `cfg.workers`, falls back to 1 when the
  module uses TLC registers, and hands `eval_jobs_par` to `check_impl`.
- `check_impl` batches `workers * 32` queued states. Each worker runs
  `successors_owned_par` against a `view Module` and returns `OwnedState`s
  (owned `Value`s, hash, per-variable hash/token flags). The main thread
  interns them into `Module.arena` with `arena_intern` and absorbs tokens in
  batch order.
- Invariants, state properties, action properties, constraints, deadlock,
  dedupe, counters and traces remain on the main thread.
- `-workers 1` is the default, so the bench and all e2e checks run serially.
  (README currently says the search is sequential; it is sequential by default
  but the opt-in path exists.)

The existing path is the natural prototype for option (b), but it bypasses
the optimizations waves 60-67 shipped: `successors_owned_par` calls
`eval_expr_try` / `lazy_next_outcomes` on the raw `Next` body instead of the
compiled `ActPlan` and guard-dispatch index (`successors_with_view`). Its
"read-only" claim is also only approximate: several hot evaluator paths can
write to `Module` caches (see below). It is therefore a warning about the
architecture, not a ready speedup.

## Where parallelism can sit

### (a) Across the actions of `Next` for one state

Split one state's `Next` into its disjuncts/arms (the existing `ActPlan.arms`
and `DispGroup` entries) and evaluate arms concurrently, merging outcomes in
arm order.

- **Needs:** each arm must get its own copy of the base `Env` (or a
  copy-on-write frame); the result must be `(arm_index, Vec<Outcome>)` so the
  main thread concatenates in the exact order of the serial evaluator. The
  arm evaluator must return owned outcomes (or arena-neutral values) because
  it cannot intern into `Module.arena`. Errors and side effects must be
  ordered by arm index, not completion time.
- **When it wins:** few states per BFS level, each expanding into many
  expensive actions or a large `\E` domain (dcache `FileRef`-style guard
  trees, `Github1445` action families, `test46`-style powerset action bodies).
- **Cost:** per-state task overhead is large relative to an ordinary state's
  successor evaluation (hundreds of microseconds to low milliseconds). Only
  worth it when an individual state's expansion is several milliseconds, or
  when combined with (b) so the unit of work is `(state, arm)` rather than
  `state`. This is the boundary that needs the compiled-arm machinery to be
  read-only first.

### (b) Across the states of one BFS level

Expand a batch of queued states concurrently (the existing design), and keep
all shared graph state on the owner thread.

- **Needs:** a strictly read-only evaluator view of `Module`; per-worker
  `Env` and owned successor values; main-thread interning, token absorption,
  key/view/symmetry canonicalization, dedupe, ordering, counters, invariant
  checks, and error selection.
- **When it wins:** wide frontiers (most dcache, eventpoll, lockref and
  tlaplus-examples models). It does not split a single chain with one state
  per level.
- **Pipeline shape:** two options. (1) Evaluate the `Next` of a queue batch
  in workers, then process the batch serially on the main thread (the current
  shape). (2) Overlap: while the main thread checks invariants/dedupes batch
  `k`, workers expand batch `k+1`. (2) is required to raise the parallel
  fraction above the share of time spent in `Next` alone; it needs a
  double-buffered handoff of owned states and careful stopping when a
  violation or limit is hit.

### (c) Across independent invariant checks

Evaluate the `inv_plans` vector (or state/action property list) concurrently
for one state, or bundle invariants into the per-state worker job with
successor enumeration.

- **Needs:** each plan is already immutable after `build_inv_plan`, and each
  check constructs its own `Env`; the worker must return `(invariant_index,
  ok, error_message, produced_regs)` and the main thread must take the first
  false/error in declaration order. Side-effect-free classification is
  required: `TLCGet`/`TLCSet` register updates and trace-building currently
  flow through the serial loop.
- **When it wins:** configs with several expensive invariants, or those where
  invariant evaluation is a large share (TLAB-225 measured Ledger as 50/50
  `Next` vs invariants). A state with one cheap invariant sees no benefit.
- **Cost:** the number of parallel tasks per state equals the invariant count,
  often 1-2; by itself this is low-yield. Bundling invariants into (b)'s
  per-state job is the better form: the state's expansion and all its
  invariant checks run in the worker, and only accepted new states are
  checked again on the main thread if needed.

## What is shared and mutable today

Blood has no globals, so every problem below is an ownership problem inside
the single `Module`, the single `Env`, and the explorer's local variables.
The ownership moves are concrete: either freeze a value before the search, or
give each worker a private copy and merge on the owner thread.

| Value | Owner today | Mutated during search by | Required for parallel |
|---|---|---|---|
| `Module.arena` (`ValueArena`) | explorer's `Module` | `arena_intern` (state construction), `state_from_env`, `absorb_state_tokens` (`absorbed` flags) | Workers must never write it. Build owned `Value`s + hashes in workers; `arena_intern` and `absorb_state_tokens` only on the main thread in canonical order. |
| `Module.tok_index` / `Module.index` / `Module.tok_texts` | explorer's `Module` | `absorb_state_tokens`, dynamic token insertion, `STACK_BUDGET_KEY`, `m.cached.insert` in `eval.blood` | Freeze the literal token table before search; keep dynamic-token absorption on the main thread. Move evaluator-internal memo caches (`cached` at `eval.blood` ~3374, stack budget in `index`) into a per-worker `EvalCache` or make them precomputed read-only. |
| `Module.cached`, `plan_fg`/`plan_gd`, `ActPlan`, `InvPlan` | main thread build phase | evaluator cache writes, plan build before BFS | Build everything before starting workers; share as immutable views. Do not lazily build or mutate plans in a worker. |
| `Env` (`vars`, `next`, `next_extra`, `locals`, `aliases`, `oplocals`, `intern_dyn`, `model_dyn`, `tlc_cache`) | current evaluation call | every evaluation | Private per worker / per job. Construct from the parent `State` arena ids; `intern_dyn` numbering is worker-local and is resolved by text when the main thread absorbs tokens. Never share an `Env` between workers. |
| `State` (`ids`, `values`, `key`, `hash`, `tlc`) | `nodes` / `queue` on main thread | pushed from successor loop | Read-only clone or lightweight owned copy per job; new states returned as owned values until the main thread interns them. |
| `nodes`, `queue`, `parent`, `depth` | `check_impl` locals | every accepted state | Main thread only. Worker results cannot append. |
| Fingerprint set (`seen`, `seen_hash`, `seen_extra`, `old_key_cache`) | `check_impl` locals | every generated state | Main thread only. Dedupe in workers would race on the first representative and change trace parent/identity-key ordering; keep membership tests serial, or barrier per level. |
| Counters (`generated`, `head`, `limit_hit`), `violations`, `poss_counts`, `regs` | `check_impl` locals | every step | Main thread only; workers return per-job data and the main loop applies the same increments in queue order. |
| Action-property cache (`act_state_only`, `prop_action_violation_base`, pending violation) | main thread per state | once per parent state when the property is state-only | Main thread; if moved to workers, return `(state_id, property_index, name, trace)` and apply after the serial successor loop to preserve precedence and `pending_av` ordering. |
| Liveness caches (`LitCache`, `ecache`, `prop_scache`/`prop_acache` in `temporal.blood`) | temporal pass locals | memoized atom evaluation over the product graph | Not shared with BFS. Parallelizing liveness needs per-worker caches and deterministic merging, or redundant pure computation with the main cache filled afterwards; keep out of phase 1. |

Two structural consequences follow.

1. **`Module` must become fully read-only during a parallel batch.** Today
   `successors_owned_par` takes `view Module`, but the call graph still
   reaches `m.cached.insert` and `m.index.insert`, and the canonical
   `state_from_env(mut m, ...)` mutates the arena. The first real
   implementation work is a read-only successor entry point that produces
   owned outcomes/states and never receives a mutable `Module`.
2. **The main thread remains the single owner of every ordering decision.**
   Interning order, token absorption order, `generated`/`distinct`
   accounting, the first representative of a hash bucket, the chosen parent
   trace, the first violated invariant and the first error all stay in
   `check_impl`'s serial loop.

## Determinism constraints that must not change

Parallelism is admissible only if every observable matches a serial run:

1. **Generated and distinct counts.** `generated` increments per successor
   outcome in queue order before filtering/dedupe; `distinct` is
   `nodes.len()`. A batch must never pre-insert or pre-count; when a violation
   or `--max-states`/`-depth` limit stops the serial loop at some queue
   position, results for later positions in the same batch must not alter
   counts, and ideally are discarded at the boundary.
2. **Verdict and violation-name parity with everystate.** The first violated
   invariant in declaration order at the first BFS state where it occurs must
   be reported. Action-property violations are accumulated and reported after
   the state's successor loop (`pending_av`); `-continue` lists violations in
   the same order. A worker that checks invariants out of order must return
   indexed results and let the main loop choose.
3. **TLC-style output ordering.** `Print`/`PrintT`, `TLCSet`/`TLCGet`,
   `TLCGetAndSet`, `TLC` counter locals, `Trace` and `_POSSIBLE` witnesses
   depend on state evaluation order. Either keep such specs on the serial
   path through a static purity gate (registers, printing, `IOEnv`,
   `RandomElement`, `Assert` side effects, `TLC*` builtins), or buffer side
   effects per job and replay them in queue order. The safer first step is
   the purity gate.
4. **Error timing.** An `EvalError`/`Assert` failure must surface at the same
   state and depth as serial, with the same message text. Workers should
   capture errors as data per job; the main loop must surface the error for
   the earliest queue position, never the first worker to finish. Likewise,
   token/arena numbering must be assigned in queue order, or state keys and
   some canonical orderings can shift.
5. **Symmetry and `VIEW`.** `fast_id` vs key paths, `old_key_cache`, and
   `identity_key` choose graph representatives. These stay serial; worker
   jobs only receive already-canonicalized states and return raw successors.
6. **BFS order and traces.** Queue FIFO order, parent links and trace
   formatting must be identical; batches must preserve job order when merging
   (the existing `for_n_bounded` chunk result order is relied on for this).

## Expected speedup on this machine

The device has 12 cores. The corpus bench currently runs four checker
processes concurrently (`--workers 4` in the bench protocol), so a
single-threaded checker effectively contends for about 3 cores of headroom;
a standalone run with 8-10 workers has the full machine. Let `f` be the
fraction of time in parallelizable evaluation (successors plus, when bundled,
invariants) and `p` the effective worker parallelism. By Amdahl:

| Share parallelizable `f` | p=3 (bench concurrency) | p=8 (standalone) |
|---|---:|---:|
| 0.60 (`Next` only) | 1.67x | 2.14x |
| 0.75 (`Next` + invariants) | 1.80x | 3.00x |
| 0.85 (`Next` + invariants + constraints) | 2.27x | 3.72x |
| 0.90 | 2.50x | 4.65x |

Realistic estimates after batch overhead, shared allocator/cache contention
and the serial dedupe/canonicalization tail:

- **Opt-in, standalone, 4-8 workers:** 1.8-3.0x on wide-frontier expansion
  configs once the compiled `ActPlan` path runs in workers; 2.5-3.75x only if
  invariants and constraints are bundled and the serial tail is under 15%.
- **At bench concurrency 4:** roughly 1.3-2.0x per config, because the
  scoreboard already uses four cores and each worker still competes for
  shared memory bandwidth. The median 3.4x gap will only close for the subset
  where per-config parallel efficiency and the serial fraction allow it.
- **Batch size matters:** `workers * 32` states is a reasonable pipeline depth
  for wide levels, but tiny levels pay a barrier each time and can regress.

### Cases where it will not help

- **Configs dominated by a single long action.** `test46` (2^16 subsets in
  one action) and similar powerset/quantifier enumerations spend their time
  inside one action of one state. Option (b) has one task; (a) only helps if
  the action has multiple arms or splittable binders, and splitting a single
  `\E` domain needs a new ordered domain-chunking design. Do not expect a
  multiplier from state-level batching here.
- **Liveness-bound configs.** TLAB-225 measured 73 of 102 oracle-backed
  timeout leads as liveness-bound. `temporal.blood` runs over the finished
  graph, and the liveness caches (`LitCache`, `ecache`) are serial function
  locals. Parallel BFS does not shorten the product-graph pass, so the end-to-end
  gain on these configs is near zero unless the liveness pass gets its own
  parallel design.
- **Small or narrow state spaces.** Worker startup, arena handoff and
  determinism bookkeeping exceed the work for a few hundred states or a
  single-state-per-level chain. Gate on estimated frontier width/state count.
- **Side-effect-heavy or TLC-register specs.** These must stay serial unless
  side effects are buffered; they gain nothing from phase 1.
- **Memory-bound configs.** Remaining per-state work is dominated by `Value`
  allocation/refcount and string interning in the shared heap; more threads
  contend on the same allocator and L3 rather than scaling linearly.

## Recommended incremental path

Each step is independently shippable and default-off until parity is proven.

1. **Step 1 (opt-in `-workers N`, no default change): read-only compiled
   successor path.** Factor the compiled `ActPlan`/guard-dispatch evaluation
   (`successors_with_view`) into a read-only worker variant that returns
   owned states/hashes/token flags instead of interning into `Module.arena`;
   have `eval_jobs_par` use it. Freeze `Module` caches (literal tokens,
   constants, plans) before the search and move evaluator-local caches into a
   per-worker cache or precompute them. Keep the current purity gate and add
   a static side-effect/register classifier. Verify identical generated,
   distinct, verdict, violation name and trace on the canary slice vs
   `-workers 1` on the same commit; default remains `workers = 1`.
2. **Step 2: pipeline and widen the unit of work.** Double-buffer batches so
   the main thread dedupes/checks invariants of batch `k` while workers
   expand batch `k+1`, or bundle invariant/constraint evaluation into the
   worker job with indexed results merged in declaration order. Gate with a
   frontier-wide heuristic (e.g. at least `4 * workers * 32` queued states)
   so narrow search graphs and small spaces stay serial.
3. **Step 3: action-level split for narrow heavy states.** For states whose
   single expansion exceeds a millisecond gate, distribute `ActPlan` arms or
   independent binders across workers with arm-ordered merge; never split
   stateful/impure actions. Use this to cover the `FileRef`/dcache guard
   families and eventual quantifier-domain chunking.
4. **Step 4: parallel invariant/property checks and then liveness.** Move
   multi-invariant checks behind the same worker job; later design a parallel
   liveness pass (per-worker atom caches + deterministic merge) only after a
   profile shows liveness configs still dominate the timeout bucket.
5. **Step 5: default enable with a heuristic.** Only after the canary and the
   full corpus bench show no verdict/name/count regressions and a measured
   gain, consider `-workers auto` by default. Keep `-workers 1` as the exact
   serial fallback and keep the opt-out documented.

The **riskiest assumption to test first** is that the hot evaluator and state
pipeline are actually safe to run as a shared `view Module` in parallel and
that Blood's runtime scales there. Concretely, before building batching or
pipelines, test the Step 1 worker path on one dcache lead (`DentryAtomic`),
one tlaplus-examples lead (`MCDisruptor_SPMC` or `Github1445c`), and a canary
slice with 1/2/4/8 workers: confirm (i) no hidden `Module` writes remain —
`cached`/`index`/arena/token mutations all moved out of workers, (ii) owned
state interning reproduces identical counts and traces, and (iii) 4-worker
wall time is materially better than 1-worker on this 12-core device. If
parallel efficiency is below roughly 1.5x at 4 workers on those leads, a
2-4x multiplier is not available from this architecture without first
removing allocator/arena contention, and the effort should be redirected to
liveness throughput or serial state-store work before building the larger
pipeline.

## Verification

Every step ships its own 260-config-or-wider slice plus the fixed canary list
from CREW.md against the PR base commit and the everystate oracle, with
`-workers 1` and `-workers N` outputs diffed for generated/distinct counts,
verdict, violation name and (on small configs) trace order. Replay every
boundary flip. No phase may change the default single-thread path or trade a
passing verdict for speed.


## Liveness-pass probe (2027-01-01, main `0c0eea69`)

The dcache liveness configs spend most of their wall time after BFS finishes.
Measured on the shared device with the same binary, single run each:

| config | workers=1 full | workers=3 full | workers=3 safety-only (PROPERTIES removed) | liveness share |
|---|---:|---:|---:|---:|
| `at_live_dir_kill` | 13.98 s | 9.29 s | 2.46 s | 76% |
| `lr_live_kill_lru` | 16.56 s | 14.97 s | 1.95 s | 86% |
| `at_live_kill_lru` | 21.20 s | 19.82 s | 2.81 s | 88% |
| `lr_live_dir_kill` | 4.51 s | 3.12 s | 1.20 s | 58% |

Worker parallelism only speeds the BFS exploration. On the liveness-dominated
configs the total speedup collapses to 1.07-1.11x because
`main.blood` calls `check_temporal_properties` after `build_graph_live`, and
neither the graph builder nor `temporal.blood` receives or uses a worker
count. The liveness caches (`LitCache`, `ecache`, `prop_scache`,
`prop_acache`) are ordinary function-local values on one thread.

### Safe extension

A safe parallel extension exists but belongs in `temporal.blood`, not in this
seam's BFS layer:

1. **Precompute atom truth tables in parallel.** After `check_property_on_graph`
   builds the property's finite atom set (`phi`, `gfs`, fairness obligations),
   evaluate `lit_state_holds` / `lit_action_holds` over all
   `(atom, state)` and `(atom, edge)` pairs in workers. `atom_holds` is pure
   for specs that pass the existing `module_parallel_unsafe` / register gate;
   each worker needs its own `LitCache` and `ecache`, and returns keyed
   `(atom_key, state_id[, edge_id]) -> bool` rows that the main thread merges
   into the existing fast/slow maps. Product-graph BFS, SCC ordering, and
   counterexample construction stay on the main thread and in the same order,
   so verdicts, traces, limits and output ordering are unchanged. Capture
   `EvalError` per key and replay the first error in graph order; fall back to
   the serial path on any unsupported/impure atom. This removes the atom
   evaluation share (TLAB-225's profile put `atom_holds` at ~13% inclusive with
   the surrounding `eval_action_op`/`node_action_ok` path another ~21%). It
   does extra work for product-unreachable states, so gate it on graph size.
2. **Multiple properties:** property loops in `check_temporal_properties` are
   independent given read-only `Module`/`StateGraph` and per-property caches.
   Parallelizing them is safe but does not help configs like these that declare
   a single `PROPERTIES Terminates`.
3. **Graph build:** `build_graph_impl` is also single-threaded and accounts for
   the safety-only time above (12-42% of these configs); wiring the existing
   `workers` batch path into that builder is the smaller, in-seam follow-up.

Exact touchpoints for the atom-table extension: `src/temporal.blood`
`check_temporal_properties` (needs a workers parameter), `check_property_on_graph`,
`check_ltl`, `lit_state_holds`, `lit_action_holds`, `atom_holds`, `LitCache`;
`src/main.blood` callers of `check_temporal_properties` in the liveness path.

