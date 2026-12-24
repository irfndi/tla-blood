# tla-blood benchmark results

Raw: 3310/6623 cases produce ok/violated (50.0%), elapsed 707s, everystate=on.
Valid-input oracle (everystate returns ok/violated): 2339/3253 produce a verdict (71.9%); exact match (verdict, invariant name, distinct count): 1436/3253 (44.1%).

| source | cases | pass | violated | error | timeout | es compared | match | mismatch | es-error (tb ok) |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| community-blockingqueue | 10 | 2 | 0 | 4 | 4 | 8 | 3 | 2 | 1 |
| community-bookkeeper-tlaplus | 4 | 0 | 0 | 1 | 3 | 4 | 0 | 3 | 0 |
| community-ceph-consensus | 11 | 0 | 0 | 6 | 5 | 11 | 3 | 2 | 0 |
| community-ewd998 | 9 | 5 | 1 | 4 | 0 | 8 | 4 | 1 | 0 |
| community-fpaxos-tlaplus | 1 | 0 | 0 | 1 | 0 | 0 | 0 | 0 | 0 |
| community-fuzztla | 1404 | 873 | 712 | 523 | 8 | 839 | 426 | 195 | 258 |
| community-irontla | 74 | 60 | 17 | 12 | 2 | 67 | 47 | 15 | 0 |
| community-jolt-tla | 10 | 0 | 0 | 10 | 0 | 10 | 0 | 0 | 0 |
| community-kafka-tlaplus | 35 | 3 | 0 | 0 | 32 | 35 | 29 | 6 | 0 |
| community-linux-formal | 2208 | 919 | 14 | 1144 | 145 | 1067 | 40 | 1024 | 0 |
| community-mongodb-tla | 13 | 1 | 0 | 11 | 1 | 8 | 1 | 1 | 0 |
| community-paxos-simple | 2 | 0 | 0 | 1 | 1 | 2 | 1 | 0 | 0 |
| community-pragmatic-formal | 31 | 0 | 0 | 3 | 28 | 29 | 8 | 20 | 0 |
| community-radix-tree | 5 | 2 | 0 | 3 | 0 | 5 | 0 | 2 | 0 |
| community-raft-tlaplus | 9 | 0 | 0 | 0 | 9 | 9 | 8 | 1 | 0 |
| community-s3-wal-tlaplus | 15 | 0 | 0 | 13 | 2 | 15 | 2 | 0 | 0 |
| community-table-formats-tlaplus | 2 | 0 | 0 | 0 | 2 | 2 | 2 | 0 | 0 |
| community-tezedge | 19 | 0 | 0 | 10 | 9 | 18 | 2 | 7 | 0 |
| community-tidb-tlaplus | 24 | 12 | 0 | 6 | 6 | 24 | 2 | 16 | 0 |
| community-tlaplus-communitymodules | 4 | 1 | 0 | 2 | 1 | 3 | 2 | 0 | 0 |
| community-tlaplus-specs | 2 | 0 | 0 | 1 | 1 | 2 | 0 | 1 | 0 |
| community-tlx | 692 | 367 | 178 | 286 | 39 | 551 | 220 | 137 | 51 |
| community-vsr-tlaplus | 18 | 4 | 0 | 11 | 3 | 7 | 3 | 4 | 0 |
| everystate | 107 | 75 | 21 | 30 | 2 | 90 | 50 | 20 | 7 |
| tla-ts | 719 | 406 | 158 | 270 | 43 | 533 | 281 | 118 | 48 |
| tlaplus | 724 | 349 | 119 | 299 | 76 | 629 | 238 | 144 | 43 |
| tlaplus-examples | 242 | 78 | 14 | 92 | 72 | 240 | 93 | 56 | 1 |
| workspace-aetherdex | 23 | 17 | 13 | 0 | 6 | 23 | 18 | 5 | 0 |
| workspace-beam-clmm | 1 | 0 | 0 | 0 | 1 | 1 | 0 | 1 | 0 |
| workspace-goflux | 5 | 2 | 1 | 0 | 3 | 5 | 2 | 3 | 0 |
| workspace-meets-match | 1 | 1 | 0 | 0 | 0 | 1 | 1 | 0 | 0 |
| workspace-nexus-arc | 9 | 7 | 6 | 0 | 2 | 9 | 8 | 1 | 0 |
| workspace-open-polymarket | 5 | 5 | 2 | 0 | 0 | 5 | 5 | 0 | 0 |
| workspace-perpflip | 19 | 7 | 5 | 0 | 12 | 19 | 7 | 12 | 0 |
| workspace-prism-liquidity-agent | 166 | 114 | 87 | 8 | 44 | 158 | 109 | 49 | 0 |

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
| verdict-mismatch | community-bookkeeper-tlaplus | BookKeeperProtocolWithLimbo.tla | BookKeeperProtocolWithLimbo.cfg | timeout   | setup-error  None |
| verdict-mismatch | community-bookkeeper-tlaplus | BookKeeperProtocol_v4_13.tla | BookKeeperProtocol_v4_13.cfg | timeout   | violated  115 |
| verdict-mismatch | community-ceph-consensus | ceph.tla | tlc.cfg | timeout   | setup-error  None |
| verdict-mismatch | community-ceph-consensus | MC.tla | MC.cfg | timeout   | violated  1726 |
| verdict-mismatch | community-ewd998 | SmokeEWD998.tla | SmokeEWD998.cfg | ok  0 | timeout   |
| verdict-mismatch | community-fuzztla | Repro.tla | Repro.cfg | ok  0 | timeout   |
| verdict-mismatch | community-fuzztla | ReproVariant.tla | ReproVariant.cfg | ok  0 | setup-error  None |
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
| verdict-mismatch | community-fuzztla | InfiniteProduct.tla | InfiniteProduct.cfg | violated  3 | setup-error  None |
| verdict-mismatch | community-fuzztla | LabelledLetOperator.tla | LabelledLetOperator.cfg | ok  0 | violated  3 |
| verdict-mismatch | community-fuzztla | PrimedDefinition.tla | PrimedDefinition.cfg | ok  1 | violated  3 |
| verdict-mismatch | community-fuzztla | PrimedDefinition.tla | PrimedDefinition.cfg | ok  1 | violated  3 |
| verdict-mismatch | community-fuzztla | ExceptApply.tla | ExceptApply.cfg | violated Inv 1 | ok  1 |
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
| name-mismatch | community-fuzztla | ExceptOutside.tla | ExceptOutside.cfg | violated Inv 1 | violated  3 |
| name-mismatch | community-fuzztla | ExceptOutside.tla | ExceptOutside.cfg | violated Inv 1 | violated  3 |
| name-mismatch | community-fuzztla | ExceptOutside.tla | ExceptOutside.cfg | violated Inv 1 | violated  3 |
| verdict-mismatch | community-fuzztla | EnabledInit.tla | EnabledInit.cfg | violated Inv 1 | invariant-init Inv 1 |
| name-mismatch | community-fuzztla | StepProperty.tla | StepProperty.cfg | violated  3 | violated Prop 2 |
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
| verdict-mismatch | community-fuzztla | FoldFilter.tla | FoldFilter.cfg | ok  1 | setup-error  None |
| verdict-mismatch | community-fuzztla | FoldFilter.tla | FoldFilter.cfg | ok  1 | setup-error  None |
| verdict-mismatch | community-fuzztla | FoldFilter.tla | FoldFilter.cfg | ok  1 | setup-error  None |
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
| verdict-mismatch | community-fuzztla | ConstFalseFun.tla | ConstFalseFun.cfg | violated Inv 1 | setup-error  None |
| verdict-mismatch | community-fuzztla | ConstFalseFun.tla | ConstFalseFun.cfg | violated Inv 1 | setup-error  None |
| verdict-mismatch | community-fuzztla | ConstFalseFun.tla | ConstFalseFun.cfg | violated Inv 1 | setup-error  None |
| verdict-mismatch | community-fuzztla | ConstFalseFun.tla | ConstFalseFun.cfg | violated Inv 1 | setup-error  None |
| verdict-mismatch | community-fuzztla | ConstFalseFun.tla | ConstFalseFun.cfg | violated Inv 1 | setup-error  None |
| verdict-mismatch | community-fuzztla | ConstFalseFun.tla | ConstFalseFun.cfg | violated Inv 1 | setup-error  None |
| verdict-mismatch | community-fuzztla | ConstFalseFun.tla | ConstFalseFun.cfg | violated Inv 1 | setup-error  None |
| verdict-mismatch | community-fuzztla | ConstFalseFun.tla | ConstFalseFun.cfg | violated Inv 1 | setup-error  None |
| verdict-mismatch | community-fuzztla | ConstFalseFun.tla | ConstFalseFun.cfg | violated Inv 1 | setup-error  None |
| verdict-mismatch | community-fuzztla | ConstFalseFun.tla | ConstFalseFun.cfg | violated Inv 1 | setup-error  None |
| verdict-mismatch | community-fuzztla | BoxWf.tla | BoxWf.cfg | violated Inv 1 | invariant-init Inv 1 |
| verdict-mismatch | community-fuzztla | FalseOperator.tla | FalseOperator.cfg | violated Prop 3 | setup-error  None |
| verdict-mismatch | community-fuzztla | FalseOperator.tla | FalseOperator.cfg | violated Prop 3 | setup-error  None |
| verdict-mismatch | community-fuzztla | FalseOperator.tla | FalseOperator.cfg | violated Prop 3 | setup-error  None |
| verdict-mismatch | community-fuzztla | FalseOperator.tla | FalseOperator.cfg | violated Prop 3 | setup-error  None |
