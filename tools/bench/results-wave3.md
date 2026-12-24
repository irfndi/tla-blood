# tla-blood benchmark results — wave 3 triage (main b7284f4 after #110)

Raw: 3,593/6,623 cases produce ok/violated (54.3%), elapsed 630.6s, everystate=on.
Breakdown: ok 2,108, violated 1,485, error 1,101, timeout 620, incomplete 0, no-spec 1,309.
Valid-input oracle (everystate returns ok/violated): 2,578/3,301 produce a verdict (78.1%); exact match (verdict, invariant name, distinct count): 1,674/3,301 (50.7%).
Parse/config/PlusCal errors: 50 total (31 oracle-backed).
Soundness/differential: 56 false positives, 409 missed violations (372 LET-init 0-state false ok, 37 temporal/liveness), 81 invariant-name mismatches, 358 distinct-count mismatches.
Command: `python3 tools/bench/run_bench.py --bin ./tla-blood --timeout 2 --workers 8 --max-states 20000 --out tools/bench/results-wave3` (binary main b7284f4).

## Ranked remaining blockers (wave 3 dispatch)

Ranked by oracle-backed configs affected (everystate returns a verdict for the same cfg), then raw configs. `blocked` = no tla-blood verdict (error/timeout) unless noted; rows 2-4 are wrong-verdict/soundness classes.

| rank | root cause | blocked (raw) | oracle-backed | issue | minimal repro / note |
|---:|---|---:|---:|---|---|
| 1 | Timeouts at 2 s cap (evaluator/exploration performance) | 620 | 408 | #83 (perf), #67 (prism) | community-fuzztla/regression-tests/tlc-performance/tlc-performance-003-repro/M.tla (everystate ok 6; tla-blood >2 s); community-tlx/tests/specs/L12 (ok 3); tlx-031 ConstantBound (violated 2) |
| 2 | Init wrapped in LET under SPECIFICATION yields 0 states (silent false ok) | 372 | 372 | #111 | community-linux-formal/kernel/dcache/atomic-count/tla/DentryAtomic.tla + imb_a_fuse.cfg (tb ok/0 states; everystate FreezeHeld violated, 66 distinct); minimal LetInitSpec |
| 3 | False positives vs everystate | 56 | 56 | #90 | community-fuzztla/regression-tests/ttla/ttla-007-repro/InfiniteFinite.tla (tb Inv violated, es ok); 28 newly evaluated configs |
| 4 | Liveness / temporal-property mismatches (missed violations) | 37 | 37 | #99, #90 | community-tlx/tests/specs/VL3.tla + VL4.tla (tb ok 2 states; everystate violated Live) |
| 5 | Undefined-expression / type-error semantics (mostly fuzztla expected-error) | 248 | 35 | audit | everystate-003-repro/AngleStutter.tla (CASE has no matching arm); CHOOSE/div-by-zero/key-not-in-domain |
| 6 | Unknown operator (operator symbols, WF subscripts, stdlib/community modules) | 89 | 34 | #55, #62 | tla-ts .../github687/Github687spec.tla (`$$`); irontla-004-repro/ParamLabel.tla (`::`); community-tlx DyrReduce (`Half`); WF_x/WF_vars |
| 7 | Unknown identifier (INSTANCE / multi-module scoping residual) | 76 | 33 | #85, #101 | tlaplus test61.tla (`IM!Init`); tla-ts instances/Binders.tla (`y_r`); AssignmentInit.tla (`s`) |
| 8 | Evaluation recursion limit exceeded | 59 | 31 | #112 | community-fuzztla/regression-tests/TLC/tlc-019-repro/PrefixOverflow.tla + .cfg (everystate violated Live, 6 distinct) |
| 9 | Parser / config / PlusCal gaps | 50 | 31 | #62 | community-tlx/tests/specs/SX1.tla (`unexpected token << at top level`); everystate/test/regress/Labels.tla |
| 10 | Tuple index out of bounds | 157 | 24 | #88 | community-fuzztla/regression-tests/everystate/everystate-015-v7/ConstantFalseTableau.tla (`tuple index 2 out of bounds`) |
| 11 | Operator arity / application resolution | 47 | 23 | #92 | community-mongodb-tla/MultiShardTxn/MCMultiShardTxn.tla (`CC!CT_RC takes 2 arguments, got 0`) |
| 12 | Primed/LET/UNCHANGED and variable-assignment scoping | 50 | 22 | #87 | irontla-046-v4/PrimedDefinition.tla (`primed variable x is not bound`); community-ewd998/MCEWD998.tla (`variable terminationDetected is not assigned`) |
| 13 | Bags operators (:>, @@, (+), bag ops) | 24 | 18 | #31 | community-tlaplus-communitymodules/tests/GH037/ShiVizTests.tla (`@@ requires functions`); tlaplus test49.tla |
| 14 | Temporal/liveness property evaluation errors | 21 | 17 | #113, #99 | community-tlx/tests/specs/TSXPropParam.tla (`temporal operator [] cannot be evaluated`); temporal nesting too deep |
| 15 | Quantifier/set comprehension residual | 40 | 16 | #86 | community-fuzztla/regression-tests/irontla/irontla-020-v7/SubsetBound.tla (`quantifier domain must be a set`) |
| 16 | Assertion failed (spec-expected / oracle disagreement) | 26 | 14 | audit | tlaplus/general/tests/test16.tla |
| 17 | Unknown invariant/property/constraint (cfg pairing + PlusCal translation) | 166 | 13 | audit, #62 | tlaplus/.../test-model/DieHard.tla (PlusCal comment block); EWD998Chan ACTION_CONSTRAINT |
| 18 | Other runtime errors | 48 | 4 | — | blood trap arena_out_of_memory in eval_arith_cmp (UnionTailComparison); misc |

Issues: new #111 (LET-wrapped Init under SPECIFICATION -> 0 states), #112 (evaluation recursion limit), #113 (`[]` in PROPERTY bodies); closed as fixed #84, #91, #94, #95, #96, #97, #98, #102, #103; updated #31, #55, #62, #67, #83, #85, #86, #87, #88, #90, #92, #99, #100, #101, #104.

| source | cases | pass | violated | error | timeout | es compared | match | mismatch | es-error (tb ok) |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| community-blockingqueue | 10 | 2 | 0 | 4 | 4 | 8 | 3 | 2 | 1 |
| community-bookkeeper-tlaplus | 4 | 0 | 0 | 3 | 1 | 4 | 0 | 1 | 0 |
| community-ceph-consensus | 11 | 0 | 0 | 1 | 10 | 11 | 8 | 2 | 0 |
| community-ewd998 | 9 | 5 | 1 | 3 | 1 | 8 | 4 | 2 | 0 |
| community-fpaxos-tlaplus | 1 | 0 | 0 | 1 | 0 | 0 | 0 | 0 | 0 |
| community-fuzztla | 1404 | 1013 | 791 | 383 | 8 | 838 | 513 | 211 | 296 |
| community-irontla | 74 | 61 | 14 | 11 | 2 | 67 | 49 | 14 | 0 |
| community-jolt-tla | 10 | 0 | 0 | 10 | 0 | 10 | 0 | 0 | 0 |
| community-kafka-tlaplus | 35 | 2 | 0 | 0 | 33 | 35 | 28 | 7 | 0 |
| community-linux-formal | 2208 | 919 | 14 | 1144 | 145 | 1067 | 35 | 1029 | 0 |
| community-mongodb-tla | 13 | 0 | 0 | 10 | 3 | 8 | 3 | 0 | 0 |
| community-paxos-simple | 2 | 0 | 0 | 1 | 1 | 2 | 1 | 0 | 0 |
| community-pragmatic-formal | 31 | 1 | 1 | 8 | 22 | 29 | 7 | 16 | 0 |
| community-radix-tree | 5 | 2 | 0 | 3 | 0 | 5 | 0 | 2 | 0 |
| community-raft-tlaplus | 9 | 0 | 0 | 0 | 9 | 9 | 8 | 1 | 0 |
| community-s3-wal-tlaplus | 15 | 0 | 0 | 7 | 8 | 15 | 8 | 0 | 0 |
| community-table-formats-tlaplus | 2 | 0 | 0 | 0 | 2 | 2 | 2 | 0 | 0 |
| community-tezedge | 19 | 0 | 0 | 12 | 7 | 18 | 2 | 5 | 0 |
| community-tidb-tlaplus | 24 | 12 | 0 | 6 | 6 | 24 | 2 | 16 | 0 |
| community-tlaplus-communitymodules | 4 | 1 | 0 | 2 | 1 | 3 | 2 | 0 | 0 |
| community-tlaplus-specs | 2 | 0 | 0 | 1 | 1 | 2 | 0 | 1 | 0 |
| community-tlx | 692 | 409 | 186 | 225 | 58 | 551 | 250 | 155 | 60 |
| community-vsr-tlaplus | 18 | 4 | 0 | 11 | 3 | 7 | 3 | 4 | 0 |
| everystate | 107 | 80 | 23 | 23 | 4 | 90 | 57 | 20 | 7 |
| tla-ts | 719 | 456 | 170 | 226 | 37 | 533 | 336 | 104 | 53 |
| tlaplus | 724 | 394 | 151 | 239 | 91 | 629 | 298 | 141 | 45 |
| tlaplus-examples | 242 | 81 | 20 | 68 | 93 | 240 | 98 | 75 | 1 |
| workspace-aetherdex | 23 | 15 | 12 | 0 | 8 | 23 | 16 | 7 | 0 |
| workspace-beam-clmm | 1 | 0 | 0 | 0 | 1 | 1 | 0 | 1 | 0 |
| workspace-goflux | 5 | 2 | 1 | 0 | 3 | 5 | 2 | 3 | 0 |
| workspace-meets-match | 1 | 1 | 0 | 0 | 0 | 1 | 1 | 0 | 0 |
| workspace-nexus-arc | 9 | 7 | 6 | 0 | 2 | 9 | 8 | 1 | 0 |
| workspace-open-polymarket | 5 | 5 | 2 | 0 | 0 | 5 | 5 | 0 | 0 |
| workspace-perpflip | 19 | 5 | 3 | 0 | 14 | 19 | 5 | 14 | 0 |
| workspace-prism-liquidity-agent | 166 | 116 | 90 | 8 | 42 | 158 | 109 | 49 | 0 |

## Failure groups (tla-blood errors, normalised)

| count | error | sources | minimal repro |
|---:|---|---|---|
| 157 | tuple index 1 out of bounds | community-fuzztla(148), community-tlx(7), everystate(1), tla-ts(1) | `corpus/community-fuzztla/regression-tests/TLC/tlc-010-repro/FuzzInput.tla` + `corpus/community-fuzztla/regression-tests/TLC/tlc-010-repro/FuzzInput.cfg` |
| 134 | unknown invariant 'NoDivergenceBetweenWriterAndMetaData' | community-tlx(71), tlaplus(21), tla-ts(12), tlaplus-examples(10), community-jolt-tla(8), community-s3-wal-tlaplus(3), community-tezedge(2), everystate(2), community-bookkeeper-tlaplus(1), community-ewd998(1), community-linux-formal(1), community-paxos-simple(1), community-pragmatic-formal(1) | `corpus/community-bookkeeper-tlaplus/BookKeeperProtocolWithLimbo.tla` + `corpus/community-bookkeeper-tlaplus/BookKeeperProtocolWithLimbo.cfg` |
| 76 | unknown identifier 'Monitors' | tlaplus(23), community-tlx(14), community-fuzztla(11), tla-ts(8), tlaplus-examples(7), everystate(4), community-s3-wal-tlaplus(2), community-tezedge(2), community-ceph-consensus(1), community-irontla(1), community-mongodb-tla(1), community-pragmatic-formal(1), community-tidb-tlaplus(1) | `corpus/community-ceph-consensus/apalache-version/ceph.tla` + `corpus/community-ceph-consensus/apalache-version/ceph.cfg` |
| 59 | evaluation recursion limit exceeded | tlaplus(21), tlaplus-examples(18), community-tlx(9), tla-ts(7), community-fuzztla(2), community-blockingqueue(1), community-tlaplus-specs(1) | `corpus/community-blockingqueue/BlockingQueuePoisonPill.tla` + `corpus/community-blockingqueue/BlockingQueuePoisonPill.cfg` |
| 53 | CASE has no matching arm | community-fuzztla(53) | `corpus/community-fuzztla/regression-tests/everystate/everystate-003-repro/AngleStutter.tla` + `corpus/community-fuzztla/regression-tests/everystate/everystate-003-repro/AngleStutter.cfg` |
| 51 | unknown operator 'CBORDeserialize' | tlaplus(17), community-tlx(11), tla-ts(7), community-fuzztla(6), tlaplus-examples(6), community-blockingqueue(2), community-irontla(2) | `corpus/community-blockingqueue/BlockingQueueJpfTrace.tla` + `corpus/community-blockingqueue/BlockingQueueJpfTrace.cfg` |
| 47 | CHOOSE found no satisfying value | community-fuzztla(39), community-tlx(4), tla-ts(2), tlaplus(2) | `corpus/community-fuzztla/regression-tests/TLC/tlc-001-repro2/LazyFunctionChoose.tla` + `corpus/community-fuzztla/regression-tests/TLC/tlc-001-repro2/LazyFunctionChoose.cfg` |
| 44 | division by zero | community-tlx(20), community-fuzztla(19), tla-ts(3), everystate(2) | `corpus/community-fuzztla/regression-tests/TLC/tlc-026-repro/InitReplay.tla` + `corpus/community-fuzztla/regression-tests/TLC/tlc-026-repro/InitReplay.cfg` |
| 36 | unknown operator 'Init' for Init | tla-ts(20), community-tlx(11), community-radix-tree(3), community-tezedge(1), tlaplus-examples(1) | `corpus/community-radix-tree/models/RadixDeletePrefix/MC.tla` + `corpus/community-radix-tree/models/RadixDeletePrefix/MC.cfg` |
| 33 | function application: key not in domain | community-fuzztla(25), community-tlx(3), tla-ts(3), tlaplus(2) | `corpus/community-fuzztla/regression-tests/TLC/tlc-001-repro/FilterDomainError.tla` + `corpus/community-fuzztla/regression-tests/TLC/tlc-001-repro/FilterDomainError.cfg` |
| 32 | primed variable 'x' is not bound | community-fuzztla(22), tlaplus(4), community-tlx(2), everystate(2), tla-ts(2) | `corpus/community-fuzztla/regression-tests/irontla/irontla-035-v11/InfiniteInit.tla` + `corpus/community-fuzztla/regression-tests/irontla/irontla-035-v11/InfiniteInit.cfg` |
| 27 | arithmetic requires integers | tlaplus(10), everystate(7), community-tlx(6), tla-ts(2), community-fuzztla(1), tlaplus-examples(1) | `corpus/community-fuzztla/regression-tests/manyan/manyan-034-v4/BoundSegv.tla` + `corpus/community-fuzztla/regression-tests/manyan/manyan-034-v4/BoundSegv.cfg` |
| 26 | Assertion failed | tlaplus(18), tla-ts(5), community-tlx(3) | `corpus/community-tlx/tests/specs/EK4.tla` + `corpus/community-tlx/tests/specs/EK4b.cfg` |
| 25 | Head of empty sequence | community-fuzztla(24), community-tlx(1) | `corpus/community-fuzztla/regression-tests/TLC/tlc-002-repro/FuzzInput.tla` + `corpus/community-fuzztla/regression-tests/TLC/tlc-002-repro/FuzzInput.cfg` |
| 24 | 'CC!CT_SI' takes 2 arguments, got 0 | tlaplus(7), community-tlx(5), community-mongodb-tla(3), everystate(3), tla-ts(3), community-tezedge(2), tlaplus-examples(1) | `corpus/community-mongodb-tla/MultiShardTxn/MCMultiShardTxn.tla` + `corpus/community-mongodb-tla/MultiShardTxn/MCMultiShardTxn.cfg` |
| 23 | parse error at line 7: unexpected token ',' at top level | tlaplus(10), tlaplus-examples(7), tla-ts(3), community-fuzztla(1), community-tlx(1), everystate(1) | `corpus/community-fuzztla/regression-tests/manyan/manyan-037-v3/FairnessSubscript.tla` + `corpus/community-fuzztla/regression-tests/manyan/manyan-037-v3/FairnessSubscript.cfg` |
| 18 | variable 'terminationDetected' is not assigned | tla-ts(5), tlaplus-examples(5), tlaplus(4), community-tlx(2), community-ewd998(1), community-tezedge(1) | `corpus/community-ewd998/MCEWD998.tla` + `corpus/community-ewd998/MCEWD998.cfg` |
| 17 | quantifier domain must be a set | community-fuzztla(7), tlaplus(6), tla-ts(3), community-tezedge(1) | `corpus/community-fuzztla/regression-tests/irontla/irontla-020-v7/SubsetBound.tla` + `corpus/community-fuzztla/regression-tests/irontla/irontla-020-v7/SubsetBound.cfg` |
| 16 | DOMAIN requires a function, record or sequence | community-fuzztla(11), tla-ts(2), tlaplus-examples(2), community-tlx(1) | `corpus/community-fuzztla/regression-tests/manyan/manyan-032-repro/VariantSegv.tla` + `corpus/community-fuzztla/regression-tests/manyan/manyan-032-repro/VariantSegv.cfg` |
| 15 | unknown CONSTRAINT operator 'StateConstraint' | tla-ts(11), community-pragmatic-formal(2), community-mongodb-tla(1), tlaplus(1) | `corpus/community-mongodb-tla/MultiShardTxn/MultiShardTxn.tla` + `corpus/community-mongodb-tla/MultiShardTxn/MultiShardTxn.cfg` |
| 15 | parse error at line 24: expected '==', found '=' | tlaplus(10), tlaplus-examples(3), tla-ts(2) | `corpus/tla-ts/packages/tla-ts/tests/fixtures/subexpressions/Subexpressions.tla` + `corpus/tla-ts/packages/tla-ts/tests/fixtures/subexpressions/Subexpressions.cfg` |
| 14 | @@ requires functions | community-tlx(11), community-tlaplus-communitymodules(1), everystate(1), tlaplus-examples(1) | `corpus/community-tlaplus-communitymodules/tests/GH037/ShiVizTests.tla` + `corpus/community-tlaplus-communitymodules/tests/GH037/ShiVizTests.cfg` |
| 14 | unknown property 'BoxTypeOK' | tlaplus(14) | `corpus/tlaplus/tlatools/org.lamport.tlatools/test-model/Github1394.tla` + `corpus/tlaplus/tlatools/org.lamport.tlatools/test-model/Github1394a.cfg` |
| 13 | SUBSET requires a set | community-tidb-tlaplus(5), community-bookkeeper-tlaplus(2), community-pragmatic-formal(2), tlaplus-examples(2), community-s3-wal-tlaplus(1), community-tezedge(1) | `corpus/community-bookkeeper-tlaplus/BookKeeperProtocol_v4_13.tla` + `corpus/community-bookkeeper-tlaplus/BookKeeperProtocol_v4_13.cfg` |
| 12 | operator 'INIT_PEERS' expects 1 arguments | tlaplus(7), tla-ts(3), community-tezedge(2) | `corpus/community-tezedge/shell/mempool/MC_liveness.tla` + `corpus/community-tezedge/shell/mempool/MC_liveness.cfg` |
| 11 | temporal operator [] cannot be evaluated | tlaplus(7), community-tlx(2), tla-ts(2) | `corpus/community-tlx/tests/specs/TSXPropParam.tla` + `corpus/community-tlx/tests/specs/TSXPropParam.cfg` |
| 10 | function set has more than 1000000 elements; only membership can be evaluated | tlaplus-examples(3), community-jolt-tla(2), community-tlx(2), community-fuzztla(1), tla-ts(1), tlaplus(1) | `corpus/community-fuzztla/regression-tests/manyan/manyan-029-v8/SubsetBound.tla` + `corpus/community-fuzztla/regression-tests/manyan/manyan-029-v8/SubsetBound.cfg` |
| 10 | cannot apply a non-function | tlaplus(6), tla-ts(2), community-fuzztla(1), community-irontla(1) | `corpus/community-fuzztla/regression-tests/manyan/manyan-032-v8/VariantSegv.tla` + `corpus/community-fuzztla/regression-tests/manyan/manyan-032-v8/VariantSegv.cfg` |
| 10 | bag operation requires a bag | tlaplus(10) | `corpus/tlaplus/general/tests/test49.tla` + `corpus/tlaplus/general/tests/test49.cfg` |
| 9 | temporal formula nesting is too deep | tlaplus(7), community-tlx(2) | `corpus/community-tlx/tests/specs/LzRecTemporal.tla` + `corpus/community-tlx/tests/specs/LzRecTemporal.cfg` |
| 8 | field access requires a record | community-tlx(6), community-linux-formal(1), tla-ts(1) | `corpus/community-linux-formal/kernel/coredump/rendezvous/tla/CorePattern.tla` + `corpus/community-linux-formal/kernel/coredump/rendezvous/tla/CorePattern_fixed.cfg` |
| 8 | parse error at line 6: expected an identifier, found '5' | tlaplus(6), community-tlx(1), tlaplus-examples(1) | `corpus/community-tlx/tests/specs/RL2.tla` + `corpus/community-tlx/tests/specs/RL2.cfg` |
| 6 | record has no field 'c' | community-tlx(3), community-fuzztla(1), tla-ts(1), tlaplus(1) | `corpus/community-fuzztla/regression-tests/manyan/manyan-005-v6/NextDomain.tla` + `corpus/community-fuzztla/regression-tests/manyan/manyan-005-v6/NextDomain.cfg` |
| 6 | blood trap: arena_out_of_memory in tla-blood:tla_blood.eval_arith_cmp at src/eval.blood:4925 | tla-ts(5), community-tlx(1) | `corpus/community-tlx/tests/specs/UnionTailComparison.tla` + `corpus/community-tlx/tests/specs/UnionTailComparison.cfg` |
| 5 | negative exponent is not an integer | community-fuzztla(5) | `corpus/community-fuzztla/regression-tests/irontla/irontla-007-v2/ZeroPower.tla` + `corpus/community-fuzztla/regression-tests/irontla/irontla-007-v2/ZeroPower.cfg` |
| 3 | unknown VIEW operator 'View' | tla-ts(2), community-blockingqueue(1) | `corpus/community-blockingqueue/SimBlockingQueue.tla` + `corpus/community-blockingqueue/SimBlockingQueue.cfg` |
| 3 | blood trap: integer_overflow in tla-blood:tla_blood.eval_op_call at src/eval.blood:2557 | community-fuzztla(2), tla-ts(1) | `corpus/community-fuzztla/regression-tests/manyan/manyan-019-v4/NextLazy.tla` + `corpus/community-fuzztla/regression-tests/manyan/manyan-019-v4/NextLazy.cfg` |
| 3 | /\ requires booleans | community-fuzztla(1), community-tlaplus-communitymodules(1), tla-ts(1) | `corpus/community-fuzztla/regression-tests/tlx/tlx-003-repro/FoldGuard.tla` + `corpus/community-fuzztla/regression-tests/tlx/tlx-003-repro/FoldGuard.cfg` |
| 2 | EXCEPT field update requires a record | community-linux-formal(1), community-tlx(1) | `corpus/community-linux-formal/kernel/coredump/rendezvous/tla/CorePattern.tla` + `corpus/community-linux-formal/kernel/coredump/rendezvous/tla/CorePattern_torn.cfg` |
| 2 | Max requires integers | community-tlx(2) | `corpus/community-tlx/tests/fuzz/specs/FzTlcActionTraceShort.tla` + `corpus/community-tlx/tests/fuzz/specs/FzTlcActionTraceShort.cfg` |
| 2 | IsInjective requires a function | community-tlx(2) | `corpus/community-tlx/tests/specs/ErrNatives.tla` + `corpus/community-tlx/tests/specs/ErrNatives.cfg` |
| 2 | 'Bad' must be a boolean | community-tlx(1), tlaplus(1) | `corpus/community-tlx/tests/specs/StartupConstraintTypeError.tla` + `corpus/community-tlx/tests/specs/StartupConstraintTypeError.cfg` |
| 2 | unknown operator 'Next' for Next | tla-ts(1), tlaplus(1) | `corpus/tla-ts/packages/tla-ts/tests/fixtures/cli-output/NoNext.tla` + `corpus/tla-ts/packages/tla-ts/tests/fixtures/cli-output/NoNext.cfg` |
| 2 | parse error at line 68: unexpected symbol ':' | tlaplus(2) | `corpus/tlaplus/general/tests/test205.tla` + `corpus/tlaplus/general/tests/test205.cfg` |
| 2 | SelectSeq requires a sequence | tlaplus(2) | `corpus/tlaplus/tlatools/org.lamport.tlatools/test-model/EWD840/MC02.tla` + `corpus/tlaplus/tlatools/org.lamport.tlatools/test-model/EWD840/MC02.cfg` |
| 1 | temporal operator <> cannot be evaluated | community-fuzztla(1) | `corpus/community-fuzztla/regression-tests/SANY/sany-001-repro/FuzzInput.tla` + `corpus/community-fuzztla/regression-tests/SANY/sany-001-repro/FuzzInput.cfg` |
| 1 | UNION requires a set of sets | community-fuzztla(1) | `corpus/community-fuzztla/regression-tests/TLC/tlc-003-repro/UnionString.tla` + `corpus/community-fuzztla/regression-tests/TLC/tlc-003-repro/UnionString.cfg` |
| 1 | \o requires sequences | community-fuzztla(1) | `corpus/community-fuzztla/regression-tests/TLC/tlc-011-repro/FuzzInput.tla` + `corpus/community-fuzztla/regression-tests/TLC/tlc-011-repro/FuzzInput.cfg` |
| 1 | EXCEPT requires a function, record, or sequence | community-irontla(1) | `corpus/community-irontla/tests/fixtures/ExceptType.tla` + `corpus/community-irontla/tests/fixtures/ExceptType.cfg` |
| 1 | Last requires a sequence | community-s3-wal-tlaplus(1) | `corpus/community-s3-wal-tlaplus/s2c/S2CFencing.tla` + `corpus/community-s3-wal-tlaplus/s2c/S2CFencing.cfg` |
| 1 | Restrict requires a function | community-tlx(1) | `corpus/community-tlx/tests/specs/SM2.tla` + `corpus/community-tlx/tests/specs/SM2.cfg` |
| 1 | operator '>' is not supported as an operator argument | community-tlx(1) | `corpus/community-tlx/tests/specs/ST1.tla` + `corpus/community-tlx/tests/specs/ST1.cfg` |
| 1 | backslash-o requires sequences | community-tlx(1) | `corpus/community-tlx/tests/specs/TSFCfgOps.tla` + `corpus/community-tlx/tests/specs/TSFCfgOps.cfg` |
| 1 | Permutations requires a set | tla-ts(1) | `corpus/tla-ts/packages/tla-ts/tests/fixtures/typed-tier/DomainFunctions.tla` + `corpus/tla-ts/packages/tla-ts/tests/fixtures/typed-tier/DomainFunctions.cfg` |
| 1 | Last of empty sequence | tla-ts(1) | `corpus/tla-ts/packages/tla-ts/tests/fixtures/typed-tier/FlattenChunks.tla` + `corpus/tla-ts/packages/tla-ts/tests/fixtures/typed-tier/FlattenChunks.cfg` |
| 1 | Len requires a sequence | tla-ts(1) | `corpus/tla-ts/packages/tla-ts/tests/fixtures/typed-tier/SparseSuffix.tla` + `corpus/tla-ts/packages/tla-ts/tests/fixtures/typed-tier/SparseSuffix.cfg` |
| 1 | config error: invalid value for constant 'Humans': expected '}', found '1' | tlaplus(1) | `corpus/tlaplus/tlatools/org.lamport.tlatools/test-model/Github432.tla` + `corpus/tlaplus/tlatools/org.lamport.tlatools/test-model/Github432.cfg` |
| 1 | ~ requires a boolean | tlaplus(1) | `corpus/tlaplus/tlatools/org.lamport.tlatools/test-model/pcal/FastMutex3.tla` + `corpus/tlaplus/tlatools/org.lamport.tlatools/test-model/pcal/FastMutex3.cfg` |
| 1 | pluscal error: unexpected end of pluscal | tlaplus(1) | `corpus/tlaplus/tlatools/org.lamport.tlatools/test-model/pcal/MergeSort.tla` + `corpus/tlaplus/tlatools/org.lamport.tlatools/test-model/pcal/MergeSort.cfg` |

## Differentials vs everystate

| cmp | source | spec | cfg | tb | es |
|---|---|---|---|---|---|
| verdict-mismatch | community-blockingqueue | BlockingQueueFair.tla | BlockingQueueFair.cfg | timeout   | ok  5264 |
| verdict-mismatch | community-blockingqueue | BlockingQueueSplit.tla | BlockingQueueSplit.cfg | timeout   | ok  1600 |
| verdict-mismatch | community-bookkeeper-tlaplus | BookKeeperProtocol.tla | BookKeeperProtocol.cfg | timeout   | violated  42 |
| verdict-mismatch | community-ceph-consensus | ceph.tla | tlc.cfg | timeout   | setup-error  None |
| verdict-mismatch | community-ceph-consensus | MC.tla | MC.cfg | timeout   | violated  1726 |
| verdict-mismatch | community-ewd998 | MCAsyncTerminationDetection.tla | MCAsyncTerminationDetection.cfg | timeout   | ok  513 |
| verdict-mismatch | community-ewd998 | SmokeEWD998.tla | SmokeEWD998.cfg | ok  0 | timeout   |
| verdict-mismatch | community-fuzztla | Repro.tla | Repro.cfg | ok  0 | timeout   |
| verdict-mismatch | community-fuzztla | ReproVariant.tla | ReproVariant.cfg | ok  0 | setup-error  None |
| verdict-mismatch | community-fuzztla | SharedSet.tla | SharedSet.cfg | timeout   | violated  4000 |
| verdict-mismatch | community-fuzztla | NameClash.tla | NameClash.cfg | violated Inv 1 | setup-error  None |
| verdict-mismatch | community-fuzztla | NameClash.tla | NameClash.cfg | violated Inv 1 | invariant-init Inv 1 |
| verdict-mismatch | community-fuzztla | LabelledFalse.tla | LabelledFalse.cfg | violated  3 | implied-init line 7, col 30 to line 7, col 34 of module LabelledFalse 1 |
| name-mismatch | community-fuzztla | LabelledFalse.tla | LabelledFalse.cfg | violated  3 | violated Prop 2 |
| verdict-mismatch | community-fuzztla | LabelledFalse.tla | LabelledFalse.cfg | violated  3 | implied-init Prop 1 |
| verdict-mismatch | community-fuzztla | LabelledFalse.tla | LabelledFalse.cfg | violated  3 | setup-error  None |
| verdict-mismatch | community-fuzztla | LabelledFalse.tla | LabelledFalse.cfg | violated  3 | setup-error  None |
| verdict-mismatch | community-fuzztla | LabelledFalse.tla | LabelledFalse.cfg | violated  3 | implied-init Prop 1 |
| verdict-mismatch | community-fuzztla | QuantifierDomain.tla | QuantifierDomain.cfg | violated Inv 1 | invariant-init Inv 1 |
| verdict-mismatch | community-fuzztla | SetCollision.tla | SetCollision.cfg | violated Inv 2 | invariant-init Inv 2 |
| name-mismatch | community-fuzztla | LabeledBox.tla | LabeledBox.cfg | violated  4 | violated Prop 3 |
| verdict-mismatch | community-fuzztla | LabelledFalse.tla | LabelledFalse.cfg | violated  3 | implied-init line 9, col 30 to line 9, col 34 of module LabelledFalse 1 |
| name-mismatch | community-fuzztla | LabelledFalse.tla | LabelledFalse.cfg | violated  3 | violated Prop 2 |
| verdict-mismatch | community-fuzztla | LabelledFalse.tla | LabelledFalse.cfg | violated  3 | implied-init Prop 1 |
| verdict-mismatch | community-fuzztla | LabelledFalse.tla | LabelledFalse.cfg | violated  3 | implied-init Prop 1 |
| verdict-mismatch | community-fuzztla | LabelledFalse.tla | LabelledFalse.cfg | violated  3 | setup-error  None |
| verdict-mismatch | community-fuzztla | LabelledFalse.tla | LabelledFalse.cfg | violated  3 | setup-error  None |
| verdict-mismatch | community-fuzztla | LabelledFalse.tla | LabelledFalse.cfg | violated  3 | setup-error  None |
| name-mismatch | community-fuzztla | ConstantFalseTableau.tla | ConstantFalseTableau.cfg | violated  3 | violated Prop 2 |
| name-mismatch | community-fuzztla | ConstantFalseTableau.tla | ConstantFalseTableau.cfg | violated  3 | violated Prop 2 |
| name-mismatch | community-fuzztla | ConstantFalseTableau.tla | ConstantFalseTableau.cfg | violated  3 | violated Prop 2 |
| name-mismatch | community-fuzztla | ConstantFalseTableau.tla | ConstantFalseTableau.cfg | violated  3 | violated Prop 2 |
| name-mismatch | community-fuzztla | ConstantFalseTableau.tla | ConstantFalseTableau.cfg | violated  3 | violated Prop 2 |
| name-mismatch | community-fuzztla | ConstantFalseTableau.tla | ConstantFalseTableau.cfg | violated  3 | violated Prop 2 |
| verdict-mismatch | community-fuzztla | NonconstantAssume.tla | NonconstantAssume.cfg | violated  3 | setup-error  None |
| verdict-mismatch | community-fuzztla | StatePredProp.tla | StatePredProp.cfg | violated  3 | implied-init Prop 1 |
| name-mismatch | community-fuzztla | StatePredProp.tla | StatePredProp.cfg | violated  3 | violated Prop 2 |
| verdict-mismatch | community-fuzztla | Remaining.tla | Remaining.cfg | violated  3 | implied-init line 7, col 24 to line 7, col 28 of module Remaining 1 |
| verdict-mismatch | community-fuzztla | Remaining.tla | Remaining.cfg | violated  3 | implied-init Prop 1 |
| verdict-mismatch | community-fuzztla | Remaining.tla | Remaining.cfg | violated  3 | implied-init line 7, col 34 to line 7, col 38 of module Remaining 1 |
| verdict-mismatch | community-fuzztla | StatePredProp.tla | StatePredProp.cfg | violated  3 | implied-init line 7, col 9 to line 7, col 13 of module StatePredProp 1 |
| verdict-mismatch | community-fuzztla | StatePredProp.tla | StatePredProp.cfg | violated  3 | implied-init line 7, col 24 to line 7, col 28 of module StatePredProp 1 |
| verdict-mismatch | community-fuzztla | EnabledUnassigned.tla | EnabledUnassigned.cfg | violated Inv 1 | invariant-init Inv 1 |
| verdict-mismatch | community-fuzztla | ConstFalseInv.tla | ConstFalseInv.cfg | violated Inv 1 | setup-error  None |
| verdict-mismatch | community-fuzztla | ConstFalseInv.tla | ConstFalseInv.cfg | violated Inv 1 | setup-error  None |
| verdict-mismatch | community-fuzztla | ConstFalseInv.tla | ConstFalseInv.cfg | ok  0 | setup-error  None |
| verdict-mismatch | community-fuzztla | ConstFalseInv.tla | ConstFalseInv.cfg | violated Inv 1 | setup-error  None |
| verdict-mismatch | community-fuzztla | ConstFalseInv.tla | ConstFalseInv.cfg | violated Inv 1 | setup-error  None |
| verdict-mismatch | community-fuzztla | Remaining.tla | Remaining.cfg | violated  3 | setup-error  None |
| verdict-mismatch | community-fuzztla | ZeroPower.tla | ZeroPower.cfg | violated  3 | setup-error  None |
| verdict-mismatch | community-fuzztla | ZeroPower.tla | ZeroPower.cfg | violated  3 | setup-error  None |
| verdict-mismatch | community-fuzztla | SubsetBound.tla | SubsetBound.cfg | ok  1 | violated Inv 2 |
| verdict-mismatch | community-fuzztla | SubsetBound.tla | SubsetBound.cfg | ok  1 | violated Inv 2 |
| verdict-mismatch | community-fuzztla | ImplicitStuttering.tla | ImplicitStuttering.cfg | ok  2 | violated Prop 2 |
| verdict-mismatch | community-fuzztla | ImplicitStuttering.tla | ImplicitStuttering.cfg | ok  2 | violated Prop 2 |
| name-mismatch | community-fuzztla | SafetyConjunct.tla | SafetyConjunct.cfg | violated  3 | violated line 7, col 18 to line 7, col 26 of module SafetyConjunct 2 |
| name-mismatch | community-fuzztla | SafetyConjunct.tla | SafetyConjunct.cfg | violated  3 | violated Prop 3 |
| name-mismatch | community-fuzztla | SafetyConjunct.tla | SafetyConjunct.cfg | violated  3 | violated line 7, col 22 to line 7, col 37 of module SafetyConjunct 2 |
| name-mismatch | community-fuzztla | SafetyConjunct.tla | SafetyConjunct.cfg | violated  3 | violated Prop 3 |
| name-mismatch | community-fuzztla | SafetyConjunct.tla | SafetyConjunct.cfg | violated  3 | violated Prop 3 |
| name-mismatch | community-fuzztla | SafetyConjunct.tla | SafetyConjunct.cfg | violated  3 | violated Prop 2 |
| name-mismatch | community-fuzztla | SafetyConjunct.tla | SafetyConjunct.cfg | violated  3 | violated Prop 2 |
| name-mismatch | community-fuzztla | SafetyConjunct.tla | SafetyConjunct.cfg | violated  3 | violated line 7, col 18 to line 7, col 33 of module SafetyConjunct 2 |
| name-mismatch | community-fuzztla | SafetyConjunct.tla | SafetyConjunct.cfg | violated  3 | violated line 7, col 9 to line 7, col 17 of module SafetyConjunct 2 |
| name-mismatch | community-fuzztla | SafetyConjunct.tla | SafetyConjunct.cfg | violated  3 | violated line 7, col 9 to line 7, col 17 of module SafetyConjunct 2 |
| name-mismatch | community-fuzztla | Remaining.tla | Remaining.cfg | violated  3 | violated line 7, col 31 to line 7, col 31 of module Remaining 3 |
| name-mismatch | community-fuzztla | SafetyConjunct.tla | SafetyConjunct.cfg | violated  3 | violated line 7, col 22 to line 7, col 30 of module SafetyConjunct 2 |
| name-mismatch | community-fuzztla | SafetyConjunct.tla | SafetyConjunct.cfg | violated  3 | violated line 7, col 9 to line 7, col 17 of module SafetyConjunct 2 |
| name-mismatch | community-fuzztla | SafetyConjunct.tla | SafetyConjunct.cfg | violated  3 | violated Q 2 |
| name-mismatch | community-fuzztla | SafetyConjunct.tla | SafetyConjunct.cfg | violated  3 | violated Q 2 |
| name-mismatch | community-fuzztla | SafetyConjunct.tla | SafetyConjunct.cfg | violated  3 | violated line 7, col 24 to line 7, col 32 of module SafetyConjunct 2 |
| verdict-mismatch | community-fuzztla | SafetyConjunct.tla | SafetyConjunct.cfg | violated  3 | invariant-init FALSE 1 |
| name-mismatch | community-fuzztla | SafetyConjunct.tla | SafetyConjunct.cfg | violated  3 | violated Prop 2 |
| verdict-mismatch | community-fuzztla | Remaining.tla | Remaining.cfg | violated  3 | setup-error  None |
| verdict-mismatch | community-fuzztla | Remaining.tla | Remaining.cfg | violated  3 | implied-init line 7, col 27 to line 7, col 31 of module Remaining 1 |
| verdict-mismatch | community-fuzztla | Remaining.tla | Remaining.cfg | violated  3 | implied-init Prop 1 |
| verdict-mismatch | community-fuzztla | ConstantFalseProperty.tla | ConstantFalseProperty.cfg | violated  3 | setup-error  None |
| verdict-mismatch | community-fuzztla | ConstantFalseProperty.tla | ConstantFalseProperty.cfg | violated  3 | setup-error  None |
| verdict-mismatch | community-fuzztla | ConstantFalseProperty.tla | ConstantFalseProperty.cfg | violated  3 | setup-error  None |
| name-mismatch | community-fuzztla | ConstantFalseProperty.tla | ConstantFalseProperty.cfg | violated  3 | violated Prop 2 |
| verdict-mismatch | community-fuzztla | ConstantFalseProperty.tla | ConstantFalseProperty.cfg | violated  3 | implied-init line 7, col 10 to line 7, col 23 of module ConstantFalseProperty 1 |
| verdict-mismatch | community-fuzztla | ConstantFalseProperty.tla | ConstantFalseProperty.cfg | violated  3 | setup-error  None |
| verdict-mismatch | community-fuzztla | Remaining.tla | Remaining.cfg | violated  3 | implied-init Prop 1 |
| verdict-mismatch | community-fuzztla | ConstantBeforeSearch.tla | ConstantBeforeSearch.cfg | violated Inv 1 | invariant-init Inv 1 |
| verdict-mismatch | community-fuzztla | ConstantBeforeSearch.tla | ConstantBeforeSearch.cfg | violated Inv 1 | invariant-init Inv 1 |
| verdict-mismatch | community-fuzztla | ActionPropertyFirst.tla | ActionPropertyFirst.cfg | violated Inv 1 | invariant-init Inv 1 |
| name-mismatch | community-fuzztla | ActionPropertyFirst.tla | ActionPropertyFirst.cfg | violated Inv 3 | violated Prop 2 |
| name-mismatch | community-fuzztla | InfiniteProduct.tla | InfiniteProduct.cfg | violated Inv 1 | violated  3 |
| verdict-mismatch | community-fuzztla | InfiniteProduct.tla | InfiniteProduct.cfg | violated  3 | setup-error  None |
| name-mismatch | community-fuzztla | InfiniteProduct.tla | InfiniteProduct.cfg | violated Inv 1 | violated  3 |
| name-mismatch | community-fuzztla | InfiniteProduct.tla | InfiniteProduct.cfg | violated Inv 1 | violated  3 |
| name-mismatch | community-fuzztla | InfiniteProduct.tla | InfiniteProduct.cfg | violated Inv 1 | violated  3 |
| verdict-mismatch | community-fuzztla | LabelledLetOperator.tla | LabelledLetOperator.cfg | ok  0 | violated  3 |
| name-mismatch | community-fuzztla | Mult.tla | Mult.cfg | violated  3 | violated P 2 |
| verdict-mismatch | community-fuzztla | OpArgPrime.tla | OpArgPrime.cfg | violated P 1 | setup-error  None |
| verdict-mismatch | community-fuzztla | OpArgPrime.tla | OpArgPrime.cfg | ok  2 | setup-error  None |
| verdict-mismatch | community-fuzztla | OpArgPrime.tla | OpArgPrime.cfg | ok  2 | setup-error  None |
| verdict-mismatch | community-fuzztla | NestedLeadsTo.tla | NestedLeadsTo.cfg | violated  4 | timeout   |
| verdict-mismatch | community-fuzztla | LetFunDomain.tla | LetFunDomain.cfg | ok  1 | setup-error  None |
| verdict-mismatch | community-fuzztla | LetFunDomain.tla | LetFunDomain.cfg | ok  1 | setup-error  None |
| verdict-mismatch | community-fuzztla | LetFunDomain.tla | LetFunDomain.cfg | ok  1 | setup-error  None |
| verdict-mismatch | community-fuzztla | LetFunDomain.tla | LetFunDomain.cfg | ok  1 | setup-error  None |
| verdict-mismatch | community-fuzztla | GuardDisjunct.tla | GuardDisjunct.cfg | violated  1 | setup-error  None |
| verdict-mismatch | community-fuzztla | ConstProduct.tla | ConstProduct.cfg | violated Inv 1 | invariant-init Inv 1 |
| verdict-mismatch | community-fuzztla | ConstProduct.tla | ConstProduct.cfg | violated Inv 1 | invariant-init Inv 1 |
| verdict-mismatch | community-fuzztla | ConstProduct.tla | ConstProduct.cfg | violated Inv 1 | invariant-init Inv 1 |
| verdict-mismatch | community-fuzztla | ConstProduct.tla | ConstProduct.cfg | violated Inv 1 | invariant-init Inv 1 |
| verdict-mismatch | community-fuzztla | ConstProduct.tla | ConstProduct.cfg | violated Inv 1 | invariant-init Inv 1 |
| verdict-mismatch | community-fuzztla | ConstProduct.tla | ConstProduct.cfg | violated Inv 1 | invariant-init Inv 1 |
| verdict-mismatch | community-fuzztla | SubsetBound.tla | SubsetBound.cfg | ok  1 | timeout   |
| verdict-mismatch | community-fuzztla | SubsetBound.tla | SubsetBound.cfg | ok  1 | timeout   |
| verdict-mismatch | community-fuzztla | SubsetBound.tla | SubsetBound.cfg | ok  1 | timeout   |
| name-mismatch | community-fuzztla | IfProp.tla | IfProp.cfg | violated  4 | violated Prop 2 |
| name-mismatch | community-fuzztla | IfProp.tla | IfProp.cfg | violated  4 | violated Prop 2 |
| name-mismatch | community-fuzztla | IfProp.tla | IfProp.cfg | violated  4 | violated Prop 2 |
| name-mismatch | community-fuzztla | IfProp.tla | IfProp.cfg | violated  4 | violated Prop 2 |
| name-mismatch | community-fuzztla | IfProp.tla | IfProp.cfg | violated  4 | violated Prop 2 |
| name-mismatch | community-fuzztla | IfProp.tla | IfProp.cfg | violated  4 | violated Prop 2 |
| verdict-mismatch | community-fuzztla | IfProp.tla | IfProp.cfg | violated  4 | implied-init line 7, col 9 to line 7, col 13 of module IfProp 1 |
| verdict-mismatch | community-fuzztla | VariantSegv.tla | VariantSegv.cfg | ok  1 | setup-error  None |
| verdict-mismatch | community-fuzztla | ForallThenError.tla | ForallThenError.cfg | timeout   | ok  2 |
| verdict-mismatch | community-fuzztla | ConstantConjunct.tla | ConstantConjunct.cfg | violated  3 | setup-error  None |
| verdict-mismatch | community-fuzztla | ConstantConjunct.tla | ConstantConjunct.cfg | violated  3 | setup-error  None |
| verdict-mismatch | community-fuzztla | ConstantConjunct.tla | ConstantConjunct.cfg | violated  3 | setup-error  None |
| verdict-mismatch | community-fuzztla | ConstantConjunct.tla | ConstantConjunct.cfg | violated  3 | setup-error  None |
| verdict-mismatch | community-fuzztla | ConstantConjunct.tla | ConstantConjunct.cfg | violated  3 | implied-init line 8, col 9 to line 8, col 13 of module ConstantConjunct 1 |
| verdict-mismatch | community-fuzztla | ConstantConjunct.tla | ConstantConjunct.cfg | violated  3 | setup-error  None |
| verdict-mismatch | community-fuzztla | ConstantConjunct.tla | ConstantConjunct.cfg | violated  3 | setup-error  None |
| verdict-mismatch | community-fuzztla | ConstantConjunct.tla | ConstantConjunct.cfg | violated Inv 2 | setup-error  None |
| verdict-mismatch | community-fuzztla | Remaining.tla | Remaining.cfg | violated  3 | setup-error  None |
| verdict-mismatch | community-fuzztla | EnabledInit.tla | EnabledInit.cfg | violated Inv 1 | invariant-init Inv 1 |
| name-mismatch | community-fuzztla | StepProperty.tla | StepProperty.cfg | violated  3 | violated Prop 2 |
| verdict-mismatch | community-fuzztla | EnabledConst.tla | EnabledConst.cfg | violated Inv 1 | invariant-init Inv 1 |
| name-mismatch | community-fuzztla | EnabledPrime.tla | EnabledPrime.cfg | violated  2 | violated Inv 2 |
| verdict-mismatch | community-fuzztla | SubsetBound.tla | SubsetBound.cfg | ok  1 | violated Inv 2 |
| verdict-mismatch | community-fuzztla | FalseConjunct.tla | FalseConjunct.cfg | violated  3 | setup-error  None |
| verdict-mismatch | community-fuzztla | FalseConjunct.tla | FalseConjunct.cfg | violated  3 | setup-error  None |
| verdict-mismatch | community-fuzztla | FalseConjunct.tla | FalseConjunct.cfg | violated  3 | setup-error  None |
| name-mismatch | community-fuzztla | SafetyTableau.tla | SafetyTableau.cfg | violated  3 | violated Prop 3 |
| name-mismatch | community-fuzztla | SafetyTableau.tla | SafetyTableau.cfg | violated  3 | violated Prop 2 |
| verdict-mismatch | community-fuzztla | M.tla | M.cfg | timeout   | ok  6 |
| verdict-mismatch | community-fuzztla | FalseConjunct.tla | FalseConjunct.cfg | violated  3 | setup-error  None |
| verdict-mismatch | community-fuzztla | FalseConjunct.tla | FalseConjunct.cfg | violated  3 | setup-error  None |
| verdict-mismatch | community-fuzztla | FalseConjunct.tla | FalseConjunct.cfg | violated  3 | setup-error  None |
| verdict-mismatch | community-fuzztla | FalseConjunct.tla | FalseConjunct.cfg | violated  3 | setup-error  None |
| verdict-mismatch | community-fuzztla | FalseConjunct.tla | FalseConjunct.cfg | violated  3 | setup-error  None |
| name-mismatch | community-fuzztla | EnabledPrime.tla | EnabledPrime.cfg | violated  2 | violated Inv 2 |
| verdict-mismatch | community-fuzztla | FalseOperator.tla | FalseOperator.cfg | violated  3 | setup-error  None |
| verdict-mismatch | community-fuzztla | FalseOperator.tla | FalseOperator.cfg | violated  3 | setup-error  None |
| verdict-mismatch | community-fuzztla | FalseOperator.tla | FalseOperator.cfg | violated  3 | setup-error  None |
| verdict-mismatch | community-fuzztla | FalseOperator.tla | FalseOperator.cfg | violated  3 | setup-error  None |
| verdict-mismatch | community-fuzztla | FalseOperator.tla | FalseOperator.cfg | violated  3 | setup-error  None |
| verdict-mismatch | community-fuzztla | FalseOperator.tla | FalseOperator.cfg | violated  3 | setup-error  None |
| verdict-mismatch | community-fuzztla | FalseOperator.tla | FalseOperator.cfg | violated  3 | setup-error  None |
| verdict-mismatch | community-fuzztla | FalseOperator.tla | FalseOperator.cfg | violated  3 | setup-error  None |
| verdict-mismatch | community-fuzztla | FalseOperator.tla | FalseOperator.cfg | violated  3 | implied-init Prop 1 |
| verdict-mismatch | community-fuzztla | FoldLower.tla | FoldLower.cfg | violated Inv 1 | setup-error  None |
| verdict-mismatch | community-fuzztla | SplitBound.tla | SplitBound.cfg | ok  0 | timeout   |
| verdict-mismatch | community-fuzztla | FairnessFirst.tla | FairnessFirst.cfg | violated Inv 1 | invariant-init Inv 1 |
| verdict-mismatch | community-fuzztla | FairnessFirst.tla | FairnessFirst.cfg | violated Inv 1 | invariant-init Inv 1 |
| verdict-mismatch | community-fuzztla | FairnessFirst.tla | FairnessFirst.cfg | violated Inv 1 | invariant-init Inv 1 |
| verdict-mismatch | community-fuzztla | LabelledFalse.tla | LabelledFalse.cfg | violated  3 | implied-init line 8, col 30 to line 8, col 34 of module LabelledFalse 1 |
| name-mismatch | community-fuzztla | LabelledFalse.tla | LabelledFalse.cfg | violated  3 | violated Prop 2 |
| verdict-mismatch | community-fuzztla | LabelledFalse.tla | LabelledFalse.cfg | violated  3 | implied-init Prop 1 |
| verdict-mismatch | community-fuzztla | LabelledFalse.tla | LabelledFalse.cfg | violated  3 | setup-error  None |
| verdict-mismatch | community-fuzztla | LabelledFalse.tla | LabelledFalse.cfg | violated  3 | setup-error  None |
| verdict-mismatch | community-fuzztla | LiteralOrder.tla | LiteralOrder.cfg | violated Inv 1 | setup-error  None |
| verdict-mismatch | community-fuzztla | LiteralOrder.tla | LiteralOrder.cfg | violated  3 | setup-error  None |
| verdict-mismatch | community-fuzztla | LiteralOrder.tla | LiteralOrder.cfg | violated  3 | setup-error  None |
| verdict-mismatch | community-fuzztla | LiteralOrder.tla | LiteralOrder.cfg | violated  3 | setup-error  None |
| verdict-mismatch | community-fuzztla | LiteralOrder.tla | LiteralOrder.cfg | violated  3 | setup-error  None |
| verdict-mismatch | community-fuzztla | LiteralOrder.tla | LiteralOrder.cfg | violated  3 | setup-error  None |
| verdict-mismatch | community-fuzztla | LiteralOrder.tla | LiteralOrder.cfg | violated  3 | setup-error  None |
| verdict-mismatch | community-fuzztla | ConstantBound.tla | ConstantBound.cfg | timeout   | violated Inv 2 |
| verdict-mismatch | community-fuzztla | ConstantBound.tla | ConstantBound.cfg | timeout   | violated Inv 2 |
| verdict-mismatch | community-fuzztla | ConstantBound.tla | ConstantBound.cfg | timeout   | violated Inv 2 |
| verdict-mismatch | community-fuzztla | FoldedProperty.tla | FoldedProperty.cfg | violated Prop 2 | implied-init Prop 1 |
| verdict-mismatch | community-fuzztla | FoldedProperty.tla | FoldedProperty.cfg | violated Prop 2 | setup-error  None |
| verdict-mismatch | community-fuzztla | FoldedProperty.tla | FoldedProperty.cfg | violated Prop 2 | setup-error  None |
| verdict-mismatch | community-fuzztla | FoldedProperty.tla | FoldedProperty.cfg | violated Inv 1 | invariant-init Inv 1 |
| verdict-mismatch | community-fuzztla | FoldFilter.tla | FoldFilter.cfg | ok  1 | setup-error  None |
| verdict-mismatch | community-fuzztla | FoldFilter.tla | FoldFilter.cfg | violated Inv 1 | setup-error  None |
| verdict-mismatch | community-fuzztla | FoldFilter.tla | FoldFilter.cfg | ok  1 | setup-error  None |
| verdict-mismatch | community-fuzztla | FoldFilter.tla | FoldFilter.cfg | ok  1 | setup-error  None |
| verdict-mismatch | community-fuzztla | FoldFilter.tla | FoldFilter.cfg | ok  1 | setup-error  None |
| verdict-mismatch | community-fuzztla | InfiniteFinite.tla | InfiniteFinite.cfg | violated Inv 1 | ok  1 |
| verdict-mismatch | community-fuzztla | InfiniteFinite.tla | InfiniteFinite.cfg | violated Inv 1 | ok  1 |
| verdict-mismatch | community-fuzztla | InfiniteFinite.tla | InfiniteFinite.cfg | violated Inv 1 | ok  1 |
| verdict-mismatch | community-fuzztla | InfiniteFinite.tla | InfiniteFinite.cfg | violated Inv 1 | ok  1 |
| verdict-mismatch | community-fuzztla | InfiniteFinite.tla | InfiniteFinite.cfg | violated Inv 1 | ok  1 |
| verdict-mismatch | community-fuzztla | InfiniteFinite.tla | InfiniteFinite.cfg | violated Inv 1 | ok  1 |
| verdict-mismatch | community-fuzztla | EmptyForall.tla | EmptyForall.cfg | violated  3 | setup-error  None |
| verdict-mismatch | community-fuzztla | EmptyForall.tla | EmptyForall.cfg | violated  3 | setup-error  None |
| verdict-mismatch | community-fuzztla | EmptyForall.tla | EmptyForall.cfg | violated  3 | setup-error  None |
| verdict-mismatch | community-fuzztla | EmptyForall.tla | EmptyForall.cfg | violated  3 | setup-error  None |
| verdict-mismatch | community-fuzztla | EmptyForall.tla | EmptyForall.cfg | violated  3 | implied-init Prop 1 |
| name-mismatch | community-fuzztla | BoxBox.tla | BoxBox.cfg | violated  3 | violated Prop 3 |
| verdict-mismatch | community-fuzztla | Taut.tla | Taut.cfg | violated  3 | setup-error  None |
| verdict-mismatch | community-fuzztla | LabeledBox.tla | LabeledBox.cfg | violated Prop 4 | invariant-init Prop 1 |
| verdict-mismatch | community-fuzztla | ConstFalseFun.tla | ConstFalseFun.cfg | violated Inv 1 | setup-error  None |
