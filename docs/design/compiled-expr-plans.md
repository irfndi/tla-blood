# Compiled expression plans: the next structural evaluator speed lever

Status: proposed (Wave 59, TLAB-238). Measurements are on `main` `7d4c09bb`,
built with Blood 0.0.28 (`--symbols`) against the benchmark corpus.

## Problem

After the value arena (#337), interned strings (#334), dense `Env` (#333),
compiled `Next`/action plans (#327, #341), guard dispatch (#342), per-state
action-property cache (#343), filtered powerset/quantifier enumeration (#344),
on-the-fly liveness (#345), quantifier hoists (#355/#356), and symbolic record
sets (#351), the remaining 30 s bucket is still dominated by evaluating
expression trees.

Three representative configs, one per failing group, were profiled with the
repository's profiling setup (gprofng and gdb leaf sampling of the symbols
build). The device was under load 45-55 from a concurrent full-corpus bench,
so the numbers below are user CPU from a single process, not wall time.

| config | work completed | user CPU | per distinct state | profile |
|---|---:|---:|---:|---|
| dcache `DentryAtomic` `cas_parallel_lru.cfg` | 31,131 generated / 11,936 distinct (complete) | 15.01 s | 1.26 ms | 247 samples |
| tlaplus-examples `Disruptor` `MCDisruptor_SPMC.cfg` | 12,857 generated / 4,000 distinct (`--max-states 4000`) | 6.04 s | 1.51 ms | gprofng, 6.11 s |
| tlaplus `Github1445` `Github1445c.cfg` | 32,776 generated / 16,392 distinct (complete) | 32.09 s | 1.96 ms | 298 samples |

The three profiles name three variants of the same structural cost.

**dcache: recursive tree walking and per-name resolution.**
On `DentryAtomic`, 45% of samples are inclusive in `eval_expr`, 22% in
`eval_value_walk`, 26% in `eval_op_call`, 13% in `eval_quant_raw`, and 15% in
`invariant_eval_plan`; 11% are in `buf_copy_val_aligned`. Leaves are spread
across `Value` retain/drop, `var_name_hash`, `local_index`,
`fast_lookup_var_view`, `probe_str_home`, `find_with_arity_idx`, and generic
buffer growth. There is no single hot node left: the cost is the recursive
dispatcher plus resolving the same names and operator definitions thousands of
times per state.

**tlaplus-examples: operator application re-substitutes expression trees.**
On `MCDisruptor_SPMC`, inclusive shares are `eval_op_call` 95%, `eval_apply`
44%, `eval_builtin_op_call` 40%, and `subst_expr` 23%; libc allocation/copy
leaves are 30% exclusive. The call chain in the profile is
`eval_expr -> eval_op_call -> eval_op_call_generic -> eval_let_eager ->
... -> eval_apply -> resolve_selector_expr -> resolve_qualified_flat ->
subst_expr`. Every qualified/instantiated application clones and substitutes
the body's `Expr` tree before evaluating it.

**tlaplus liveness: owned state values copied into every atom environment.**
On `Github1445c`, the first 8,000 states explore in 0.08 s user; the complete
run takes 32 s because liveness runs over the finished graph. An incomplete
run does not enter liveness, which is why the difference is so sharp. Of 298
leaf samples, `Value` retain/drop alone is 27%, `__blood_schedule_clone` 8.4%,
and `Buf<Value>` retain/dispose/copy shows up in a third of stacks. Inclusive
shares are `atom_holds` 13%, `eval_action_op` 12%, `node_action_ok` 9%, and
`check_ltl`/`check_property_on_graph` 7.4% each. `state_values_map`,
`cached_state_values`, `state_env_cached`, and `step_env_cached` in
`src/temporal.blood` store `Vec<VarSlot>` with owned `Value` trees, so every
liveness atom evaluation deep-clones state values for both `s` and `t`.

## Proposed change: compile side-effect-free expressions once into `ExprPlan`

The highest-leverage next change is to stop walking `Expr` and re-resolving
names/calls at run time. Build an immutable, module-local `ExprPlan` for every
side-effect-free expression that the checker evaluates repeatedly (invariants,
guard atoms, quantifier bodies, membership right-hand sides, liveness atoms),
and evaluate the plan against a borrowed environment.

The plan stores a flat instruction array and a static slot map:

- `ExprPlan { code: Vec<PlanOp>, nslots: u64, has_binder: bool, fallback: bool }`
  where `PlanOp` is a small closed enum for the pure fragment: constants,
  `Var(slot)`, `Prime(slot)`, `Local(binder_frame, offset)`, field/apply,
  short-circuit boolean ops, integer comparisons/arithmetic, equality, `\in`,
  quantifiers, `IF`/`CASE`, tuples/records/sets, and `Call(def_idx, argv)`.
- Resolution happens once in a new `compile_expr_plan(m, e, scope)` helper.
  It mirrors the existing lookup order exactly: locals, operator locals,
  module variables, `m.cached` constants, zero-argument defs, builtins. A node
  is marked `fallback` if any name, alias, lambda, qualified instance call, or
  impure construct does not resolve statically; the caller then uses today's
  evaluator unchanged.
- Calls are compiled to `Call(def_idx, argv)` plus per-def parameter slots.
  A separate one-time `CallPlan` resolves qualified names
  (`resolve_selector_expr`/`resolve_qualified_flat`) and operator aliases, so
  hot evaluation never calls `subst_expr` or re-resolves a qualified name.
  Argument expressions whose values are needed as `Expr` (higher-order
  parameters) legitimately fall back.
- The evaluator produces `VRef` (borrowed `view Value` or owned temporary)
  and reads module variables from the existing `Env` `VarSlot.aref` arena
  references. Quantifier and `\in` binders use a single mutable binder frame
  with an undo entry; only outcome-producing branches that escape the frame
  clone the `Env`, preserving current multi-outcome semantics.
- For liveness, the input environment is built from the existing `State.ids`
  arena references (`Env.with_values` / dense `VarSlot.aref`) instead of
  `state_values_map` deep-cloning `Value` trees, so cached state values are
  `Vec<u32>` rather than `Vec<VarSlot>` with owned values.

### Exact touchpoints

- `src/ast.blood`: `Module` (per-module plan cache / `ExprPlan` storage),
  `ActPlan`, `ActArm`, `ActStep` (compiled action guards and assignments).
- `src/eval.blood`: `Env`, `VarSlot`, `VRef`, `eval_expr`,
  `eval_expr_slow`, `eval_binary`, `eval_binary_slow`, `eval_and_slow`,
  `eval_bool_rhs`, `eval_single`, `eval_value_walk`, `eval_value_ro`,
  `fast_lookup_var_view`, `eval_op_call`, `eval_op_call_generic`,
  `eval_apply`, `resolve_selector_expr`, `resolve_qualified_flat`,
  `subst_expr`, `eval_in_generic`, `eval_quant_raw_general`,
  `eval_quant_single_pure_fast`, `fast_quant_eq_result`,
  `env_var_view`, `env_set_var_idx`, `env_set_var_ref_idx`, `local_index`,
  `find_with_arity_idx`.
- `src/checker.blood`: `check_impl`, `InvPlan`, `invariant_eval_plan`,
  `build_act_plan`, `successors_with_view`, `compiled_next_states`,
  `disp_outcomes`, `env_from_state_tlc`, `state_from_env`.
- `src/temporal.blood`: `state_values_map`, `cached_state_values`,
  `state_env_cached`, `step_env_cached`, `state_env`, `step_env`,
  `atom_holds`, `lit_action_holds`, `node_action_ok`, `check_ltl`,
  `check_property_on_graph`.
- `src/value.blood`: `ValueArena`, `arena_value`, `VRef`, `value_eq`,
  `value_digest`, `value_key` (unchanged semantics; new callers only).

The old evaluator stays as the fallback path for every expression the
compiler declines. Nothing about canonical value representation, state keys,
or the arena changes.

### Expected speedup

- dcache family (`DentryAtomic`/`DentryTree`): **1.3-1.5x** on state
  expansion. The measured path is 45% `eval_expr`, 22% `eval_value_walk`, and
  26% `eval_op_call`, with 11% buffer copies; removing dispatch, repeated name
  lookup, and `Expr`/`Env` copies from the pure guard/quantifier hot path is
  the bulk of that. A 30-45% cut of the sampled evaluator cost puts the
  1.3-1.5x range; configs currently finishing at 20-29 s are the first to
  cross 30 s.
- tlaplus-examples (`MCDisruptor_SPMC`): **1.5-2.0x**. `subst_expr` is 23%
  inclusive and `eval_apply` 44% inclusive; a one-time call plan removes the
  per-call tree clone and qualified-name lookup entirely from that chain. The
  4,000-state run goes from 6.0 s toward 3.0-4.0 s.
- tlaplus liveness configs (`Github1445c` and peers): **1.4-1.8x**. The
  profile attributes ~27% of leaves to `Value` retain/drop and ~24% to
  `Buf<Value>` copies/disposals, driving the 32 s graph liveness pass. Arena
  references in `state_env_cached`/`step_env_cached` plus compiled atom
  evaluation removes those deep copies; the same 16,392-state run lands
  around 18-23 s on a quiet machine.
- Overall: **1.25-1.7x on the timeout bucket**, smallest on configs whose
  cost is dominated by set/function enumeration already served by symbolic
  paths.

## Correctness risks and invariants that must not change

1. **Lookup and shadowing order.** Compile-time resolution must reproduce the
   existing precedence of locals, operator locals (including lambdas and
   instance parameters), module variables, cached constants, zero-argument
   defs, builtins, primed bindings, and `INSTANCE` qualified aliases. Any case
   that cannot be proven static must stay on the current evaluator.
2. **Generated/distinct counts and ordering.** `\E`/`\A`, `\in` binding,
   powerset and quantifier enumeration, lazy/symbolic sets, sorting of
   successor outcomes, and graph edge order must be bit-identical. BFS order
   affects which state is reached when `--max-states` and traces are printed,
   so optimization may not reorder evaluation.
3. **Verdict names and witnesses.** Violation names, invariant/property names,
   liveness counterexamples, and printed trace formatting must not change.
   The fallback path must preserve the exact current error text and the point
   at which an error occurs (no eager compile-time evaluation of `DIV`,
   `CHOOSE`, type errors, or unknown identifiers).
4. **Liveness.** Fairness, `ENABLED`, state/action atoms, `TLCGet`/
   `TLCGetLevel` locals, `view_merged`/`sym_used` cache-disabling paths, and
   on-the-fly vs full-graph liveness must stay equivalent. Liveness cache keys
   must continue to distinguish `(s, t)` correctly after moving values to
   arena indices.
5. **Symmetry and views.** Symmetry reduction and state views depend on
   canonical value equality/order and arena keys. `ExprPlan` must not alter
   `Value` representation, hashing, sorting, or lazy forcing.
6. **Side effects.** `Print`, `PrintT`, `TLCSet`, `TLCGet`, `IOEnv`,
   `Assert`, `RandomElement`, `Trace`, and `ENABLED` interact with evaluation
   order and state capture; these expressions must remain on the current
   path or be explicitly classified impure at compile time.
7. **Operator-call semantics.** Operator arguments can be expressions
   (higher-order operators), not only values; inlining or caching a call
   body must preserve capture avoidance, parameter shadowing, recursive
   operator depth limits, and alias resolution. Only value-argument,
   non-recursive calls are eligible for the compiled `CallPlan`.
8. **TLC output parity.** Exit codes, JSON/text status, `distinct`/`generated`
   fields, and report order must match TLC/everystate as today. Every phase
   runs the canary slice with both `--timeout 30` and `--timeout 2`, and
   replays any boundary flips; a speedup may not trade a passing verdict.

## Rejected alternatives

- **More targeted fast paths in `eval_value_ro`/`eval_binary`.** Wave 52 has
  already mined the cheap shapes. The profile shows costs spread across the
  dispatcher and resolution, not one node.
- **Start with the full arena-index value VM (wave 42 Phase 4 extension).**
  It removes the remaining `Value` copies but is a ~5,000-site migration and
  does not by itself stop the `subst_expr` clone path or repeated name
  resolution. It is better sequenced after the compiled plan gives the
  evaluator a static frame to target.
- **Cache raw `subst_expr` results by expression text.** Unsafe across
  module instances and token tables, and vulnerable to capture/shadowing
  mistakes; a compiled per-module call plan has the same win with explicit
  scope.

## Phased plan

Each phase is independently shippable and gated by verification.

| Phase | Scope | Exit criterion |
|---|---|---|
| 1 | **Arena-reference liveness envs.** Replace the owned `Vec<VarSlot>` value caches in `src/temporal.blood` with arena ids and `Env` `aref`s; keep cache keys and semantics. | `Github1445c`/queue liveness CPU improves; identical verdicts, counts, names; `tools/verify.sh` green. |
| 2 | **CallPlan and operator-resolution cache.** Compile operator/qualified call bodies once in `with_fast_guards` or a module plan; remove `subst_expr`/`resolve_selector_expr` from hot value-argument calls; fallback on higher-order / dynamic operators. | `MCDisruptor_SPMC --max-states 4000` at least 1.4x faster, identical 12,857/4,000 counts; canary slice 0 diffs. |
| 3 | **Pure `ExprPlan` compiler/evaluator.** Implement the closed op set, static slot resolution, `VRef` results, and scoped binder frames for guards, invariants, quantifier bodies, and `\in`; switch `invariant_eval_plan`, `successors_with_view`, and `eval_in_generic` through the fallback-aware entry point. | `DentryAtomic cas_parallel_lru` at least 1.25x faster at equal counts; 247-sample profile shows evaluator share down; canary 0 distinct/verdict/name diffs. |
| 4 | **Compiled action / `Next` integration.** Lower `ActArm`/`ActStep` guards and assignments into plans; write successor frames directly into `state_from_env` slots instead of cloning `Env` per outcome. | Dentry family throughput improves again; generated/distinct exact; full canary + 200-seed fuzz clean. |
| 5 | **Arena-backed intermediate values.** Move remaining owned `Value` temporaries in plan evaluation to arena/VRef sharing where lifetime permits; keep forcing points identical. | PGO/counters show `Value` retain/drop at least 50% below Phase 4; parity gates green. |
| 6 | **Liveness atoms and graph cache on plans.** Compile liveness state/action atoms, reuse the Phase 3 evaluator, and reduce per-edge `LitCache`/env churn. | Liveness-heavy configs (`Github1445c`, queue, lockref) show the predicted 1.4-1.8x liveness gain; fairness/assumption suites unchanged. |

Every phase keeps the existing evaluator as fallback and ships its own
260-config-or-wider slice with the canary list described in CREW.md, compared
to the PR base commit against `everystate` with state counts and verdict names
checked. No phase changes `Value` canonicalization, token assignment, state
hash order, or report schema.
