# tla-blood benchmark results

Raw: 3310/6623 cases produce ok/violated (50.0%), elapsed 707s, everystate=on.
Valid-input oracle (everystate returns ok/violated): 2339/3253 produce a verdict (71.9%); exact match (verdict, invariant name, distinct count): 1436/3253 (44.1%).

| source | cases | pass | violated | error | timeout | es compared | match | mismatch | es-error (tb ok) |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| community-blockingqueue | 10 | 2 | 0 | 4 | 4 | 3 | 1 | 2 | 1 |
| community-bookkeeper-tlaplus | 4 | 0 | 0 | 1 | 3 | 2 | 0 | 2 | 0 |
| community-ceph-consensus | 11 | 0 | 0 | 6 | 5 | 1 | 0 | 1 | 0 |
| community-ewd998 | 9 | 5 | 1 | 4 | 0 | 6 | 4 | 0 | 0 |
| community-fpaxos-tlaplus | 1 | 0 | 0 | 1 | 0 | 0 | 0 | 0 | 0 |
| community-fuzztla | 1404 | 873 | 712 | 523 | 8 | 628 | 425 | 55 | 258 |
| community-irontla | 74 | 60 | 17 | 12 | 2 | 53 | 46 | 5 | 0 |
| community-jolt-tla | 10 | 0 | 0 | 10 | 0 | 0 | 0 | 0 | 0 |
| community-kafka-tlaplus | 35 | 3 | 0 | 0 | 32 | 5 | 0 | 5 | 0 |
| community-linux-formal | 2208 | 919 | 14 | 1144 | 145 | 781 | 14 | 767 | 0 |
| community-mongodb-tla | 13 | 1 | 0 | 11 | 1 | 1 | 0 | 0 | 0 |
| community-paxos-simple | 2 | 0 | 0 | 1 | 1 | 0 | 0 | 0 | 0 |
| community-pragmatic-formal | 31 | 0 | 0 | 3 | 28 | 17 | 0 | 17 | 0 |
| community-radix-tree | 5 | 2 | 0 | 3 | 0 | 0 | 0 | 0 | 0 |
| community-raft-tlaplus | 9 | 0 | 0 | 0 | 9 | 0 | 0 | 0 | 0 |
| community-s3-wal-tlaplus | 15 | 0 | 0 | 13 | 2 | 0 | 0 | 0 | 0 |
| community-table-formats-tlaplus | 2 | 0 | 0 | 0 | 2 | 0 | 0 | 0 | 0 |
| community-tezedge | 19 | 0 | 0 | 10 | 9 | 0 | 0 | 0 | 0 |
| community-tidb-tlaplus | 24 | 12 | 0 | 6 | 6 | 9 | 0 | 8 | 0 |
| community-tlaplus-communitymodules | 4 | 1 | 0 | 2 | 1 | 2 | 1 | 0 | 0 |
| community-tlaplus-specs | 2 | 0 | 0 | 1 | 1 | 2 | 0 | 1 | 0 |
| community-tlx | 692 | 367 | 178 | 286 | 39 | 390 | 213 | 99 | 51 |
| community-vsr-tlaplus | 18 | 4 | 0 | 11 | 3 | 0 | 0 | 0 | 0 |
| everystate | 107 | 75 | 21 | 30 | 2 | 75 | 50 | 7 | 7 |
| tla-ts | 719 | 406 | 158 | 270 | 43 | 449 | 277 | 92 | 48 |
| tlaplus | 724 | 349 | 119 | 299 | 76 | 492 | 213 | 96 | 43 |
| tlaplus-examples | 242 | 78 | 14 | 92 | 72 | 137 | 50 | 44 | 1 |
| workspace-aetherdex | 23 | 17 | 13 | 0 | 6 | 22 | 17 | 5 | 0 |
| workspace-beam-clmm | 1 | 0 | 0 | 0 | 1 | 1 | 0 | 1 | 0 |
| workspace-goflux | 5 | 2 | 1 | 0 | 3 | 5 | 2 | 3 | 0 |
| workspace-meets-match | 1 | 1 | 0 | 0 | 0 | 1 | 1 | 0 | 0 |
| workspace-nexus-arc | 9 | 7 | 6 | 0 | 2 | 8 | 7 | 1 | 0 |
| workspace-open-polymarket | 5 | 5 | 2 | 0 | 0 | 5 | 5 | 0 | 0 |
| workspace-perpflip | 19 | 7 | 5 | 0 | 12 | 19 | 7 | 12 | 0 |
| workspace-prism-liquidity-agent | 166 | 114 | 87 | 8 | 44 | 139 | 103 | 36 | 0 |

## Failure groups (tla-blood errors, normalised)

| count | error | sources | minimal repro |
|---:|---|---|---|
| 179 | unknown identifier 'Monitors' | community-fuzztla(61), community-tlx(36), tlaplus(30), tla-ts(18), tlaplus-examples(18), everystate(5), community-jolt-tla(2), community-s3-wal-tlaplus(2), community-tezedge(2), community-ceph-consensus(1), community-irontla(1), community-linux-formal(1), community-mongodb-tla(1), community-tidb-tlaplus(1) | `corpus/community-ceph-consensus/apalache-version/ceph.tla` + `corpus/community-ceph-consensus/apalache-version/ceph.cfg` |
| 158 | tuple index 1 out of bounds | community-fuzztla(148), community-tlx(8), everystate(1), tla-ts(1) | `corpus/community-fuzztla/regression-tests/TLC/tlc-010-repro/FuzzInput.tla` + `corpus/community-fuzztla/regression-tests/TLC/tlc-010-repro/FuzzInput.cfg` |
| 87 | unknown invariant 'MaxDiameter' | community-tlx(40), tlaplus(17), tla-ts(12), community-jolt-tla(8), tlaplus-examples(7), everystate(2), community-ewd998(1) | `corpus/community-ewd998/APEWD998.tla` + `corpus/community-ewd998/APEWD998.cfg` |
| 53 | unknown operator 'CBORDeserialize' | tlaplus(17), community-tlx(11), tla-ts(7), community-fuzztla(6), tlaplus-examples(6), community-blockingqueue(2), community-irontla(2), everystate(2) | `corpus/community-blockingqueue/BlockingQueueJpfTrace.tla` + `corpus/community-blockingqueue/BlockingQueueJpfTrace.cfg` |
| 53 | CASE has no matching arm | community-fuzztla(53) | `corpus/community-fuzztla/regression-tests/everystate/everystate-003-repro/AngleStutter.tla` + `corpus/community-fuzztla/regression-tests/everystate/everystate-003-repro/AngleStutter.cfg` |
| 53 | unknown operator 'Init' for Init | community-tlx(22), tla-ts(20), community-radix-tree(3), community-tezedge(3), tlaplus-examples(3), community-paxos-simple(1), community-s3-wal-tlaplus(1) | `corpus/community-paxos-simple/PaxosMadeSimple.toolbox/Model_1/MC.tla` + `corpus/community-paxos-simple/PaxosMadeSimple.toolbox/Model_1/MC.cfg` |
| 46 | CHOOSE found no satisfying value | community-fuzztla(38), community-tlx(4), tla-ts(2), tlaplus(2) | `corpus/community-fuzztla/regression-tests/TLC/tlc-001-repro2/LazyFunctionChoose.tla` + `corpus/community-fuzztla/regression-tests/TLC/tlc-001-repro2/LazyFunctionChoose.cfg` |
| 45 | division by zero | community-tlx(23), community-fuzztla(18), everystate(2), tla-ts(2) | `corpus/community-fuzztla/regression-tests/TLC/tlc-026-repro/InitReplay.tla` + `corpus/community-fuzztla/regression-tests/TLC/tlc-026-repro/InitReplay.cfg` |
| 42 | variable 'terminationDetected' is not assigned | tla-ts(13), tlaplus(11), tlaplus-examples(8), community-tlx(5), community-mongodb-tla(3), community-ewd998(1), community-tezedge(1) | `corpus/community-ewd998/MCEWD998.tla` + `corpus/community-ewd998/MCEWD998.cfg` |
| 35 | quantifier domain must be a set | community-fuzztla(20), tlaplus(11), tla-ts(3), community-tezedge(1) | `corpus/community-fuzztla/regression-tests/TLC/tlc-021-repro/TraceRecovery.tla` + `corpus/community-fuzztla/regression-tests/TLC/tlc-021-repro/TraceRecovery.cfg` |
| 33 | primed variable 'x' is not bound | tlaplus(13), tla-ts(7), community-fuzztla(6), tlaplus-examples(3), community-tlx(2), everystate(2) | `corpus/community-fuzztla/regression-tests/irontla/irontla-035-v11/InfiniteInit.tla` + `corpus/community-fuzztla/regression-tests/irontla/irontla-035-v11/InfiniteInit.cfg` |
| 32 | @@ requires functions | community-tlx(9), community-s3-wal-tlaplus(8), community-tidb-tlaplus(5), tla-ts(5), everystate(2), community-bookkeeper-tlaplus(1), community-tlaplus-communitymodules(1), tlaplus-examples(1) | `corpus/community-bookkeeper-tlaplus/LedgerChaining.tla` + `corpus/community-bookkeeper-tlaplus/LedgerChaining.cfg` |
| 31 | function set domain must be a set | community-fuzztla(31) | `corpus/community-fuzztla/regression-tests/irontla/irontla-024-repro/FcnSetState.tla` + `corpus/community-fuzztla/regression-tests/irontla/irontla-024-repro/FcnSetState.cfg` |
| 27 | function application: key not in domain | community-fuzztla(24), community-tlx(2), tla-ts(1) | `corpus/community-fuzztla/regression-tests/everystate/everystate-004-repro/InitError.tla` + `corpus/community-fuzztla/regression-tests/everystate/everystate-004-repro/InitError.cfg` |
| 26 | SUBSET of a set with more than 16 elements is too large | community-fuzztla(14), tlaplus(8), community-tlx(1), everystate(1), tla-ts(1), tlaplus-examples(1) | `corpus/community-fuzztla/regression-tests/irontla/irontla-020-v2/SubsetBound.tla` + `corpus/community-fuzztla/regression-tests/irontla/irontla-020-v2/SubsetBound.cfg` |
| 26 | arithmetic requires integers | tlaplus(9), everystate(7), community-tlx(6), tlaplus-examples(2), community-fuzztla(1), tla-ts(1) | `corpus/community-fuzztla/regression-tests/manyan/manyan-034-v4/BoundSegv.tla` + `corpus/community-fuzztla/regression-tests/manyan/manyan-034-v4/BoundSegv.cfg` |
| 26 | Assertion failed | tlaplus(18), tla-ts(5), community-tlx(3) | `corpus/community-tlx/tests/specs/EK4.tla` + `corpus/community-tlx/tests/specs/EK4b.cfg` |
| 25 | Head of empty sequence | community-fuzztla(24), community-tlx(1) | `corpus/community-fuzztla/regression-tests/TLC/tlc-002-repro/FuzzInput.tla` + `corpus/community-fuzztla/regression-tests/TLC/tlc-002-repro/FuzzInput.cfg` |
| 24 | \o requires sequences | community-tlx(11), community-ceph-consensus(5), tla-ts(4), tlaplus-examples(2), community-fuzztla(1), community-irontla(1) | `corpus/community-ceph-consensus/results/old_versions/version-0/paxos.tla` + `corpus/community-ceph-consensus/results/old_versions/version-0/paxos.cfg` |
| 24 | UNCHANGED applies to a state variable | community-fuzztla(20), tla-ts(3), tlaplus-examples(1) | `corpus/community-fuzztla/regression-tests/TLC/tlc-012-repro/FuzzInput.tla` + `corpus/community-fuzztla/regression-tests/TLC/tlc-012-repro/FuzzInput.cfg` |
| 20 | unknown VIEW operator 'View' | community-tlx(17), tla-ts(2), community-blockingqueue(1) | `corpus/community-blockingqueue/SimBlockingQueue.tla` + `corpus/community-blockingqueue/SimBlockingQueue.cfg` |
| 20 | record set field 'a' must be a set | community-tlx(11), community-fuzztla(3), tlaplus(3), tla-ts(2), tlaplus-examples(1) | `corpus/community-fuzztla/regression-tests/irontla/irontla-036-v13/InfiniteProduct.tla` + `corpus/community-fuzztla/regression-tests/irontla/irontla-036-v13/InfiniteProduct.cfg` |
| 19 | operator 'F' expects 1 arguments | tlaplus(6), tla-ts(5), community-tezedge(3), community-fuzztla(2), everystate(2), community-tlx(1) | `corpus/community-fuzztla/regression-tests/irontla/irontla-032-v7/InfiniteFunctionValue.tla` + `corpus/community-fuzztla/regression-tests/irontla/irontla-032-v7/InfiniteFunctionValue.cfg` |
| 19 | parse error at line 7: unexpected token ',' at top level | tlaplus(8), tlaplus-examples(7), tla-ts(2), community-fuzztla(1), community-tlx(1) | `corpus/community-fuzztla/regression-tests/manyan/manyan-037-v3/FairnessSubscript.tla` + `corpus/community-fuzztla/regression-tests/manyan/manyan-037-v3/FairnessSubscript.cfg` |
| 18 | 'B' takes 0 arguments, got 2 | tlaplus(11), community-tlx(6), everystate(1) | `corpus/community-tlx/proofs/symmetry/Override.tla` + `corpus/community-tlx/proofs/symmetry/Override.cfg` |
| 18 | parse error at line 31: expected '\in', found ':' | tlaplus(12), everystate(2), tla-ts(2), tlaplus-examples(2) | `corpus/everystate/test/regress/Labels.tla` + `corpus/everystate/test/regress/Labels.cfg` |
| 16 | function set codomain must be a set | tlaplus-examples(5), community-fuzztla(4), tla-ts(2), tlaplus(2), community-ewd998(1), community-tlx(1), everystate(1) | `corpus/community-ewd998/MCAsyncTerminationDetection.tla` + `corpus/community-ewd998/MCAsyncTerminationDetection.cfg` |
| 16 | \X requires sets | community-fuzztla(8), tlaplus(4), tla-ts(3), community-tlx(1) | `corpus/community-fuzztla/regression-tests/irontla/irontla-036-repro/InfiniteProduct.tla` + `corpus/community-fuzztla/regression-tests/irontla/irontla-036-repro/InfiniteProduct.cfg` |
| 16 | DOMAIN requires a function, record or sequence | community-fuzztla(11), tla-ts(2), tlaplus-examples(2), community-tlx(1) | `corpus/community-fuzztla/regression-tests/manyan/manyan-032-repro/VariantSegv.tla` + `corpus/community-fuzztla/regression-tests/manyan/manyan-032-repro/VariantSegv.cfg` |
| 15 | temporal operator [] cannot be evaluated | tlaplus(6), tla-ts(5), community-tlx(4) | `corpus/community-tlx/tests/specs/SA5.tla` + `corpus/community-tlx/tests/specs/SA5.cfg` |
| 15 | parse error at line 3: unexpected symbol '\X' | tlaplus(11), tla-ts(2), tlaplus-examples(2) | `corpus/tla-ts/packages/tla-ts/tests/fixtures/cli-output/PrefixProduct.tla` + `corpus/tla-ts/packages/tla-ts/tests/fixtures/cli-output/PrefixProduct.cfg` |
| 14 | Len requires a sequence | tlaplus(8), tla-ts(3), community-tlx(2), community-mongodb-tla(1) | `corpus/community-mongodb-tla/MultiShardTxn/ClientCentricTests.tla` + `corpus/community-mongodb-tla/MultiShardTxn/ClientCentricTests.cfg` |
| 14 | unknown property 'BoxTypeOK' | tlaplus(14) | `corpus/tlaplus/tlatools/org.lamport.tlatools/test-model/Github1394.tla` + `corpus/tlaplus/tlatools/org.lamport.tlatools/test-model/Github1394a.cfg` |
| 12 | unknown CONSTRAINT operator 'StateConstraint' | tla-ts(11), community-mongodb-tla(1) | `corpus/community-mongodb-tla/MultiShardTxn/MultiShardTxn.tla` + `corpus/community-mongodb-tla/MultiShardTxn/MultiShardTxn.cfg` |
| 11 | Seq(S) is an infinite set; only membership is supported | community-fuzztla(3), community-tlx(3), tlaplus-examples(3), tlaplus(2) | `corpus/community-fuzztla/regression-tests/irontla/irontla-036-v18/Remaining.tla` + `corpus/community-fuzztla/regression-tests/irontla/irontla-036-v18/Remaining.cfg` |
| 11 | bag operation requires a bag | tlaplus(10), community-tlx(1) | `corpus/community-tlx/tests/specs/BG2.tla` + `corpus/community-tlx/tests/specs/BG2.cfg` |
| 9 |  | community-tlx(4), tlaplus(3), tla-ts(2) | `corpus/community-tlx/tests/specs/L12.tla` + `corpus/community-tlx/tests/specs/L12.cfg` |
| 8 | cannot apply a non-function | tlaplus(5), community-fuzztla(1), community-irontla(1), tla-ts(1) | `corpus/community-fuzztla/regression-tests/manyan/manyan-032-v8/VariantSegv.tla` + `corpus/community-fuzztla/regression-tests/manyan/manyan-032-v8/VariantSegv.cfg` |
| 8 | blood trap: utf8_boundary in tla-blood:tla_blood.starts_with at src/lexer.blood:32 | tla-ts(5), tlaplus(3) | `corpus/tla-ts/packages/tla-ts/tests/fixtures/community-overrides/Atoi.tla` + `corpus/tla-ts/packages/tla-ts/tests/fixtures/community-overrides/Atoi.cfg` |
| 7 | tuple EXCEPT index out of bounds | community-fuzztla(4), tla-ts(2), community-tlx(1) | `corpus/community-fuzztla/regression-tests/manyan/manyan-004-v4/ExceptApply.tla` + `corpus/community-fuzztla/regression-tests/manyan/manyan-004-v4/ExceptApply.cfg` |
| 7 | field access requires a record | community-tlx(5), community-linux-formal(1), tla-ts(1) | `corpus/community-linux-formal/kernel/coredump/rendezvous/tla/CorePattern.tla` + `corpus/community-linux-formal/kernel/coredump/rendezvous/tla/CorePattern_fixed.cfg` |
| 7 | temporal formula nesting is too deep | tlaplus(5), community-tlx(2) | `corpus/community-tlx/tests/specs/LzRecTemporal.tla` + `corpus/community-tlx/tests/specs/LzRecTemporal.cfg` |
| 6 | record has no field 'c' | community-tlx(3), community-fuzztla(1), tla-ts(1), tlaplus(1) | `corpus/community-fuzztla/regression-tests/manyan/manyan-005-v6/NextDomain.tla` + `corpus/community-fuzztla/regression-tests/manyan/manyan-005-v6/NextDomain.cfg` |
| 6 | parse error at line 6: expected an identifier, found '5' | tlaplus(3), tlaplus-examples(2), community-tlx(1) | `corpus/community-tlx/tests/specs/RL2.tla` + `corpus/community-tlx/tests/specs/RL2.cfg` |
| 5 | negative exponent is not an integer | community-fuzztla(5) | `corpus/community-fuzztla/regression-tests/irontla/irontla-007-v2/ZeroPower.tla` + `corpus/community-fuzztla/regression-tests/irontla/irontla-007-v2/ZeroPower.cfg` |
| 5 | \ requires sets | tlaplus(4), community-fuzztla(1) | `corpus/community-fuzztla/regression-tests/tlx/tlx-013-repro/UnionInit.tla` + `corpus/community-fuzztla/regression-tests/tlx/tlx-013-repro/UnionInit.cfg` |
| 4 | \in requires a set on the right | community-fuzztla(3), tla-ts(1) | `corpus/community-fuzztla/regression-tests/irontla/irontla-035-v12/InfiniteInit.tla` + `corpus/community-fuzztla/regression-tests/irontla/irontla-035-v12/InfiniteInit.cfg` |
| 4 | unknown SYMMETRY operator 'Symmetry' | community-s3-wal-tlaplus(2), community-tlx(2) | `corpus/community-s3-wal-tlaplus/conflux/ConfluxCheck.tla` + `corpus/community-s3-wal-tlaplus/conflux/Conflux.cfg` |
| 3 | blood trap: integer_overflow in tla-blood:tla_blood.eval_op_call at src/eval.blood:1235 | community-fuzztla(2), tla-ts(1) | `corpus/community-fuzztla/regression-tests/manyan/manyan-019-v4/NextLazy.tla` + `corpus/community-fuzztla/regression-tests/manyan/manyan-019-v4/NextLazy.cfg` |
| 3 | /\ requires booleans | community-fuzztla(1), community-tlaplus-communitymodules(1), tla-ts(1) | `corpus/community-fuzztla/regression-tests/tlx/tlx-003-repro/FoldGuard.tla` + `corpus/community-fuzztla/regression-tests/tlx/tlx-003-repro/FoldGuard.cfg` |
| 3 | unknown operator 'Next' for Next | community-pragmatic-formal(1), tla-ts(1), tlaplus(1) | `corpus/community-pragmatic-formal/business-logic/enterprise-architect/principal.tla` + `corpus/community-pragmatic-formal/business-logic/enterprise-architect/principal.cfg` |
| 3 | config error: invalid value for constant 'Foo': expected an identifier, found '8' | community-tlx(2), tla-ts(1) | `corpus/community-tlx/tests/specs/CC1.tla` + `corpus/community-tlx/tests/specs/CC1.cfg` |
| 2 | EXCEPT field update requires a record | community-linux-formal(1), community-tlx(1) | `corpus/community-linux-formal/kernel/coredump/rendezvous/tla/CorePattern.tla` + `corpus/community-linux-formal/kernel/coredump/rendezvous/tla/CorePattern_torn.cfg` |
| 2 | IsInjective requires a function | community-tlx(2) | `corpus/community-tlx/tests/specs/ErrNatives.tla` + `corpus/community-tlx/tests/specs/ErrNatives.cfg` |
| 2 | '@' is only valid inside an EXCEPT update | tla-ts(1), tlaplus(1) | `corpus/tla-ts/packages/tla-ts/tests/fixtures/typed-tier/GridMarks.tla` + `corpus/tla-ts/packages/tla-ts/tests/fixtures/typed-tier/GridMarks.cfg` |
| 2 | parse error at line 44: expected EXCEPT or ]_var, found 'l' | tlaplus(2) | `corpus/tlaplus/general/tests/test12.tla` + `corpus/tlaplus/general/tests/test12.cfg` |
| 1 | blood crash: SIGSEGV (signal 11) addr=0x7ffe6a319658 (possible stack overflow) | community-blockingqueue(1) | `corpus/community-blockingqueue/BlockingQueuePoisonPill.tla` + `corpus/community-blockingqueue/BlockingQueuePoisonPill.cfg` |
| 1 | temporal operator <> cannot be evaluated | community-fuzztla(1) | `corpus/community-fuzztla/regression-tests/SANY/sany-001-repro/FuzzInput.tla` + `corpus/community-fuzztla/regression-tests/SANY/sany-001-repro/FuzzInput.cfg` |
| 1 | blood crash: SIGSEGV (signal 11) addr=0x7ffd979d1bd8 (possible stack overflow) | community-fuzztla(1) | `corpus/community-fuzztla/regression-tests/TLC/tlc-019-repro/PrefixOverflow.tla` + `corpus/community-fuzztla/regression-tests/TLC/tlc-019-repro/PrefixOverflow.cfg` |
| 1 | blood crash: SIGSEGV (signal 11) addr=0x7fffc3c6f3c8 (possible stack overflow) | community-fuzztla(1) | `corpus/community-fuzztla/regression-tests/irontla/irontla-010-repro/ActionDisjunction.tla` + `corpus/community-fuzztla/regression-tests/irontla/irontla-010-repro/ActionDisjunction.cfg` |
| 1 | blood crash: SIGSEGV (signal 11) addr=0x7fff6ecc5168 (possible stack overflow) | community-fuzztla(1) | `corpus/community-fuzztla/regression-tests/irontla/irontla-010-v2/ActionDisjunction.tla` + `corpus/community-fuzztla/regression-tests/irontla/irontla-010-v2/ActionDisjunction.cfg` |
| 1 | blood crash: SIGSEGV (signal 11) addr=0x7ffc1a398d98 (possible stack overflow) | community-fuzztla(1) | `corpus/community-fuzztla/regression-tests/irontla/irontla-010-v3/ActionDisjunction.tla` + `corpus/community-fuzztla/regression-tests/irontla/irontla-010-v3/ActionDisjunction.cfg` |
| 1 | blood crash: SIGSEGV (signal 11) addr=0x7fff4890daf8 (possible stack overflow) | community-fuzztla(1) | `corpus/community-fuzztla/regression-tests/irontla/irontla-010-v4/ActionDisjunction.tla` + `corpus/community-fuzztla/regression-tests/irontla/irontla-010-v4/ActionDisjunction.cfg` |
| 1 | blood crash: SIGSEGV (signal 11) addr=0x7ffcb0a8e0d8 (possible stack overflow) | community-fuzztla(1) | `corpus/community-fuzztla/regression-tests/warpspec/warpspec-012-repro/RecursiveDisjunct.tla` + `corpus/community-fuzztla/regression-tests/warpspec/warpspec-012-repro/RecursiveDisjunct.cfg` |
| 1 | blood crash: SIGSEGV (signal 11) addr=0x7ffebd96cdf8 (possible stack overflow) | community-fuzztla(1) | `corpus/community-fuzztla/regression-tests/warpspec/warpspec-012-v4/RecursiveDisjunct.tla` + `corpus/community-fuzztla/regression-tests/warpspec/warpspec-012-v4/RecursiveDisjunct.cfg` |
| 1 | EXCEPT requires a function, record, or sequence | community-irontla(1) | `corpus/community-irontla/tests/fixtures/ExceptType.tla` + `corpus/community-irontla/tests/fixtures/ExceptType.cfg` |
| 1 | blood crash: SIGSEGV (signal 11) addr=0x7fff911ef188 (possible stack overflow) | community-tlaplus-specs(1) | `corpus/community-tlaplus-specs/Scheduler.tla` + `corpus/community-tlaplus-specs/Scheduler.cfg` |
| 1 | blood crash: SIGSEGV (signal 11) addr=0x7fff27943b48 (possible stack overflow) | community-tlx(1) | `corpus/community-tlx/proofs/symmetry/CfgValueOverride.tla` + `corpus/community-tlx/proofs/symmetry/CfgValueOverride.cfg` |
| 1 | blood crash: SIGSEGV (signal 11) addr=0x7ffed6748ba8 (possible stack overflow) | community-tlx(1) | `corpus/community-tlx/proofs/symmetry/FixedAtomSubsets.tla` + `corpus/community-tlx/proofs/symmetry/FixedAtomSubsets.cfg` |
| 1 | Max requires integers | community-tlx(1) | `corpus/community-tlx/tests/specs/NeonMaxEmpty.tla` + `corpus/community-tlx/tests/specs/NeonMaxEmpty.cfg` |
| 1 | blood crash: SIGSEGV (signal 11) addr=0x7ffe91494e38 (possible stack overflow) | community-tlx(1) | `corpus/community-tlx/tests/specs/RF2.tla` + `corpus/community-tlx/tests/specs/RF2.cfg` |
| 1 | blood crash: SIGSEGV (signal 11) addr=0x7fff41a78758 (possible stack overflow) | community-tlx(1) | `corpus/community-tlx/tests/specs/RG1.tla` + `corpus/community-tlx/tests/specs/RG1.cfg` |
| 1 | Tail requires a sequence | community-tlx(1) | `corpus/community-tlx/tests/specs/ReprEmptyFcn.tla` + `corpus/community-tlx/tests/specs/ReprEmptyFcn.cfg` |
| 1 | cap requires sets | community-tlx(1) | `corpus/community-tlx/tests/specs/SM3.tla` + `corpus/community-tlx/tests/specs/SM3.cfg` |
| 1 | BagOfAll requires a bag | community-tlx(1) | `corpus/community-tlx/tests/specs/SN12.tla` + `corpus/community-tlx/tests/specs/SN12.cfg` |
| 1 | operator '>' is not supported as an operator argument | community-tlx(1) | `corpus/community-tlx/tests/specs/ST1.tla` + `corpus/community-tlx/tests/specs/ST1.cfg` |
| 1 | blood crash: SIGSEGV (signal 11) addr=0x7fff10d920c8 (possible stack overflow) | community-tlx(1) | `corpus/community-tlx/tests/specs/STK1.tla` + `corpus/community-tlx/tests/specs/STK1.cfg` |
| 1 | blood crash: SIGSEGV (signal 11) addr=0x7ffc33602808 (possible stack overflow) | community-tlx(1) | `corpus/community-tlx/tests/specs/STK2.tla` + `corpus/community-tlx/tests/specs/STK2.cfg` |
| 1 | blood crash: SIGSEGV (signal 11) addr=0x7ffe2d8f32e8 (possible stack overflow) | community-tlx(1) | `corpus/community-tlx/tests/specs/STK3.tla` + `corpus/community-tlx/tests/specs/STK3.cfg` |
| 1 | 'Bad' must be a boolean | community-tlx(1) | `corpus/community-tlx/tests/specs/StartupConstraintTypeError.tla` + `corpus/community-tlx/tests/specs/StartupConstraintTypeError.cfg` |
| 1 | blood crash: SIGSEGV (signal 11) addr=0x7fffea2aa0a8 (possible stack overflow) | tla-ts(1) | `corpus/tla-ts/packages/tla-ts/tests/fixtures/cli-stack/Sum.tla` + `corpus/tla-ts/packages/tla-ts/tests/fixtures/cli-stack/Overflow.cfg` |
| 1 | blood crash: SIGSEGV (signal 11) addr=0x7ffc2f03edf8 (possible stack overflow) | tla-ts(1) | `corpus/tla-ts/packages/tla-ts/tests/fixtures/cli-stack/Sum.tla` + `corpus/tla-ts/packages/tla-ts/tests/fixtures/cli-stack/Sum.cfg` |
| 1 | Permutations requires a set | tla-ts(1) | `corpus/tla-ts/packages/tla-ts/tests/fixtures/typed-tier/DomainFunctions.tla` + `corpus/tla-ts/packages/tla-ts/tests/fixtures/typed-tier/DomainFunctions.cfg` |
| 1 | Last of empty sequence | tla-ts(1) | `corpus/tla-ts/packages/tla-ts/tests/fixtures/typed-tier/FlattenChunks.tla` + `corpus/tla-ts/packages/tla-ts/tests/fixtures/typed-tier/FlattenChunks.cfg` |
| 1 | blood crash: SIGSEGV (signal 11) addr=0x7ffcb1214ae8 (possible stack overflow) | tlaplus(1) | `corpus/tlaplus/general/tests/test27.tla` + `corpus/tlaplus/general/tests/test27.cfg` |
| 1 | blood crash: SIGSEGV (signal 11) addr=0x7ffcfea43c98 (possible stack overflow) | tlaplus(1) | `corpus/tlaplus/general/tests/test45.tla` + `corpus/tlaplus/general/tests/test45.cfg` |
| 1 | blood crash: SIGSEGV (signal 11) addr=0x7ffea5537ff8 (possible stack overflow) | tlaplus(1) | `corpus/tlaplus/tlatools/org.lamport.tlatools/test-model/CyclicRedefine.tla` + `corpus/tlaplus/tlatools/org.lamport.tlatools/test-model/CyclicRedefineInit.cfg` |
| 1 | blood crash: SIGSEGV (signal 11) addr=0x7fff16f08ce8 (possible stack overflow) | tlaplus(1) | `corpus/tlaplus/tlatools/org.lamport.tlatools/test-model/CyclicRedefineVars.tla` + `corpus/tlaplus/tlatools/org.lamport.tlatools/test-model/CyclicRedefineVars.cfg` |
| 1 | SelectSeq requires a sequence | tlaplus(1) | `corpus/tlaplus/tlatools/org.lamport.tlatools/test-model/EWD840/MC02.tla` + `corpus/tlaplus/tlatools/org.lamport.tlatools/test-model/EWD840/MC02.cfg` |
| 1 | blood crash: SIGSEGV (signal 11) addr=0x7ffe329c2218 (possible stack overflow) | tlaplus(1) | `corpus/tlaplus/tlatools/org.lamport.tlatools/test-model/Echo/MCEcho.tla` + `corpus/tlaplus/tlatools/org.lamport.tlatools/test-model/Echo/MCEcho.cfg` |
| 1 | SubSeq requires a sequence | tlaplus(1) | `corpus/tlaplus/tlatools/org.lamport.tlatools/test-model/Github1145b.tla` + `corpus/tlaplus/tlatools/org.lamport.tlatools/test-model/Github1145b.cfg` |
| 1 | config error: invalid value for constant 'Humans': unexpected symbol '%' | tlaplus(1) | `corpus/tlaplus/tlatools/org.lamport.tlatools/test-model/Github432.tla` + `corpus/tlaplus/tlatools/org.lamport.tlatools/test-model/Github432.cfg` |
| 1 | blood crash: SIGSEGV (signal 11) addr=0x7ffe5c3b06f8 (possible stack overflow) | tlaplus(1) | `corpus/tlaplus/tlatools/org.lamport.tlatools/test-model/examples/SpecifyingSystems/CachingMemory/MCWriteThroughCache.tla` + `corpus/tlaplus/tlatools/org.lamport.tlatools/test-model/examples/SpecifyingSystems/CachingMemory/MCWriteThroughCache.cfg` |
| 1 | blood crash: SIGSEGV (signal 11) addr=0x7ffce93ea668 (possible stack overflow) | tlaplus(1) | `corpus/tlaplus/tlatools/org.lamport.tlatools/test-model/examples/SpecifyingSystems/Liveness/MCLiveInternalMemory.tla` + `corpus/tlaplus/tlatools/org.lamport.tlatools/test-model/examples/SpecifyingSystems/Liveness/MCLiveInternalMemory.cfg` |
| 1 | blood crash: SIGSEGV (signal 11) addr=0x7fff89974c18 (possible stack overflow) | tlaplus(1) | `corpus/tlaplus/tlatools/org.lamport.tlatools/test-model/examples/SpecifyingSystems/Liveness/MCLiveWriteThroughCache.tla` + `corpus/tlaplus/tlatools/org.lamport.tlatools/test-model/examples/SpecifyingSystems/Liveness/MCLiveWriteThroughCache.cfg` |
| 1 | blood crash: SIGSEGV (signal 11) addr=0x7ffd44d3a6e8 (possible stack overflow) | tlaplus(1) | `corpus/tlaplus/tlatools/org.lamport.tlatools/test-model/pcal/Detlefs.tla` + `corpus/tlaplus/tlatools/org.lamport.tlatools/test-model/pcal/Detlefs.cfg` |
| 1 | ~ requires a boolean | tlaplus(1) | `corpus/tlaplus/tlatools/org.lamport.tlatools/test-model/pcal/FastMutex3.tla` + `corpus/tlaplus/tlatools/org.lamport.tlatools/test-model/pcal/FastMutex3.cfg` |
| 1 | pluscal error: unexpected end of pluscal | tlaplus(1) | `corpus/tlaplus/tlatools/org.lamport.tlatools/test-model/pcal/MergeSort.tla` + `corpus/tlaplus/tlatools/org.lamport.tlatools/test-model/pcal/MergeSort.cfg` |
| 1 | blood crash: SIGSEGV (signal 11) addr=0x7ffd74943ea8 (possible stack overflow) | tlaplus(1) | `corpus/tlaplus/tlatools/org.lamport.tlatools/test-model/pcal/SBB.tla` + `corpus/tlaplus/tlatools/org.lamport.tlatools/test-model/pcal/SBB.cfg` |
| 1 | blood crash: SIGSEGV (signal 11) addr=0x7ffe7f7864c8 (possible stack overflow) | tlaplus(1) | `corpus/tlaplus/tlatools/org.lamport.tlatools/test-model/pcal/SyncCons.tla` + `corpus/tlaplus/tlatools/org.lamport.tlatools/test-model/pcal/SyncCons.cfg` |
| 1 | blood crash: SIGSEGV (signal 11) addr=0x7fff0f15b608 (possible stack overflow) | tlaplus(1) | `corpus/tlaplus/tlatools/org.lamport.tlatools/test-model/simulation/NQSpec/MC.tla` + `corpus/tlaplus/tlatools/org.lamport.tlatools/test-model/simulation/NQSpec/MC.cfg` |
| 1 | blood crash: SIGSEGV (signal 11) addr=0x7ffc7d7d46d8 (possible stack overflow) | tlaplus(1) | `corpus/tlaplus/tlatools/org.lamport.tlatools/test-model/suite/test27.tla` + `corpus/tlaplus/tlatools/org.lamport.tlatools/test-model/suite/test27.cfg` |
| 1 | blood crash: SIGSEGV (signal 11) addr=0x7ffce21f98a8 (possible stack overflow) | tlaplus(1) | `corpus/tlaplus/tlatools/org.lamport.tlatools/test-model/suite/test45.tla` + `corpus/tlaplus/tlatools/org.lamport.tlatools/test-model/suite/test45.cfg` |
| 1 | blood crash: SIGSEGV (signal 11) addr=0x7ffed1547e18 (possible stack overflow) | tlaplus(1) | `corpus/tlaplus/tlatools/org.lamport.tlatools/test-model/symmetry/NQ/MC.tla` + `corpus/tlaplus/tlatools/org.lamport.tlatools/test-model/symmetry/NQ/MC.cfg` |
| 1 | blood crash: SIGSEGV (signal 11) addr=0x7ffe13a45cc8 (possible stack overflow) | tlaplus(1) | `corpus/tlaplus/tlatools/org.lamport.tlatools/test-model/symmetry/NQ/MCa.tla` + `corpus/tlaplus/tlatools/org.lamport.tlatools/test-model/symmetry/NQ/MCa.cfg` |
| 1 | blood crash: SIGSEGV (signal 11) addr=0x7ffd8cbf6108 (possible stack overflow) | tlaplus(1) | `corpus/tlaplus/tlatools/org.lamport.tlatools/test-model/symmetry/NoSymmetryLivenessTableauMC.tla` + `corpus/tlaplus/tlatools/org.lamport.tlatools/test-model/symmetry/NoSymmetryLivenessTableauMC.cfg` |
| 1 | blood crash: SIGSEGV (signal 11) addr=0x7ffdafe9b238 (possible stack overflow) | tlaplus(1) | `corpus/tlaplus/tlatools/org.lamport.tlatools/test-model/symmetry/SymmetryLivenessTableauMC.tla` + `corpus/tlaplus/tlatools/org.lamport.tlatools/test-model/symmetry/SymmetryLivenessTableauMC.cfg` |
| 1 | blood crash: SIGSEGV (signal 11) addr=0x7ffef495e308 (possible stack overflow) | tlaplus-examples(1) | `corpus/tlaplus-examples/specifications/Chameneos/Chameneos.tla` + `corpus/tlaplus-examples/specifications/Chameneos/Chameneos.cfg` |
| 1 | blood crash: SIGSEGV (signal 11) addr=0x7ffe564d9fe8 (possible stack overflow) | tlaplus-examples(1) | `corpus/tlaplus-examples/specifications/CheckpointCoordination/MCCheckpointCoordination.tla` + `corpus/tlaplus-examples/specifications/CheckpointCoordination/MCCheckpointCoordination.cfg` |
| 1 | blood crash: SIGSEGV (signal 11) addr=0x7ffcaad5e168 (possible stack overflow) | tlaplus-examples(1) | `corpus/tlaplus-examples/specifications/CheckpointCoordination/MCCheckpointCoordination.tla` + `corpus/tlaplus-examples/specifications/CheckpointCoordination/MCCheckpointCoordinationFailure.cfg` |
| 1 | blood crash: SIGSEGV (signal 11) addr=0x7ffd8e7f1bd8 (possible stack overflow) | tlaplus-examples(1) | `corpus/tlaplus-examples/specifications/KeyValueStore/MCKVS.tla` + `corpus/tlaplus-examples/specifications/KeyValueStore/MCKVSSafetyLarge.cfg` |
| 1 | blood crash: SIGSEGV (signal 11) addr=0x7fffc15c88c8 (possible stack overflow) | tlaplus-examples(1) | `corpus/tlaplus-examples/specifications/KeyValueStore/MCKVS.tla` + `corpus/tlaplus-examples/specifications/KeyValueStore/MCKVSSafetyMedium.cfg` |
| 1 | blood crash: SIGSEGV (signal 11) addr=0x7ffd263a3ff8 (possible stack overflow) | tlaplus-examples(1) | `corpus/tlaplus-examples/specifications/KeyValueStore/MCKVS.tla` + `corpus/tlaplus-examples/specifications/KeyValueStore/MCKVSSafetySmall.cfg` |
| 1 | blood crash: SIGSEGV (signal 11) addr=0x7ffefa70d098 (possible stack overflow) | tlaplus-examples(1) | `corpus/tlaplus-examples/specifications/PaxosHowToWinATuringAward/MCPaxos.tla` + `corpus/tlaplus-examples/specifications/PaxosHowToWinATuringAward/MCPaxosSmall.cfg` |
| 1 | blood crash: SIGSEGV (signal 11) addr=0x7fffd797e6a8 (possible stack overflow) | tlaplus-examples(1) | `corpus/tlaplus-examples/specifications/PaxosHowToWinATuringAward/MCPaxos.tla` + `corpus/tlaplus-examples/specifications/PaxosHowToWinATuringAward/MCPaxosTiny.cfg` |
| 1 | blood crash: SIGSEGV (signal 11) addr=0x7ffefd8783a8 (possible stack overflow) | tlaplus-examples(1) | `corpus/tlaplus-examples/specifications/SlushProtocol/Slush.tla` + `corpus/tlaplus-examples/specifications/SlushProtocol/SlushLarge.cfg` |
| 1 | blood crash: SIGSEGV (signal 11) addr=0x7ffe78761fa8 (possible stack overflow) | tlaplus-examples(1) | `corpus/tlaplus-examples/specifications/SlushProtocol/Slush.tla` + `corpus/tlaplus-examples/specifications/SlushProtocol/SlushMedium.cfg` |
| 1 | blood crash: SIGSEGV (signal 11) addr=0x7ffd413df648 (possible stack overflow) | tlaplus-examples(1) | `corpus/tlaplus-examples/specifications/SlushProtocol/Slush.tla` + `corpus/tlaplus-examples/specifications/SlushProtocol/SlushSmall.cfg` |
| 1 | blood crash: SIGSEGV (signal 11) addr=0x7ffdde1aa6f8 (possible stack overflow) | tlaplus-examples(1) | `corpus/tlaplus-examples/specifications/SpecifyingSystems/CachingMemory/MCInternalMemory.tla` + `corpus/tlaplus-examples/specifications/SpecifyingSystems/CachingMemory/MCInternalMemory.cfg` |
| 1 | blood crash: SIGSEGV (signal 11) addr=0x7fffa4e261b8 (possible stack overflow) | tlaplus-examples(1) | `corpus/tlaplus-examples/specifications/SpecifyingSystems/CachingMemory/MCWriteThroughCache.tla` + `corpus/tlaplus-examples/specifications/SpecifyingSystems/CachingMemory/MCWriteThroughCache.cfg` |
| 1 | blood crash: SIGSEGV (signal 11) addr=0x7fff46cfc408 (possible stack overflow) | tlaplus-examples(1) | `corpus/tlaplus-examples/specifications/SpecifyingSystems/Liveness/MCLiveInternalMemory.tla` + `corpus/tlaplus-examples/specifications/SpecifyingSystems/Liveness/MCLiveInternalMemory.cfg` |
| 1 | blood crash: SIGSEGV (signal 11) addr=0x7fffa24ab528 (possible stack overflow) | tlaplus-examples(1) | `corpus/tlaplus-examples/specifications/SpecifyingSystems/Liveness/MCLiveWriteThroughCache.tla` + `corpus/tlaplus-examples/specifications/SpecifyingSystems/Liveness/MCLiveWriteThroughCache.cfg` |
| 1 | blood crash: SIGSEGV (signal 11) addr=0x7ffe96664d28 (possible stack overflow) | tlaplus-examples(1) | `corpus/tlaplus-examples/specifications/echo/MCEcho.tla` + `corpus/tlaplus-examples/specifications/echo/MCEcho.cfg` |

## Differentials vs everystate

| cmp | source | spec | cfg | tb | es |
|---|---|---|---|---|---|
| verdict-mismatch | community-blockingqueue | BlockingQueueFair.tla | BlockingQueueFair.cfg | timeout   | ok  5264 |
| verdict-mismatch | community-blockingqueue | BlockingQueueSplit.tla | BlockingQueueSplit.cfg | timeout   | ok  1600 |
| verdict-mismatch | community-bookkeeper-tlaplus | BookKeeperProtocol.tla | BookKeeperProtocol.cfg | timeout   | violated  42 |
| verdict-mismatch | community-bookkeeper-tlaplus | BookKeeperProtocol_v4_13.tla | BookKeeperProtocol_v4_13.cfg | timeout   | violated  115 |
| verdict-mismatch | community-ceph-consensus | MC.tla | MC.cfg | timeout   | violated  1726 |
| name-mismatch | community-fuzztla | LabelledFalse.tla | LabelledFalse.cfg | violated  3 | violated Prop 2 |
| name-mismatch | community-fuzztla | LabeledBox.tla | LabeledBox.cfg | violated  4 | violated Prop 3 |
| name-mismatch | community-fuzztla | LabelledFalse.tla | LabelledFalse.cfg | violated  3 | violated Prop 2 |
| name-mismatch | community-fuzztla | ConstantFalseTableau.tla | ConstantFalseTableau.cfg | violated  3 | violated Prop 2 |
| name-mismatch | community-fuzztla | ConstantFalseTableau.tla | ConstantFalseTableau.cfg | violated  3 | violated Prop 2 |
| name-mismatch | community-fuzztla | ConstantFalseTableau.tla | ConstantFalseTableau.cfg | violated  3 | violated Prop 2 |
| name-mismatch | community-fuzztla | ConstantFalseTableau.tla | ConstantFalseTableau.cfg | violated  3 | violated Prop 2 |
| name-mismatch | community-fuzztla | ConstantFalseTableau.tla | ConstantFalseTableau.cfg | violated  3 | violated Prop 2 |
| name-mismatch | community-fuzztla | ConstantFalseTableau.tla | ConstantFalseTableau.cfg | violated  3 | violated Prop 2 |
| name-mismatch | community-fuzztla | StatePredProp.tla | StatePredProp.cfg | violated  3 | violated Prop 2 |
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
| name-mismatch | community-fuzztla | SafetyConjunct.tla | SafetyConjunct.cfg | violated  3 | violated Prop 2 |
| name-mismatch | community-fuzztla | ConstantFalseProperty.tla | ConstantFalseProperty.cfg | violated  3 | violated Prop 2 |
| name-mismatch | community-fuzztla | ActionPropertyFirst.tla | ActionPropertyFirst.cfg | violated Inv 3 | violated Prop 2 |
| verdict-mismatch | community-fuzztla | LabelledLetOperator.tla | LabelledLetOperator.cfg | ok  0 | violated  3 |
| verdict-mismatch | community-fuzztla | PrimedDefinition.tla | PrimedDefinition.cfg | ok  1 | violated  3 |
| verdict-mismatch | community-fuzztla | PrimedDefinition.tla | PrimedDefinition.cfg | ok  1 | violated  3 |
| verdict-mismatch | community-fuzztla | ExceptApply.tla | ExceptApply.cfg | violated Inv 1 | ok  1 |
| name-mismatch | community-fuzztla | Mult.tla | Mult.cfg | violated  3 | violated P 2 |
| name-mismatch | community-fuzztla | IfProp.tla | IfProp.cfg | violated  4 | violated Prop 2 |
| name-mismatch | community-fuzztla | IfProp.tla | IfProp.cfg | violated  4 | violated Prop 2 |
| name-mismatch | community-fuzztla | IfProp.tla | IfProp.cfg | violated  4 | violated Prop 2 |
| name-mismatch | community-fuzztla | IfProp.tla | IfProp.cfg | violated  4 | violated Prop 2 |
| name-mismatch | community-fuzztla | IfProp.tla | IfProp.cfg | violated  4 | violated Prop 2 |
| name-mismatch | community-fuzztla | IfProp.tla | IfProp.cfg | violated  4 | violated Prop 2 |
| verdict-mismatch | community-fuzztla | ForallThenError.tla | ForallThenError.cfg | timeout   | ok  2 |
| name-mismatch | community-fuzztla | ExceptOutside.tla | ExceptOutside.cfg | violated Inv 1 | violated  3 |
| name-mismatch | community-fuzztla | ExceptOutside.tla | ExceptOutside.cfg | violated Inv 1 | violated  3 |
| name-mismatch | community-fuzztla | ExceptOutside.tla | ExceptOutside.cfg | violated Inv 1 | violated  3 |
| name-mismatch | community-fuzztla | StepProperty.tla | StepProperty.cfg | violated  3 | violated Prop 2 |
| name-mismatch | community-fuzztla | SafetyTableau.tla | SafetyTableau.cfg | violated  3 | violated Prop 3 |
| name-mismatch | community-fuzztla | SafetyTableau.tla | SafetyTableau.cfg | violated  3 | violated Prop 2 |
| verdict-mismatch | community-fuzztla | M.tla | M.cfg | timeout   | ok  6 |
| name-mismatch | community-fuzztla | LabelledFalse.tla | LabelledFalse.cfg | violated  3 | violated Prop 2 |
| verdict-mismatch | community-fuzztla | ConstantBound.tla | ConstantBound.cfg | timeout   | violated Inv 2 |
| verdict-mismatch | community-fuzztla | ConstantBound.tla | ConstantBound.cfg | timeout   | violated Inv 2 |
| verdict-mismatch | community-fuzztla | ConstantBound.tla | ConstantBound.cfg | timeout   | violated Inv 2 |
| verdict-mismatch | community-fuzztla | InfiniteFinite.tla | InfiniteFinite.cfg | violated Inv 1 | ok  1 |
| name-mismatch | community-fuzztla | BoxBox.tla | BoxBox.cfg | violated  3 | violated Prop 3 |
| name-mismatch | community-fuzztla | ConstantFalseTableau.tla | ConstantFalseTableau.cfg | violated  3 | violated Prop 2 |
| verdict-mismatch | community-irontla | ExceptOffDomain.tla | ExceptOffDomain.cfg | violated Inv 2 | ok  1 |
| verdict-mismatch | community-irontla | LargeLiveness.tla | LargeLiveness.cfg | timeout   | ok  110000 |
| verdict-mismatch | community-irontla | ConstraintInvViol.tla | ConstraintInvViol.cfg | ok  2 | violated Safe 2 |
| verdict-mismatch | community-irontla | EuclideanMod.tla | EuclideanMod.cfg | violated TypeOK 2 | ok  4 |
| distinct-mismatch | community-irontla | StutterUnionNat.tla | StutterUnionNat.cfg | ok  1 | ok  4 |
| verdict-mismatch | community-kafka-tlaplus | kraft_kip_853.tla | kip853_issue1_4_nondisruption.cfg | timeout   | violated NoDisruptiveElection 19 |
| verdict-mismatch | community-kafka-tlaplus | kraft_kip_853.tla | kip853_reconfig_bfs.cfg | timeout   | violated  144 |
| verdict-mismatch | community-kafka-tlaplus | kraft_kip_996.tla | kip996_issue2_lease_deadlock.cfg | timeout   | violated  49 |
| verdict-mismatch | community-kafka-tlaplus | kafka_transactions.tla | kafka_transactions.cfg | ok  0 | violated  12 |
| verdict-mismatch | community-kafka-tlaplus | kafka_transactions.tla | kafka_transactions.cfg | ok  0 | violated  4762 |
| distinct-mismatch | community-linux-formal | DentryAtomic.tla | cas_afs.cfg | ok  0 | ok  438 |
| distinct-mismatch | community-linux-formal | DentryAtomic.tla | cas_afs_put.cfg | ok  0 | ok  1340 |
| distinct-mismatch | community-linux-formal | DentryAtomic.tla | cas_afsmv.cfg | ok  0 | ok  548 |
| distinct-mismatch | community-linux-formal | DentryAtomic.tla | cas_afsmv_put.cfg | ok  0 | ok  2592 |
| distinct-mismatch | community-linux-formal | DentryAtomic.tla | cas_aliash.cfg | ok  0 | ok  668 |
| distinct-mismatch | community-linux-formal | DentryAtomic.tla | cas_cifs.cfg | ok  0 | ok  189 |
| distinct-mismatch | community-linux-formal | DentryAtomic.tla | cas_cifs_look.cfg | ok  0 | ok  134 |
| distinct-mismatch | community-linux-formal | DentryAtomic.tla | cas_cifs_put.cfg | ok  0 | ok  780 |
| distinct-mismatch | community-linux-formal | DentryAtomic.tla | cas_delete.cfg | ok  0 | ok  297 |
| distinct-mismatch | community-linux-formal | DentryAtomic.tla | cas_delete_hold.cfg | ok  0 | ok  162 |
| distinct-mismatch | community-linux-formal | DentryAtomic.tla | cas_delete_lookup.cfg | ok  0 | ok  3483 |
| distinct-mismatch | community-linux-formal | DentryAtomic.tla | cas_discard.cfg | ok  0 | ok  2108 |
| distinct-mismatch | community-linux-formal | DentryAtomic.tla | cas_discard_delete.cfg | ok  0 | ok  2572 |
| distinct-mismatch | community-linux-formal | DentryAtomic.tla | cas_discard_drop.cfg | ok  0 | ok  160 |
| distinct-mismatch | community-linux-formal | DentryAtomic.tla | cas_discard_put.cfg | ok  0 | ok  97 |
| distinct-mismatch | community-linux-formal | DentryAtomic.tla | cas_fuse_put.cfg | ok  0 | ok  236 |
| distinct-mismatch | community-linux-formal | DentryAtomic.tla | cas_fuse_two.cfg | ok  0 | ok  4055 |
| distinct-mismatch | community-linux-formal | DentryAtomic.tla | cas_fuse_walk.cfg | ok  0 | ok  829 |
| distinct-mismatch | community-linux-formal | DentryAtomic.tla | cas_ialias.cfg | ok  0 | ok  3925 |
| distinct-mismatch | community-linux-formal | DentryAtomic.tla | cas_list_kill.cfg | ok  0 | ok  3046 |
| distinct-mismatch | community-linux-formal | DentryAtomic.tla | cas_lookup_drop.cfg | ok  0 | ok  140 |
| distinct-mismatch | community-linux-formal | DentryAtomic.tla | cas_lookup_kill.cfg | ok  0 | ok  1146 |
| distinct-mismatch | community-linux-formal | DentryAtomic.tla | cas_lru.cfg | ok  0 | ok  234 |
| distinct-mismatch | community-linux-formal | DentryAtomic.tla | cas_lru_two.cfg | ok  0 | ok  828 |
| distinct-mismatch | community-linux-formal | DentryAtomic.tla | cas_lru_walk.cfg | ok  0 | ok  444 |
| distinct-mismatch | community-linux-formal | DentryAtomic.tla | cas_many.cfg | ok  0 | ok  272 |
| distinct-mismatch | community-linux-formal | DentryAtomic.tla | cas_nfsmv.cfg | ok  0 | ok  238 |
| distinct-mismatch | community-linux-formal | DentryAtomic.tla | cas_nfsul.cfg | ok  0 | ok  185 |
| distinct-mismatch | community-linux-formal | DentryAtomic.tla | cas_nfsul_look.cfg | ok  0 | ok  130 |
| distinct-mismatch | community-linux-formal | DentryAtomic.tla | cas_nfsul_put.cfg | ok  0 | ok  758 |
| distinct-mismatch | community-linux-formal | DentryAtomic.tla | cas_norcu.cfg | ok  0 | ok  132 |
| distinct-mismatch | community-linux-formal | DentryAtomic.tla | cas_norcu_hold.cfg | ok  0 | ok  1122 |
| distinct-mismatch | community-linux-formal | DentryAtomic.tla | cas_ovl.cfg | ok  0 | ok  495 |
| distinct-mismatch | community-linux-formal | DentryAtomic.tla | cas_parallel.cfg | ok  0 | ok  530 |
| distinct-mismatch | community-linux-formal | DentryAtomic.tla | cas_parallel_del.cfg | ok  0 | ok  809 |
| distinct-mismatch | community-linux-formal | DentryAtomic.tla | cas_parallel_loop.cfg | ok  0 | ok  282 |
| distinct-mismatch | community-linux-formal | DentryAtomic.tla | cas_parallel_loop_lru.cfg | ok  0 | ok  4689 |
| distinct-mismatch | community-linux-formal | DentryAtomic.tla | cas_parent.cfg | ok  0 | ok  285 |
| distinct-mismatch | community-linux-formal | DentryAtomic.tla | cas_parent_twice.cfg | ok  0 | ok  461 |
| distinct-mismatch | community-linux-formal | DentryAtomic.tla | cas_prune.cfg | ok  0 | ok  1552 |
| distinct-mismatch | community-linux-formal | DentryAtomic.tla | cas_retain.cfg | ok  0 | ok  40 |
| distinct-mismatch | community-linux-formal | DentryAtomic.tla | cas_stash_kill.cfg | ok  0 | ok  248 |
| distinct-mismatch | community-linux-formal | DentryAtomic.tla | cas_victim.cfg | ok  0 | ok  1911 |
| distinct-mismatch | community-linux-formal | DentryAtomic.tla | cas_walk_collect.cfg | ok  0 | ok  256 |
| distinct-mismatch | community-linux-formal | DentryAtomic.tla | cas_walk_kill.cfg | ok  0 | ok  1603 |
| distinct-mismatch | community-linux-formal | DentryAtomic.tla | fixed_afs.cfg | ok  0 | ok  483 |
| distinct-mismatch | community-linux-formal | DentryAtomic.tla | fixed_afs_put.cfg | ok  0 | ok  1430 |
| distinct-mismatch | community-linux-formal | DentryAtomic.tla | fixed_afsmv.cfg | ok  0 | ok  595 |
| distinct-mismatch | community-linux-formal | DentryAtomic.tla | fixed_afsmv_put.cfg | ok  0 | ok  2834 |
| distinct-mismatch | community-linux-formal | DentryAtomic.tla | fixed_aliash.cfg | ok  0 | ok  668 |
| distinct-mismatch | community-linux-formal | DentryAtomic.tla | fixed_cifs.cfg | ok  0 | ok  189 |
| distinct-mismatch | community-linux-formal | DentryAtomic.tla | fixed_cifs_look.cfg | ok  0 | ok  134 |
| distinct-mismatch | community-linux-formal | DentryAtomic.tla | fixed_cifs_put.cfg | ok  0 | ok  784 |
| distinct-mismatch | community-linux-formal | DentryAtomic.tla | fixed_delete.cfg | ok  0 | ok  296 |
| distinct-mismatch | community-linux-formal | DentryAtomic.tla | fixed_delete_hold.cfg | ok  0 | ok  162 |
| distinct-mismatch | community-linux-formal | DentryAtomic.tla | fixed_delete_lookup.cfg | ok  0 | ok  3554 |
| distinct-mismatch | community-linux-formal | DentryAtomic.tla | fixed_discard.cfg | ok  0 | ok  2302 |
| distinct-mismatch | community-linux-formal | DentryAtomic.tla | fixed_discard_delete.cfg | ok  0 | ok  2914 |
| distinct-mismatch | community-linux-formal | DentryAtomic.tla | fixed_discard_drop.cfg | ok  0 | ok  160 |
| distinct-mismatch | community-linux-formal | DentryAtomic.tla | fixed_discard_put.cfg | ok  0 | ok  97 |
| distinct-mismatch | community-linux-formal | DentryAtomic.tla | fixed_fuse_put.cfg | ok  0 | ok  236 |
| distinct-mismatch | community-linux-formal | DentryAtomic.tla | fixed_fuse_two.cfg | ok  0 | ok  4606 |
| distinct-mismatch | community-linux-formal | DentryAtomic.tla | fixed_fuse_walk.cfg | ok  0 | ok  935 |
| distinct-mismatch | community-linux-formal | DentryAtomic.tla | fixed_ialias.cfg | ok  0 | ok  3925 |
| distinct-mismatch | community-linux-formal | DentryAtomic.tla | fixed_list_kill.cfg | ok  0 | ok  3428 |
| distinct-mismatch | community-linux-formal | DentryAtomic.tla | fixed_lookup_drop.cfg | ok  0 | ok  140 |
| distinct-mismatch | community-linux-formal | DentryAtomic.tla | fixed_lookup_kill.cfg | ok  0 | ok  1146 |
| distinct-mismatch | community-linux-formal | DentryAtomic.tla | fixed_lru.cfg | ok  0 | ok  234 |
| distinct-mismatch | community-linux-formal | DentryAtomic.tla | fixed_lru_two.cfg | ok  0 | ok  828 |
| distinct-mismatch | community-linux-formal | DentryAtomic.tla | fixed_lru_walk.cfg | ok  0 | ok  467 |
| distinct-mismatch | community-linux-formal | DentryAtomic.tla | fixed_many.cfg | ok  0 | ok  272 |
| distinct-mismatch | community-linux-formal | DentryAtomic.tla | fixed_negpolicy.cfg | ok  0 | ok  4363 |
| distinct-mismatch | community-linux-formal | DentryAtomic.tla | fixed_nfsmv.cfg | ok  0 | ok  241 |
| distinct-mismatch | community-linux-formal | DentryAtomic.tla | fixed_nfsul.cfg | ok  0 | ok  186 |
| distinct-mismatch | community-linux-formal | DentryAtomic.tla | fixed_nfsul_look.cfg | ok  0 | ok  130 |
| distinct-mismatch | community-linux-formal | DentryAtomic.tla | fixed_nfsul_put.cfg | ok  0 | ok  764 |
| distinct-mismatch | community-linux-formal | DentryAtomic.tla | fixed_norcu.cfg | ok  0 | ok  132 |
| distinct-mismatch | community-linux-formal | DentryAtomic.tla | fixed_norcu_hold.cfg | ok  0 | ok  1122 |
| distinct-mismatch | community-linux-formal | DentryAtomic.tla | fixed_ovl.cfg | ok  0 | ok  539 |
| distinct-mismatch | community-linux-formal | DentryAtomic.tla | fixed_parallel.cfg | ok  0 | ok  576 |
| distinct-mismatch | community-linux-formal | DentryAtomic.tla | fixed_parallel_del.cfg | ok  0 | ok  852 |
| distinct-mismatch | community-linux-formal | DentryAtomic.tla | fixed_parallel_loop.cfg | ok  0 | ok  305 |
| distinct-mismatch | community-linux-formal | DentryAtomic.tla | fixed_parallel_loop_lru.cfg | ok  0 | ok  5054 |
| distinct-mismatch | community-linux-formal | DentryAtomic.tla | fixed_parent.cfg | ok  0 | ok  285 |
| distinct-mismatch | community-linux-formal | DentryAtomic.tla | fixed_parent_twice.cfg | ok  0 | ok  507 |
| distinct-mismatch | community-linux-formal | DentryAtomic.tla | fixed_pinned.cfg | ok  0 | ok  3204 |
| distinct-mismatch | community-linux-formal | DentryAtomic.tla | fixed_prune.cfg | ok  0 | ok  1702 |
| distinct-mismatch | community-linux-formal | DentryAtomic.tla | fixed_retain.cfg | ok  0 | ok  40 |
| distinct-mismatch | community-linux-formal | DentryAtomic.tla | fixed_stash_kill.cfg | ok  0 | ok  271 |
| distinct-mismatch | community-linux-formal | DentryAtomic.tla | fixed_victim.cfg | ok  0 | ok  1911 |
| distinct-mismatch | community-linux-formal | DentryAtomic.tla | fixed_walk_collect.cfg | ok  0 | ok  279 |
| distinct-mismatch | community-linux-formal | DentryAtomic.tla | fixed_walk_kill.cfg | ok  0 | ok  1753 |
| distinct-mismatch | community-linux-formal | DentryAtomic.tla | full_afs.cfg | ok  0 | ok  340 |
| distinct-mismatch | community-linux-formal | DentryAtomic.tla | full_delete.cfg | ok  0 | ok  208 |
| distinct-mismatch | community-linux-formal | DentryAtomic.tla | full_lru.cfg | ok  0 | ok  220 |
| distinct-mismatch | community-linux-formal | DentryAtomic.tla | full_lru_two.cfg | ok  0 | ok  772 |
| distinct-mismatch | community-linux-formal | DentryAtomic.tla | full_no_fuse_freeze.cfg | ok  0 | ok  223 |
| distinct-mismatch | community-linux-formal | DentryAtomic.tla | full_walk_collect.cfg | ok  0 | ok  231 |
| verdict-mismatch | community-linux-formal | DentryAtomic.tla | imb_a_fuse.cfg | ok  0 | violated FreezeHeld 66 |
| verdict-mismatch | community-linux-formal | DentryAtomic.tla | imb_a_fuse_busy.cfg | ok  0 | violated Reaped 104 |
| verdict-mismatch | community-linux-formal | DentryAtomic.tla | imb_a_lru.cfg | ok  0 | violated FreezeHeld 171 |
| verdict-mismatch | community-linux-formal | DentryAtomic.tla | imb_a_lru_busy.cfg | ok  0 | violated NotLost 268 |
| verdict-mismatch | community-linux-formal | DentryAtomic.tla | imb_b_fuse.cfg | ok  0 | violated ImbWarned 67 |
| verdict-mismatch | community-linux-formal | DentryAtomic.tla | imb_b_fuse_count.cfg | ok  0 | violated ImbRestored 67 |
| verdict-mismatch | community-linux-formal | DentryAtomic.tla | imb_b_lookup.cfg | ok  0 | violated FreezeHeld 434 |
| verdict-mismatch | community-linux-formal | DentryAtomic.tla | imb_c_kill.cfg | ok  0 | violated NoRefOnDead 1667 |
| verdict-mismatch | community-linux-formal | DentryAtomic.tla | imb_c_lookup.cfg | ok  0 | violated HeldCounted 24 |
| verdict-mismatch | community-linux-formal | DentryAtomic.tla | imb_c_lookup_kill.cfg | ok  0 | violated NoRefOnDead 736 |
| verdict-mismatch | community-linux-formal | DentryAtomic.tla | imb_c_walk.cfg | ok  0 | violated HeldCounted 21 |
| distinct-mismatch | community-linux-formal | DentryAtomic.tla | imb_cond_a_fuse.cfg | ok  0 | ok  122 |
| distinct-mismatch | community-linux-formal | DentryAtomic.tla | imb_cond_a_lru.cfg | ok  0 | ok  376 |
| distinct-mismatch | community-linux-formal | DentryAtomic.tla | imb_cond_b_fuse.cfg | ok  0 | ok  122 |
| distinct-mismatch | community-linux-formal | DentryAtomic.tla | imb_cond_b_lookup.cfg | ok  0 | ok  1882 |
| distinct-mismatch | community-linux-formal | DentryAtomic.tla | imb_cond_b_walk.cfg | ok  0 | ok  2694 |
| distinct-mismatch | community-linux-formal | DentryAtomic.tla | imb_cond_c_kill.cfg | ok  0 | ok  3230 |
| distinct-mismatch | community-linux-formal | DentryAtomic.tla | imb_cond_c_lookup.cfg | ok  0 | ok  52 |
| distinct-mismatch | community-linux-formal | DentryAtomic.tla | imb_cond_c_lookup_kill.cfg | ok  0 | ok  1032 |
| distinct-mismatch | community-linux-formal | DentryAtomic.tla | imb_cond_c_walk.cfg | ok  0 | ok  64 |
| distinct-mismatch | community-linux-formal | DentryAtomic.tla | imb_cond_dead.cfg | ok  0 | ok  96 |
| verdict-mismatch | community-linux-formal | DentryAtomic.tla | imb_cond_theft.cfg | ok  0 | violated HeldCounted 5 |
| verdict-mismatch | community-linux-formal | DentryAtomic.tla | imb_d_count.cfg | ok  0 | violated ImbRestored 83 |
| verdict-mismatch | community-linux-formal | DentryAtomic.tla | imb_d_walk.cfg | ok  0 | violated NoBalancedWarn 57 |
| distinct-mismatch | community-linux-formal | DentryAtomic.tla | imb_dead.cfg | ok  0 | ok  106 |
| distinct-mismatch | community-linux-formal | DentryAtomic.tla | imb_lock_a_fuse.cfg | ok  0 | ok  153 |
| distinct-mismatch | community-linux-formal | DentryAtomic.tla | imb_lock_a_lru.cfg | ok  0 | ok  429 |
| distinct-mismatch | community-linux-formal | DentryAtomic.tla | imb_lock_b_fuse.cfg | ok  0 | ok  138 |
| verdict-mismatch | community-linux-formal | DentryAtomic.tla | imb_lock_c_kill.cfg | ok  0 | violated NoRefOnDead 3105 |
| verdict-mismatch | community-linux-formal | DentryAtomic.tla | imb_lock_c_lookup.cfg | ok  0 | violated HeldCounted 42 |
| verdict-mismatch | community-linux-formal | DentryAtomic.tla | imb_lock_c_walk.cfg | ok  0 | violated HeldCounted 44 |
| distinct-mismatch | community-linux-formal | DentryAtomic.tla | imb_lock_d_count.cfg | ok  0 | ok  114 |
