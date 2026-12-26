# tla-blood benchmark results

Raw: 2224/6623 cases produce ok/violated (33.6%), elapsed 781s, everystate=on.
Valid-input oracle (everystate returns ok/violated): 1587/3283 produce a verdict (48.3%); exact match (verdict, invariant name, distinct count): 1332/3283 (40.6%).

| source | cases | pass | violated | error | timeout | es compared | match | mismatch | es-error (tb ok) |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| community-blockingqueue | 10 | 2 | 0 | 4 | 4 | 3 | 1 | 2 | 1 |
| community-bookkeeper-tlaplus | 4 | 0 | 0 | 1 | 3 | 2 | 0 | 2 | 0 |
| community-ceph-consensus | 11 | 0 | 0 | 6 | 5 | 1 | 0 | 1 | 0 |
| community-ewd998 | 9 | 3 | 1 | 6 | 0 | 6 | 3 | 0 | 0 |
| community-fpaxos-tlaplus | 1 | 0 | 0 | 1 | 0 | 0 | 0 | 0 | 0 |
| community-fuzztla | 1404 | 869 | 713 | 527 | 8 | 629 | 426 | 54 | 257 |
| community-irontla | 74 | 59 | 18 | 14 | 1 | 53 | 44 | 6 | 0 |
| community-jolt-tla | 10 | 0 | 0 | 10 | 0 | 0 | 0 | 0 | 0 |
| community-kafka-tlaplus | 35 | 1 | 1 | 6 | 28 | 7 | 1 | 4 | 0 |
| community-linux-formal | 2208 | 21 | 14 | 1144 | 1043 | 797 | 14 | 783 | 0 |
| community-mongodb-tla | 13 | 0 | 0 | 12 | 1 | 1 | 0 | 0 | 0 |
| community-paxos-simple | 2 | 0 | 0 | 1 | 1 | 0 | 0 | 0 | 0 |
| community-pragmatic-formal | 31 | 0 | 0 | 3 | 28 | 17 | 0 | 17 | 0 |
| community-radix-tree | 5 | 0 | 0 | 5 | 0 | 0 | 0 | 0 | 0 |
| community-raft-tlaplus | 9 | 0 | 0 | 0 | 9 | 0 | 0 | 0 | 0 |
| community-s3-wal-tlaplus | 15 | 0 | 0 | 14 | 1 | 0 | 0 | 0 | 0 |
| community-table-formats-tlaplus | 2 | 0 | 0 | 0 | 2 | 0 | 0 | 0 | 0 |
| community-tezedge | 19 | 0 | 0 | 10 | 9 | 0 | 0 | 0 | 0 |
| community-tidb-tlaplus | 24 | 0 | 0 | 15 | 9 | 9 | 0 | 4 | 0 |
| community-tlaplus-communitymodules | 4 | 1 | 0 | 3 | 0 | 2 | 1 | 0 | 0 |
| community-tlaplus-specs | 2 | 0 | 0 | 1 | 1 | 2 | 0 | 1 | 0 |
| community-tlx | 692 | 357 | 178 | 299 | 36 | 390 | 205 | 98 | 49 |
| community-vsr-tlaplus | 18 | 0 | 0 | 11 | 7 | 0 | 0 | 0 | 0 |
| everystate | 107 | 56 | 21 | 49 | 2 | 76 | 41 | 7 | 3 |
| tla-ts | 719 | 373 | 148 | 306 | 40 | 452 | 253 | 93 | 41 |
| tlaplus | 724 | 259 | 119 | 396 | 69 | 496 | 158 | 88 | 28 |
| tlaplus-examples | 242 | 69 | 15 | 103 | 70 | 140 | 43 | 47 | 0 |
| workspace-aetherdex | 23 | 17 | 13 | 0 | 6 | 22 | 17 | 5 | 0 |
| workspace-beam-clmm | 1 | 0 | 0 | 0 | 1 | 1 | 0 | 1 | 0 |
| workspace-goflux | 5 | 2 | 1 | 0 | 3 | 5 | 2 | 3 | 0 |
| workspace-meets-match | 1 | 1 | 0 | 0 | 0 | 1 | 1 | 0 | 0 |
| workspace-nexus-arc | 9 | 7 | 6 | 0 | 2 | 8 | 7 | 1 | 0 |
| workspace-open-polymarket | 5 | 5 | 2 | 0 | 0 | 5 | 5 | 0 | 0 |
| workspace-perpflip | 19 | 7 | 5 | 0 | 12 | 19 | 7 | 12 | 0 |
| workspace-prism-liquidity-agent | 166 | 115 | 88 | 8 | 43 | 139 | 103 | 36 | 0 |

## Failure groups (tla-blood errors, normalised)

| count | error | sources | minimal repro |
|---:|---|---|---|
| 225 | unknown operator 'Init' for Init | tlaplus(96), tla-ts(46), community-tlx(33), everystate(17), tlaplus-examples(15), community-radix-tree(5), community-fuzztla(3), community-tezedge(3), community-tlaplus-communitymodules(2), community-ewd998(1), community-mongodb-tla(1), community-paxos-simple(1), community-s3-wal-tlaplus(1), community-tidb-tlaplus(1) | `corpus/community-ewd998/F.tla` + `corpus/community-ewd998/F.cfg` |
| 205 | unknown identifier 'Monitors' | community-fuzztla(64), tlaplus(44), community-tlx(35), tla-ts(26), tlaplus-examples(17), everystate(7), community-jolt-tla(2), community-s3-wal-tlaplus(2), community-tezedge(2), community-ceph-consensus(1), community-ewd998(1), community-irontla(1), community-linux-formal(1), community-mongodb-tla(1), community-tidb-tlaplus(1) | `corpus/community-ceph-consensus/apalache-version/ceph.tla` + `corpus/community-ceph-consensus/apalache-version/ceph.cfg` |
| 157 | tuple index 1 out of bounds | community-fuzztla(147), community-tlx(8), everystate(1), tla-ts(1) | `corpus/community-fuzztla/regression-tests/TLC/tlc-010-repro/FuzzInput.tla` + `corpus/community-fuzztla/regression-tests/TLC/tlc-010-repro/FuzzInput.cfg` |
| 108 | unknown invariant 'MaxDiameter' | community-tlx(54), tlaplus(20), tla-ts(16), community-jolt-tla(8), tlaplus-examples(7), everystate(2), community-ewd998(1) | `corpus/community-ewd998/APEWD998.tla` + `corpus/community-ewd998/APEWD998.cfg` |
| 53 | CASE has no matching arm | community-fuzztla(53) | `corpus/community-fuzztla/regression-tests/everystate/everystate-003-repro/AngleStutter.tla` + `corpus/community-fuzztla/regression-tests/everystate/everystate-003-repro/AngleStutter.cfg` |
| 52 | unknown operator 'CBORDeserialize' | tlaplus(15), community-tlx(11), community-kafka-tlaplus(6), tlaplus-examples(6), community-fuzztla(5), tla-ts(4), community-irontla(2), everystate(2), community-blockingqueue(1) | `corpus/community-blockingqueue/BlockingQueueJpfTrace.tla` + `corpus/community-blockingqueue/BlockingQueueJpfTrace.cfg` |
| 46 | CHOOSE found no satisfying value | community-fuzztla(38), community-tlx(4), tla-ts(2), tlaplus(2) | `corpus/community-fuzztla/regression-tests/TLC/tlc-001-repro2/LazyFunctionChoose.tla` + `corpus/community-fuzztla/regression-tests/TLC/tlc-001-repro2/LazyFunctionChoose.cfg` |
| 45 | division by zero | community-tlx(23), community-fuzztla(18), everystate(2), tla-ts(2) | `corpus/community-fuzztla/regression-tests/TLC/tlc-026-repro/InitReplay.tla` + `corpus/community-fuzztla/regression-tests/TLC/tlc-026-repro/InitReplay.cfg` |
| 40 | @@ requires functions | community-tidb-tlaplus(13), community-s3-wal-tlaplus(9), community-tlx(9), tla-ts(5), everystate(2), community-bookkeeper-tlaplus(1), tlaplus-examples(1) | `corpus/community-bookkeeper-tlaplus/LedgerChaining.tla` + `corpus/community-bookkeeper-tlaplus/LedgerChaining.cfg` |
| 35 | quantifier domain must be a set | community-fuzztla(20), tlaplus(11), tla-ts(3), community-tezedge(1) | `corpus/community-fuzztla/regression-tests/TLC/tlc-021-repro/TraceRecovery.tla` + `corpus/community-fuzztla/regression-tests/TLC/tlc-021-repro/TraceRecovery.cfg` |
| 32 | unknown operator 'Next' for Next | tlaplus(17), tla-ts(8), tlaplus-examples(4), community-tlx(2), community-pragmatic-formal(1) | `corpus/community-pragmatic-formal/business-logic/enterprise-architect/principal.tla` + `corpus/community-pragmatic-formal/business-logic/enterprise-architect/principal.cfg` |
| 31 | function set domain must be a set | community-fuzztla(31) | `corpus/community-fuzztla/regression-tests/irontla/irontla-024-repro/FcnSetState.tla` + `corpus/community-fuzztla/regression-tests/irontla/irontla-024-repro/FcnSetState.cfg` |
| 27 | \o requires sequences | community-tlx(11), community-ceph-consensus(5), tla-ts(4), tlaplus-examples(4), community-fuzztla(1), community-irontla(1), tlaplus(1) | `corpus/community-ceph-consensus/results/old_versions/version-0/paxos.tla` + `corpus/community-ceph-consensus/results/old_versions/version-0/paxos.cfg` |
| 27 | function application: key not in domain | community-fuzztla(24), community-tlx(2), tla-ts(1) | `corpus/community-fuzztla/regression-tests/everystate/everystate-004-repro/InitError.tla` + `corpus/community-fuzztla/regression-tests/everystate/everystate-004-repro/InitError.cfg` |
| 27 | primed variable 'x' is not bound | tlaplus(9), tla-ts(7), community-fuzztla(6), tlaplus-examples(3), community-tlx(2) | `corpus/community-fuzztla/regression-tests/irontla/irontla-035-v11/InfiniteInit.tla` + `corpus/community-fuzztla/regression-tests/irontla/irontla-035-v11/InfiniteInit.cfg` |
| 26 | UNCHANGED applies to a state variable | community-fuzztla(20), tla-ts(4), community-irontla(1), tlaplus-examples(1) | `corpus/community-fuzztla/regression-tests/TLC/tlc-012-repro/FuzzInput.tla` + `corpus/community-fuzztla/regression-tests/TLC/tlc-012-repro/FuzzInput.cfg` |
| 26 | SUBSET of a set with more than 16 elements is too large | community-fuzztla(14), tlaplus(8), community-tlx(1), everystate(1), tla-ts(1), tlaplus-examples(1) | `corpus/community-fuzztla/regression-tests/irontla/irontla-020-v2/SubsetBound.tla` + `corpus/community-fuzztla/regression-tests/irontla/irontla-020-v2/SubsetBound.cfg` |
| 25 | Head of empty sequence | community-fuzztla(24), community-tlx(1) | `corpus/community-fuzztla/regression-tests/TLC/tlc-002-repro/FuzzInput.tla` + `corpus/community-fuzztla/regression-tests/TLC/tlc-002-repro/FuzzInput.cfg` |
| 25 | Assertion failed | tlaplus(17), tla-ts(5), community-tlx(3) | `corpus/community-tlx/tests/specs/EK4.tla` + `corpus/community-tlx/tests/specs/EK4b.cfg` |
| 24 | arithmetic requires integers | everystate(7), tlaplus(7), community-tlx(6), tlaplus-examples(2), community-fuzztla(1), tla-ts(1) | `corpus/community-fuzztla/regression-tests/manyan/manyan-034-v4/BoundSegv.tla` + `corpus/community-fuzztla/regression-tests/manyan/manyan-034-v4/BoundSegv.cfg` |
| 21 | parse error at line 31: expected '\in', found ':' | tlaplus(12), tla-ts(5), everystate(2), tlaplus-examples(2) | `corpus/everystate/test/regress/Labels.tla` + `corpus/everystate/test/regress/Labels.cfg` |
| 20 | record set field 'a' must be a set | community-tlx(11), community-fuzztla(3), tlaplus(3), tla-ts(2), tlaplus-examples(1) | `corpus/community-fuzztla/regression-tests/irontla/irontla-036-v13/InfiniteProduct.tla` + `corpus/community-fuzztla/regression-tests/irontla/irontla-036-v13/InfiniteProduct.cfg` |
| 19 | parse error at line 7: unexpected token ',' at top level | tlaplus(8), tlaplus-examples(7), tla-ts(2), community-fuzztla(1), community-tlx(1) | `corpus/community-fuzztla/regression-tests/manyan/manyan-037-v3/FairnessSubscript.tla` + `corpus/community-fuzztla/regression-tests/manyan/manyan-037-v3/FairnessSubscript.cfg` |
| 18 | unknown VIEW operator 'View' | community-tlx(15), tla-ts(2), community-blockingqueue(1) | `corpus/community-blockingqueue/SimBlockingQueue.tla` + `corpus/community-blockingqueue/SimBlockingQueue.cfg` |
| 17 | function set codomain must be a set | tlaplus-examples(5), community-fuzztla(4), community-ewd998(2), tla-ts(2), tlaplus(2), community-tlx(1), everystate(1) | `corpus/community-ewd998/MCAsyncTerminationDetection.tla` + `corpus/community-ewd998/MCAsyncTerminationDetection.cfg` |
| 16 | \X requires sets | community-fuzztla(8), tlaplus(4), tla-ts(3), community-tlx(1) | `corpus/community-fuzztla/regression-tests/irontla/irontla-036-repro/InfiniteProduct.tla` + `corpus/community-fuzztla/regression-tests/irontla/irontla-036-repro/InfiniteProduct.cfg` |
| 16 | DOMAIN requires a function, record or sequence | community-fuzztla(11), tla-ts(2), tlaplus-examples(2), community-tlx(1) | `corpus/community-fuzztla/regression-tests/manyan/manyan-032-repro/VariantSegv.tla` + `corpus/community-fuzztla/regression-tests/manyan/manyan-032-repro/VariantSegv.cfg` |
| 16 | 'B' takes 0 arguments, got 2 | tlaplus(11), community-tlx(4), everystate(1) | `corpus/community-tlx/proofs/symmetry/Override.tla` + `corpus/community-tlx/proofs/symmetry/Override.cfg` |
| 15 | parse error at line 3: unexpected symbol '\X' | tlaplus(11), tla-ts(2), tlaplus-examples(2) | `corpus/tla-ts/packages/tla-ts/tests/fixtures/cli-output/PrefixProduct.tla` + `corpus/tla-ts/packages/tla-ts/tests/fixtures/cli-output/PrefixProduct.cfg` |
| 14 | operator 'Keep' expects 2 arguments | tlaplus(6), tla-ts(4), community-tezedge(3), community-fuzztla(1) | `corpus/community-fuzztla/regression-tests/tlc-performance/tlc-performance-001-repro/FuzzInput.tla` + `corpus/community-fuzztla/regression-tests/tlc-performance/tlc-performance-001-repro/FuzzInput.cfg` |
| 14 | unknown property 'BoxTypeOK' | tlaplus(14) | `corpus/tlaplus/tlatools/org.lamport.tlatools/test-model/Github1394.tla` + `corpus/tlaplus/tlatools/org.lamport.tlatools/test-model/Github1394a.cfg` |
| 13 | Len requires a sequence | tlaplus(8), tla-ts(3), community-mongodb-tla(1), community-tlx(1) | `corpus/community-mongodb-tla/MultiShardTxn/ClientCentricTests.tla` + `corpus/community-mongodb-tla/MultiShardTxn/ClientCentricTests.cfg` |
| 12 | unknown CONSTRAINT operator 'StateConstraint' | tla-ts(11), community-mongodb-tla(1) | `corpus/community-mongodb-tla/MultiShardTxn/MultiShardTxn.tla` + `corpus/community-mongodb-tla/MultiShardTxn/MultiShardTxn.cfg` |
| 11 | variable 'TraceExp' is not assigned | tla-ts(3), community-tlx(2), everystate(2), community-blockingqueue(1), community-mongodb-tla(1), community-tezedge(1), tlaplus-examples(1) | `corpus/community-blockingqueue/SpecTE.tla` + `corpus/community-blockingqueue/SpecTE.cfg` |
| 11 | Seq(S) is an infinite set; only membership is supported | community-fuzztla(3), community-tlx(3), tlaplus-examples(3), tlaplus(2) | `corpus/community-fuzztla/regression-tests/irontla/irontla-036-v18/Remaining.tla` + `corpus/community-fuzztla/regression-tests/irontla/irontla-036-v18/Remaining.cfg` |
| 11 | bag operation requires a bag | tlaplus(10), community-tlx(1) | `corpus/community-tlx/tests/specs/BG2.tla` + `corpus/community-tlx/tests/specs/BG2.cfg` |
| 9 | unsupported ! application | tla-ts(5), community-mongodb-tla(2), everystate(2) | `corpus/community-mongodb-tla/MultiShardTxn/MCMultiShardTxn.tla` + `corpus/community-mongodb-tla/MultiShardTxn/MCMultiShardTxn.cfg` |
| 8 | cannot apply a non-function | tlaplus(5), community-fuzztla(1), community-irontla(1), tla-ts(1) | `corpus/community-fuzztla/regression-tests/manyan/manyan-032-v8/VariantSegv.tla` + `corpus/community-fuzztla/regression-tests/manyan/manyan-032-v8/VariantSegv.cfg` |
| 8 |  | community-tlx(4), tla-ts(3), community-irontla(1) | `corpus/community-irontla/tests/fixtures/LargeLiveness.tla` + `corpus/community-irontla/tests/fixtures/LargeLiveness.cfg` |
| 8 | blood trap: utf8_boundary in tla-blood:tla_blood.starts_with at src/lexer.blood:32 | tla-ts(5), tlaplus(3) | `corpus/tla-ts/packages/tla-ts/tests/fixtures/community-overrides/Atoi.tla` + `corpus/tla-ts/packages/tla-ts/tests/fixtures/community-overrides/Atoi.cfg` |
| 7 | tuple EXCEPT index out of bounds | community-fuzztla(4), tla-ts(2), community-tlx(1) | `corpus/community-fuzztla/regression-tests/manyan/manyan-004-v4/ExceptApply.tla` + `corpus/community-fuzztla/regression-tests/manyan/manyan-004-v4/ExceptApply.cfg` |
| 6 | record has no field 'c' | community-tlx(3), community-fuzztla(1), tla-ts(1), tlaplus(1) | `corpus/community-fuzztla/regression-tests/manyan/manyan-005-v6/NextDomain.tla` + `corpus/community-fuzztla/regression-tests/manyan/manyan-005-v6/NextDomain.cfg` |
| 6 | field access requires a record | community-tlx(4), community-linux-formal(1), tla-ts(1) | `corpus/community-linux-formal/kernel/coredump/rendezvous/tla/CorePattern.tla` + `corpus/community-linux-formal/kernel/coredump/rendezvous/tla/CorePattern_fixed.cfg` |
| 6 | parse error at line 6: expected an identifier, found '5' | tlaplus(3), tlaplus-examples(2), community-tlx(1) | `corpus/community-tlx/tests/specs/RL2.tla` + `corpus/community-tlx/tests/specs/RL2.cfg` |
| 5 | negative exponent is not an integer | community-fuzztla(5) | `corpus/community-fuzztla/regression-tests/irontla/irontla-007-v2/ZeroPower.tla` + `corpus/community-fuzztla/regression-tests/irontla/irontla-007-v2/ZeroPower.cfg` |
| 5 | \ requires sets | tlaplus(4), community-fuzztla(1) | `corpus/community-fuzztla/regression-tests/tlx/tlx-013-repro/UnionInit.tla` + `corpus/community-fuzztla/regression-tests/tlx/tlx-013-repro/UnionInit.cfg` |
| 5 | temporal formula nesting is too deep | tlaplus(4), community-tlx(1) | `corpus/community-tlx/tests/specs/LzRecTemporalLoop.tla` + `corpus/community-tlx/tests/specs/LzRecTemporalLoop.cfg` |
| 4 | \in requires a set on the right | community-fuzztla(3), tla-ts(1) | `corpus/community-fuzztla/regression-tests/irontla/irontla-035-v12/InfiniteInit.tla` + `corpus/community-fuzztla/regression-tests/irontla/irontla-035-v12/InfiniteInit.cfg` |
| 4 | unknown SYMMETRY operator 'Symmetry' | community-s3-wal-tlaplus(2), community-tlx(2) | `corpus/community-s3-wal-tlaplus/conflux/ConfluxCheck.tla` + `corpus/community-s3-wal-tlaplus/conflux/Conflux.cfg` |
| 4 | temporal operator [] cannot be evaluated | community-tlx(2), tlaplus(2) | `corpus/community-tlx/tests/specs/TSXPropParam.tla` + `corpus/community-tlx/tests/specs/TSXPropParam.cfg` |
| 3 | blood trap: integer_overflow in tla-blood:tla_blood.eval_op_call at src/eval.blood:1057 | community-fuzztla(2), tla-ts(1) | `corpus/community-fuzztla/regression-tests/manyan/manyan-019-v4/NextLazy.tla` + `corpus/community-fuzztla/regression-tests/manyan/manyan-019-v4/NextLazy.cfg` |
| 3 | /\ requires booleans | community-fuzztla(1), community-tlaplus-communitymodules(1), tla-ts(1) | `corpus/community-fuzztla/regression-tests/tlx/tlx-003-repro/FoldGuard.tla` + `corpus/community-fuzztla/regression-tests/tlx/tlx-003-repro/FoldGuard.cfg` |
| 3 | config error: invalid value for constant 'Foo': expected an identifier, found '8' | community-tlx(2), tla-ts(1) | `corpus/community-tlx/tests/specs/CC1.tla` + `corpus/community-tlx/tests/specs/CC1.cfg` |
| 2 | EXCEPT field update requires a record | community-linux-formal(1), community-tlx(1) | `corpus/community-linux-formal/kernel/coredump/rendezvous/tla/CorePattern.tla` + `corpus/community-linux-formal/kernel/coredump/rendezvous/tla/CorePattern_torn.cfg` |
| 2 | IsInjective requires a function | community-tlx(2) | `corpus/community-tlx/tests/specs/ErrNatives.tla` + `corpus/community-tlx/tests/specs/ErrNatives.cfg` |
| 2 | '@' is only valid inside an EXCEPT update | tla-ts(1), tlaplus(1) | `corpus/tla-ts/packages/tla-ts/tests/fixtures/typed-tier/GridMarks.tla` + `corpus/tla-ts/packages/tla-ts/tests/fixtures/typed-tier/GridMarks.cfg` |
| 2 | parse error at line 44: expected EXCEPT or ]_var, found 'l' | tlaplus(2) | `corpus/tlaplus/general/tests/test12.tla` + `corpus/tlaplus/general/tests/test12.cfg` |
| 1 | blood crash: SIGSEGV (signal 11) addr=0x7ffee1500ed8 (possible stack overflow) | community-blockingqueue(1) | `corpus/community-blockingqueue/BlockingQueuePoisonPill.tla` + `corpus/community-blockingqueue/BlockingQueuePoisonPill.cfg` |
| 1 | temporal operator <> cannot be evaluated | community-fuzztla(1) | `corpus/community-fuzztla/regression-tests/SANY/sany-001-repro/FuzzInput.tla` + `corpus/community-fuzztla/regression-tests/SANY/sany-001-repro/FuzzInput.cfg` |
| 1 | blood crash: SIGSEGV (signal 11) addr=0x7ffc5c37b848 (possible stack overflow) | community-fuzztla(1) | `corpus/community-fuzztla/regression-tests/TLC/tlc-019-repro/PrefixOverflow.tla` + `corpus/community-fuzztla/regression-tests/TLC/tlc-019-repro/PrefixOverflow.cfg` |
| 1 | blood crash: SIGSEGV (signal 11) addr=0x7fff9a850c58 (possible stack overflow) | community-fuzztla(1) | `corpus/community-fuzztla/regression-tests/irontla/irontla-010-repro/ActionDisjunction.tla` + `corpus/community-fuzztla/regression-tests/irontla/irontla-010-repro/ActionDisjunction.cfg` |
| 1 | blood crash: SIGSEGV (signal 11) addr=0x7ffd53cdc788 (possible stack overflow) | community-fuzztla(1) | `corpus/community-fuzztla/regression-tests/irontla/irontla-010-v2/ActionDisjunction.tla` + `corpus/community-fuzztla/regression-tests/irontla/irontla-010-v2/ActionDisjunction.cfg` |
| 1 | blood crash: SIGSEGV (signal 11) addr=0x7ffeb4ea2378 (possible stack overflow) | community-fuzztla(1) | `corpus/community-fuzztla/regression-tests/irontla/irontla-010-v3/ActionDisjunction.tla` + `corpus/community-fuzztla/regression-tests/irontla/irontla-010-v3/ActionDisjunction.cfg` |
| 1 | blood crash: SIGSEGV (signal 11) addr=0x7ffd2df4a9c8 (possible stack overflow) | community-fuzztla(1) | `corpus/community-fuzztla/regression-tests/irontla/irontla-010-v4/ActionDisjunction.tla` + `corpus/community-fuzztla/regression-tests/irontla/irontla-010-v4/ActionDisjunction.cfg` |
| 1 | blood crash: SIGSEGV (signal 11) addr=0x7ffe5fb35f28 (possible stack overflow) | community-fuzztla(1) | `corpus/community-fuzztla/regression-tests/tlx/tlx-004-repro/NestedFold.tla` + `corpus/community-fuzztla/regression-tests/tlx/tlx-004-repro/NestedFold.cfg` |
| 1 | blood crash: SIGSEGV (signal 11) addr=0x7fffbc1df958 (possible stack overflow) | community-fuzztla(1) | `corpus/community-fuzztla/regression-tests/warpspec/warpspec-012-repro/RecursiveDisjunct.tla` + `corpus/community-fuzztla/regression-tests/warpspec/warpspec-012-repro/RecursiveDisjunct.cfg` |
| 1 | blood crash: SIGSEGV (signal 11) addr=0x7fffe779a998 (possible stack overflow) | community-fuzztla(1) | `corpus/community-fuzztla/regression-tests/warpspec/warpspec-012-v4/RecursiveDisjunct.tla` + `corpus/community-fuzztla/regression-tests/warpspec/warpspec-012-v4/RecursiveDisjunct.cfg` |
| 1 | EXCEPT requires a function, record, or sequence | community-irontla(1) | `corpus/community-irontla/tests/fixtures/ExceptType.tla` + `corpus/community-irontla/tests/fixtures/ExceptType.cfg` |
| 1 | blood crash: SIGSEGV (signal 11) addr=0x7ffcf5b7f8a8 (possible stack overflow) | community-tlaplus-specs(1) | `corpus/community-tlaplus-specs/Scheduler.tla` + `corpus/community-tlaplus-specs/Scheduler.cfg` |
| 1 | blood crash: SIGSEGV (signal 11) addr=0x7ffe2e4c3b28 (possible stack overflow) | community-tlx(1) | `corpus/community-tlx/proofs/symmetry/CfgValueOverride.tla` + `corpus/community-tlx/proofs/symmetry/CfgValueOverride.cfg` |
| 1 | blood crash: SIGSEGV (signal 11) addr=0x7ffe1534ffa8 (possible stack overflow) | community-tlx(1) | `corpus/community-tlx/proofs/symmetry/FixedAtomSubsets.tla` + `corpus/community-tlx/proofs/symmetry/FixedAtomSubsets.cfg` |
| 1 | Max requires integers | community-tlx(1) | `corpus/community-tlx/tests/specs/NeonMaxEmpty.tla` + `corpus/community-tlx/tests/specs/NeonMaxEmpty.cfg` |
| 1 | blood crash: SIGSEGV (signal 11) addr=0x7ffd3cd2cc28 (possible stack overflow) | community-tlx(1) | `corpus/community-tlx/tests/specs/RF2.tla` + `corpus/community-tlx/tests/specs/RF2.cfg` |
| 1 | blood crash: SIGSEGV (signal 11) addr=0x7ffd53b30eb8 (possible stack overflow) | community-tlx(1) | `corpus/community-tlx/tests/specs/RG1.tla` + `corpus/community-tlx/tests/specs/RG1.cfg` |
| 1 | Tail requires a sequence | community-tlx(1) | `corpus/community-tlx/tests/specs/ReprEmptyFcn.tla` + `corpus/community-tlx/tests/specs/ReprEmptyFcn.cfg` |
| 1 | cap requires sets | community-tlx(1) | `corpus/community-tlx/tests/specs/SM3.tla` + `corpus/community-tlx/tests/specs/SM3.cfg` |
| 1 | BagOfAll requires a bag | community-tlx(1) | `corpus/community-tlx/tests/specs/SN12.tla` + `corpus/community-tlx/tests/specs/SN12.cfg` |
| 1 | operator '>' is not supported as an operator argument | community-tlx(1) | `corpus/community-tlx/tests/specs/ST1.tla` + `corpus/community-tlx/tests/specs/ST1.cfg` |
| 1 | blood crash: SIGSEGV (signal 11) addr=0x7ffed784c168 (possible stack overflow) | community-tlx(1) | `corpus/community-tlx/tests/specs/STK1.tla` + `corpus/community-tlx/tests/specs/STK1.cfg` |
| 1 | blood crash: SIGSEGV (signal 11) addr=0x7ffca80a3678 (possible stack overflow) | community-tlx(1) | `corpus/community-tlx/tests/specs/STK2.tla` + `corpus/community-tlx/tests/specs/STK2.cfg` |
| 1 | blood crash: SIGSEGV (signal 11) addr=0x7ffe50cfc2a8 (possible stack overflow) | community-tlx(1) | `corpus/community-tlx/tests/specs/STK3.tla` + `corpus/community-tlx/tests/specs/STK3.cfg` |
| 1 | 'Bad' must be a boolean | community-tlx(1) | `corpus/community-tlx/tests/specs/StartupConstraintTypeError.tla` + `corpus/community-tlx/tests/specs/StartupConstraintTypeError.cfg` |
| 1 | blood crash: SIGSEGV (signal 11) addr=0x7ffe46a4a618 (possible stack overflow) | tla-ts(1) | `corpus/tla-ts/packages/tla-ts/tests/fixtures/cli-stack/Sum.tla` + `corpus/tla-ts/packages/tla-ts/tests/fixtures/cli-stack/Overflow.cfg` |
| 1 | blood crash: SIGSEGV (signal 11) addr=0x7ffeeb5ece88 (possible stack overflow) | tla-ts(1) | `corpus/tla-ts/packages/tla-ts/tests/fixtures/cli-stack/Sum.tla` + `corpus/tla-ts/packages/tla-ts/tests/fixtures/cli-stack/Sum.cfg` |
| 1 | Permutations requires a set | tla-ts(1) | `corpus/tla-ts/packages/tla-ts/tests/fixtures/typed-tier/DomainFunctions.tla` + `corpus/tla-ts/packages/tla-ts/tests/fixtures/typed-tier/DomainFunctions.cfg` |
| 1 | Last of empty sequence | tla-ts(1) | `corpus/tla-ts/packages/tla-ts/tests/fixtures/typed-tier/FlattenChunks.tla` + `corpus/tla-ts/packages/tla-ts/tests/fixtures/typed-tier/FlattenChunks.cfg` |
| 1 | blood crash: SIGSEGV (signal 11) addr=0x7fff35dfd488 (possible stack overflow) | tlaplus(1) | `corpus/tlaplus/general/tests/test27.tla` + `corpus/tlaplus/general/tests/test27.cfg` |
| 1 | blood crash: SIGSEGV (signal 11) addr=0x7ffc1a74fa28 (possible stack overflow) | tlaplus(1) | `corpus/tlaplus/general/tests/test45.tla` + `corpus/tlaplus/general/tests/test45.cfg` |
| 1 | blood crash: SIGSEGV (signal 11) addr=0x7ffd05b1bf18 (possible stack overflow) | tlaplus(1) | `corpus/tlaplus/tlatools/org.lamport.tlatools/test-model/Echo/MCEcho.tla` + `corpus/tlaplus/tlatools/org.lamport.tlatools/test-model/Echo/MCEcho.cfg` |
| 1 | SubSeq requires a sequence | tlaplus(1) | `corpus/tlaplus/tlatools/org.lamport.tlatools/test-model/Github1145b.tla` + `corpus/tlaplus/tlatools/org.lamport.tlatools/test-model/Github1145b.cfg` |
| 1 | config error: invalid value for constant 'Humans': unexpected symbol '%' | tlaplus(1) | `corpus/tlaplus/tlatools/org.lamport.tlatools/test-model/Github432.tla` + `corpus/tlaplus/tlatools/org.lamport.tlatools/test-model/Github432.cfg` |
| 1 | blood crash: SIGSEGV (signal 11) addr=0x7ffe356bb308 (possible stack overflow) | tlaplus(1) | `corpus/tlaplus/tlatools/org.lamport.tlatools/test-model/examples/SpecifyingSystems/CachingMemory/MCWriteThroughCache.tla` + `corpus/tlaplus/tlatools/org.lamport.tlatools/test-model/examples/SpecifyingSystems/CachingMemory/MCWriteThroughCache.cfg` |
| 1 | blood crash: SIGSEGV (signal 11) addr=0x7ffe603b60d8 (possible stack overflow) | tlaplus(1) | `corpus/tlaplus/tlatools/org.lamport.tlatools/test-model/examples/SpecifyingSystems/Liveness/MCLiveInternalMemory.tla` + `corpus/tlaplus/tlatools/org.lamport.tlatools/test-model/examples/SpecifyingSystems/Liveness/MCLiveInternalMemory.cfg` |
| 1 | blood crash: SIGSEGV (signal 11) addr=0x7ffe87d58018 (possible stack overflow) | tlaplus(1) | `corpus/tlaplus/tlatools/org.lamport.tlatools/test-model/examples/SpecifyingSystems/Liveness/MCLiveWriteThroughCache.tla` + `corpus/tlaplus/tlatools/org.lamport.tlatools/test-model/examples/SpecifyingSystems/Liveness/MCLiveWriteThroughCache.cfg` |
| 1 | blood crash: SIGSEGV (signal 11) addr=0x7ffdc4621478 (possible stack overflow) | tlaplus(1) | `corpus/tlaplus/tlatools/org.lamport.tlatools/test-model/pcal/Detlefs.tla` + `corpus/tlaplus/tlatools/org.lamport.tlatools/test-model/pcal/Detlefs.cfg` |
| 1 | ~ requires a boolean | tlaplus(1) | `corpus/tlaplus/tlatools/org.lamport.tlatools/test-model/pcal/FastMutex3.tla` + `corpus/tlaplus/tlatools/org.lamport.tlatools/test-model/pcal/FastMutex3.cfg` |
| 1 | pluscal error: unexpected end of pluscal | tlaplus(1) | `corpus/tlaplus/tlatools/org.lamport.tlatools/test-model/pcal/MergeSort.tla` + `corpus/tlaplus/tlatools/org.lamport.tlatools/test-model/pcal/MergeSort.cfg` |
| 1 | blood crash: SIGSEGV (signal 11) addr=0x7ffe39ae48e8 (possible stack overflow) | tlaplus(1) | `corpus/tlaplus/tlatools/org.lamport.tlatools/test-model/pcal/SBB.tla` + `corpus/tlaplus/tlatools/org.lamport.tlatools/test-model/pcal/SBB.cfg` |
| 1 | blood crash: SIGSEGV (signal 11) addr=0x7fffa3856eb8 (possible stack overflow) | tlaplus(1) | `corpus/tlaplus/tlatools/org.lamport.tlatools/test-model/pcal/SyncCons.tla` + `corpus/tlaplus/tlatools/org.lamport.tlatools/test-model/pcal/SyncCons.cfg` |
| 1 | blood crash: SIGSEGV (signal 11) addr=0x7ffdf3a37748 (possible stack overflow) | tlaplus(1) | `corpus/tlaplus/tlatools/org.lamport.tlatools/test-model/simulation/NQSpec/MC.tla` + `corpus/tlaplus/tlatools/org.lamport.tlatools/test-model/simulation/NQSpec/MC.cfg` |
| 1 | blood crash: SIGSEGV (signal 11) addr=0x7ffe16ba9bf8 (possible stack overflow) | tlaplus(1) | `corpus/tlaplus/tlatools/org.lamport.tlatools/test-model/suite/test27.tla` + `corpus/tlaplus/tlatools/org.lamport.tlatools/test-model/suite/test27.cfg` |
| 1 | blood crash: SIGSEGV (signal 11) addr=0x7ffdb52c8b08 (possible stack overflow) | tlaplus(1) | `corpus/tlaplus/tlatools/org.lamport.tlatools/test-model/suite/test45.tla` + `corpus/tlaplus/tlatools/org.lamport.tlatools/test-model/suite/test45.cfg` |
| 1 | blood crash: SIGSEGV (signal 11) addr=0x7ffcff474d88 (possible stack overflow) | tlaplus(1) | `corpus/tlaplus/tlatools/org.lamport.tlatools/test-model/symmetry/NQ/MC.tla` + `corpus/tlaplus/tlatools/org.lamport.tlatools/test-model/symmetry/NQ/MC.cfg` |
| 1 | blood crash: SIGSEGV (signal 11) addr=0x7ffd31f10798 (possible stack overflow) | tlaplus(1) | `corpus/tlaplus/tlatools/org.lamport.tlatools/test-model/symmetry/NQ/MCa.tla` + `corpus/tlaplus/tlatools/org.lamport.tlatools/test-model/symmetry/NQ/MCa.cfg` |
| 1 | blood crash: SIGSEGV (signal 11) addr=0x7ffdf1e98ec8 (possible stack overflow) | tlaplus-examples(1) | `corpus/tlaplus-examples/specifications/Chameneos/Chameneos.tla` + `corpus/tlaplus-examples/specifications/Chameneos/Chameneos.cfg` |
| 1 | blood crash: SIGSEGV (signal 11) addr=0x7ffe670b72f8 (possible stack overflow) | tlaplus-examples(1) | `corpus/tlaplus-examples/specifications/CheckpointCoordination/MCCheckpointCoordination.tla` + `corpus/tlaplus-examples/specifications/CheckpointCoordination/MCCheckpointCoordination.cfg` |
| 1 | blood crash: SIGSEGV (signal 11) addr=0x7ffeef346ae8 (possible stack overflow) | tlaplus-examples(1) | `corpus/tlaplus-examples/specifications/CheckpointCoordination/MCCheckpointCoordination.tla` + `corpus/tlaplus-examples/specifications/CheckpointCoordination/MCCheckpointCoordinationFailure.cfg` |
| 1 | blood crash: SIGSEGV (signal 11) addr=0x7ffd8923cb28 (possible stack overflow) | tlaplus-examples(1) | `corpus/tlaplus-examples/specifications/KeyValueStore/MCKVS.tla` + `corpus/tlaplus-examples/specifications/KeyValueStore/MCKVSSafetyLarge.cfg` |
| 1 | blood crash: SIGSEGV (signal 11) addr=0x7ffc8620d8e8 (possible stack overflow) | tlaplus-examples(1) | `corpus/tlaplus-examples/specifications/KeyValueStore/MCKVS.tla` + `corpus/tlaplus-examples/specifications/KeyValueStore/MCKVSSafetyMedium.cfg` |
| 1 | blood crash: SIGSEGV (signal 11) addr=0x7fff559726e8 (possible stack overflow) | tlaplus-examples(1) | `corpus/tlaplus-examples/specifications/KeyValueStore/MCKVS.tla` + `corpus/tlaplus-examples/specifications/KeyValueStore/MCKVSSafetySmall.cfg` |
| 1 | blood crash: SIGSEGV (signal 11) addr=0x7ffdc37d1598 (possible stack overflow) | tlaplus-examples(1) | `corpus/tlaplus-examples/specifications/PaxosHowToWinATuringAward/MCPaxos.tla` + `corpus/tlaplus-examples/specifications/PaxosHowToWinATuringAward/MCPaxosSmall.cfg` |
| 1 | blood crash: SIGSEGV (signal 11) addr=0x7fffa8526e58 (possible stack overflow) | tlaplus-examples(1) | `corpus/tlaplus-examples/specifications/PaxosHowToWinATuringAward/MCPaxos.tla` + `corpus/tlaplus-examples/specifications/PaxosHowToWinATuringAward/MCPaxosTiny.cfg` |
| 1 | blood crash: SIGSEGV (signal 11) addr=0x7fff57fbeef8 (possible stack overflow) | tlaplus-examples(1) | `corpus/tlaplus-examples/specifications/SlushProtocol/Slush.tla` + `corpus/tlaplus-examples/specifications/SlushProtocol/SlushLarge.cfg` |
| 1 | blood crash: SIGSEGV (signal 11) addr=0x7ffca922e5b8 (possible stack overflow) | tlaplus-examples(1) | `corpus/tlaplus-examples/specifications/SlushProtocol/Slush.tla` + `corpus/tlaplus-examples/specifications/SlushProtocol/SlushMedium.cfg` |
| 1 | blood crash: SIGSEGV (signal 11) addr=0x7ffe4145a9e8 (possible stack overflow) | tlaplus-examples(1) | `corpus/tlaplus-examples/specifications/SlushProtocol/Slush.tla` + `corpus/tlaplus-examples/specifications/SlushProtocol/SlushSmall.cfg` |
| 1 | blood crash: SIGSEGV (signal 11) addr=0x7ffc33494ff8 (possible stack overflow) | tlaplus-examples(1) | `corpus/tlaplus-examples/specifications/SpecifyingSystems/CachingMemory/MCInternalMemory.tla` + `corpus/tlaplus-examples/specifications/SpecifyingSystems/CachingMemory/MCInternalMemory.cfg` |
| 1 | blood crash: SIGSEGV (signal 11) addr=0x7ffcc59090e8 (possible stack overflow) | tlaplus-examples(1) | `corpus/tlaplus-examples/specifications/SpecifyingSystems/CachingMemory/MCWriteThroughCache.tla` + `corpus/tlaplus-examples/specifications/SpecifyingSystems/CachingMemory/MCWriteThroughCache.cfg` |
| 1 | blood crash: SIGSEGV (signal 11) addr=0x7fffd63aab08 (possible stack overflow) | tlaplus-examples(1) | `corpus/tlaplus-examples/specifications/SpecifyingSystems/Liveness/MCLiveInternalMemory.tla` + `corpus/tlaplus-examples/specifications/SpecifyingSystems/Liveness/MCLiveInternalMemory.cfg` |
| 1 | blood crash: SIGSEGV (signal 11) addr=0x7fff83896458 (possible stack overflow) | tlaplus-examples(1) | `corpus/tlaplus-examples/specifications/SpecifyingSystems/Liveness/MCLiveWriteThroughCache.tla` + `corpus/tlaplus-examples/specifications/SpecifyingSystems/Liveness/MCLiveWriteThroughCache.cfg` |
| 1 | blood crash: SIGSEGV (signal 11) addr=0x7fff2754c9e8 (possible stack overflow) | tlaplus-examples(1) | `corpus/tlaplus-examples/specifications/diskpaxos/MC_HDiskSynod.tla` + `corpus/tlaplus-examples/specifications/diskpaxos/MC_HDiskSynod.cfg` |
| 1 | blood crash: SIGSEGV (signal 11) addr=0x7fffd21ffc18 (possible stack overflow) | tlaplus-examples(1) | `corpus/tlaplus-examples/specifications/echo/MCEcho.tla` + `corpus/tlaplus-examples/specifications/echo/MCEcho.cfg` |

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
| verdict-mismatch | community-irontla | LargeLiveness.tla | LargeLiveness.cfg | incomplete  20000 | ok  110000 |
| verdict-mismatch | community-irontla | ConstraintInvViol.tla | ConstraintInvViol.cfg | ok  2 | violated Safe 2 |
| verdict-mismatch | community-irontla | EuclideanMod.tla | EuclideanMod.cfg | violated TypeOK 2 | ok  4 |
| verdict-mismatch | community-irontla | LambdaHigherOrder.tla | LambdaHigherOrder.cfg | violated Inv 2 | ok  3 |
| distinct-mismatch | community-irontla | StutterUnionNat.tla | StutterUnionNat.cfg | ok  1 | ok  4 |
| verdict-mismatch | community-kafka-tlaplus | kraft_kip_853.tla | kip853_reconfig_bfs.cfg | timeout   | violated  144 |
| verdict-mismatch | community-kafka-tlaplus | kraft_kip_996.tla | kip996_issue3_asymmetric_prospective.cfg | timeout   | violated  2073 |
| verdict-mismatch | community-kafka-tlaplus | kraft_kip_996.tla | kip996_reconfig_bfs.cfg | timeout   | violated  1856 |
| verdict-mismatch | community-kafka-tlaplus | kafka_transactions.tla | kafka_transactions.cfg | timeout   | violated  4762 |
| verdict-mismatch | community-linux-formal | DentryAtomic.tla | cas_afs.cfg | timeout   | ok  438 |
| verdict-mismatch | community-linux-formal | DentryAtomic.tla | cas_afs_put.cfg | timeout   | ok  1340 |
| verdict-mismatch | community-linux-formal | DentryAtomic.tla | cas_afsmv.cfg | timeout   | ok  548 |
| verdict-mismatch | community-linux-formal | DentryAtomic.tla | cas_afsmv_put.cfg | timeout   | ok  2592 |
| verdict-mismatch | community-linux-formal | DentryAtomic.tla | cas_alias_stash.cfg | timeout   | ok  5087 |
| verdict-mismatch | community-linux-formal | DentryAtomic.tla | cas_aliash.cfg | timeout   | ok  668 |
| verdict-mismatch | community-linux-formal | DentryAtomic.tla | cas_cifs.cfg | timeout   | ok  189 |
| verdict-mismatch | community-linux-formal | DentryAtomic.tla | cas_cifs_look.cfg | timeout   | ok  134 |
| verdict-mismatch | community-linux-formal | DentryAtomic.tla | cas_cifs_put.cfg | timeout   | ok  780 |
| verdict-mismatch | community-linux-formal | DentryAtomic.tla | cas_delete.cfg | timeout   | ok  297 |
| verdict-mismatch | community-linux-formal | DentryAtomic.tla | cas_delete_hold.cfg | timeout   | ok  162 |
| verdict-mismatch | community-linux-formal | DentryAtomic.tla | cas_delete_lookup.cfg | timeout   | ok  3483 |
| verdict-mismatch | community-linux-formal | DentryAtomic.tla | cas_discard.cfg | timeout   | ok  2108 |
| verdict-mismatch | community-linux-formal | DentryAtomic.tla | cas_discard_delete.cfg | timeout   | ok  2572 |
| verdict-mismatch | community-linux-formal | DentryAtomic.tla | cas_discard_drop.cfg | timeout   | ok  160 |
| verdict-mismatch | community-linux-formal | DentryAtomic.tla | cas_discard_put.cfg | timeout   | ok  97 |
| verdict-mismatch | community-linux-formal | DentryAtomic.tla | cas_fuse_put.cfg | timeout   | ok  236 |
| verdict-mismatch | community-linux-formal | DentryAtomic.tla | cas_fuse_two.cfg | timeout   | ok  4055 |
| verdict-mismatch | community-linux-formal | DentryAtomic.tla | cas_fuse_walk.cfg | timeout   | ok  829 |
| verdict-mismatch | community-linux-formal | DentryAtomic.tla | cas_ialias.cfg | timeout   | ok  3925 |
| verdict-mismatch | community-linux-formal | DentryAtomic.tla | cas_list_kill.cfg | timeout   | ok  3046 |
| verdict-mismatch | community-linux-formal | DentryAtomic.tla | cas_lookup_drop.cfg | timeout   | ok  140 |
| verdict-mismatch | community-linux-formal | DentryAtomic.tla | cas_lookup_kill.cfg | timeout   | ok  1146 |
| verdict-mismatch | community-linux-formal | DentryAtomic.tla | cas_lru.cfg | timeout   | ok  234 |
| verdict-mismatch | community-linux-formal | DentryAtomic.tla | cas_lru_two.cfg | timeout   | ok  828 |
| verdict-mismatch | community-linux-formal | DentryAtomic.tla | cas_lru_walk.cfg | timeout   | ok  444 |
| verdict-mismatch | community-linux-formal | DentryAtomic.tla | cas_many.cfg | timeout   | ok  272 |
| verdict-mismatch | community-linux-formal | DentryAtomic.tla | cas_nfsmv.cfg | timeout   | ok  238 |
| verdict-mismatch | community-linux-formal | DentryAtomic.tla | cas_nfsul.cfg | timeout   | ok  185 |
| verdict-mismatch | community-linux-formal | DentryAtomic.tla | cas_nfsul_look.cfg | timeout   | ok  130 |
| verdict-mismatch | community-linux-formal | DentryAtomic.tla | cas_nfsul_put.cfg | timeout   | ok  758 |
| verdict-mismatch | community-linux-formal | DentryAtomic.tla | cas_norcu.cfg | timeout   | ok  132 |
| verdict-mismatch | community-linux-formal | DentryAtomic.tla | cas_norcu_hold.cfg | timeout   | ok  1122 |
| verdict-mismatch | community-linux-formal | DentryAtomic.tla | cas_ovl.cfg | timeout   | ok  495 |
| verdict-mismatch | community-linux-formal | DentryAtomic.tla | cas_ovl_two.cfg | timeout   | ok  5726 |
| verdict-mismatch | community-linux-formal | DentryAtomic.tla | cas_parallel.cfg | timeout   | ok  530 |
| verdict-mismatch | community-linux-formal | DentryAtomic.tla | cas_parallel_del.cfg | timeout   | ok  809 |
| verdict-mismatch | community-linux-formal | DentryAtomic.tla | cas_parallel_loop.cfg | timeout   | ok  282 |
| verdict-mismatch | community-linux-formal | DentryAtomic.tla | cas_parallel_loop_lru.cfg | timeout   | ok  4689 |
| verdict-mismatch | community-linux-formal | DentryAtomic.tla | cas_parent.cfg | timeout   | ok  285 |
| verdict-mismatch | community-linux-formal | DentryAtomic.tla | cas_parent_twice.cfg | timeout   | ok  461 |
| verdict-mismatch | community-linux-formal | DentryAtomic.tla | cas_prune.cfg | timeout   | ok  1552 |
| distinct-mismatch | community-linux-formal | DentryAtomic.tla | cas_retain.cfg | ok  4 | ok  40 |
| verdict-mismatch | community-linux-formal | DentryAtomic.tla | cas_stash_kill.cfg | timeout   | ok  248 |
| verdict-mismatch | community-linux-formal | DentryAtomic.tla | cas_victim.cfg | timeout   | ok  1911 |
| verdict-mismatch | community-linux-formal | DentryAtomic.tla | cas_walk_collect.cfg | timeout   | ok  256 |
| verdict-mismatch | community-linux-formal | DentryAtomic.tla | cas_walk_kill.cfg | timeout   | ok  1603 |
| verdict-mismatch | community-linux-formal | DentryAtomic.tla | fixed_afs.cfg | timeout   | ok  483 |
| verdict-mismatch | community-linux-formal | DentryAtomic.tla | fixed_afs_put.cfg | timeout   | ok  1430 |
| verdict-mismatch | community-linux-formal | DentryAtomic.tla | fixed_afsmv.cfg | timeout   | ok  595 |
| verdict-mismatch | community-linux-formal | DentryAtomic.tla | fixed_afsmv_put.cfg | timeout   | ok  2834 |
| verdict-mismatch | community-linux-formal | DentryAtomic.tla | fixed_alias_stash.cfg | timeout   | ok  5699 |
| verdict-mismatch | community-linux-formal | DentryAtomic.tla | fixed_aliash.cfg | timeout   | ok  668 |
| verdict-mismatch | community-linux-formal | DentryAtomic.tla | fixed_cifs.cfg | timeout   | ok  189 |
| verdict-mismatch | community-linux-formal | DentryAtomic.tla | fixed_cifs_look.cfg | timeout   | ok  134 |
| verdict-mismatch | community-linux-formal | DentryAtomic.tla | fixed_cifs_put.cfg | timeout   | ok  784 |
| verdict-mismatch | community-linux-formal | DentryAtomic.tla | fixed_delete.cfg | timeout   | ok  296 |
| verdict-mismatch | community-linux-formal | DentryAtomic.tla | fixed_delete_hold.cfg | timeout   | ok  162 |
| verdict-mismatch | community-linux-formal | DentryAtomic.tla | fixed_delete_lookup.cfg | timeout   | ok  3554 |
| verdict-mismatch | community-linux-formal | DentryAtomic.tla | fixed_discard.cfg | timeout   | ok  2302 |
| verdict-mismatch | community-linux-formal | DentryAtomic.tla | fixed_discard_delete.cfg | timeout   | ok  2914 |
| verdict-mismatch | community-linux-formal | DentryAtomic.tla | fixed_discard_drop.cfg | timeout   | ok  160 |
| verdict-mismatch | community-linux-formal | DentryAtomic.tla | fixed_discard_put.cfg | timeout   | ok  97 |
| verdict-mismatch | community-linux-formal | DentryAtomic.tla | fixed_fuse_put.cfg | timeout   | ok  236 |
| verdict-mismatch | community-linux-formal | DentryAtomic.tla | fixed_fuse_two.cfg | timeout   | ok  4606 |
| verdict-mismatch | community-linux-formal | DentryAtomic.tla | fixed_fuse_walk.cfg | timeout   | ok  935 |
| verdict-mismatch | community-linux-formal | DentryAtomic.tla | fixed_ialias.cfg | timeout   | ok  3925 |
| verdict-mismatch | community-linux-formal | DentryAtomic.tla | fixed_list_kill.cfg | timeout   | ok  3428 |
| verdict-mismatch | community-linux-formal | DentryAtomic.tla | fixed_lookup_drop.cfg | timeout   | ok  140 |
| verdict-mismatch | community-linux-formal | DentryAtomic.tla | fixed_lookup_kill.cfg | timeout   | ok  1146 |
| verdict-mismatch | community-linux-formal | DentryAtomic.tla | fixed_lru.cfg | timeout   | ok  234 |
| verdict-mismatch | community-linux-formal | DentryAtomic.tla | fixed_lru_two.cfg | timeout   | ok  828 |
| verdict-mismatch | community-linux-formal | DentryAtomic.tla | fixed_lru_walk.cfg | timeout   | ok  467 |
| verdict-mismatch | community-linux-formal | DentryAtomic.tla | fixed_many.cfg | timeout   | ok  272 |
| verdict-mismatch | community-linux-formal | DentryAtomic.tla | fixed_negpolicy.cfg | timeout   | ok  4363 |
| verdict-mismatch | community-linux-formal | DentryAtomic.tla | fixed_nfsmv.cfg | timeout   | ok  241 |
| verdict-mismatch | community-linux-formal | DentryAtomic.tla | fixed_nfsul.cfg | timeout   | ok  186 |
| verdict-mismatch | community-linux-formal | DentryAtomic.tla | fixed_nfsul_look.cfg | timeout   | ok  130 |
| verdict-mismatch | community-linux-formal | DentryAtomic.tla | fixed_nfsul_put.cfg | timeout   | ok  764 |
| verdict-mismatch | community-linux-formal | DentryAtomic.tla | fixed_norcu.cfg | timeout   | ok  132 |
| verdict-mismatch | community-linux-formal | DentryAtomic.tla | fixed_norcu_hold.cfg | timeout   | ok  1122 |
| verdict-mismatch | community-linux-formal | DentryAtomic.tla | fixed_ovl.cfg | timeout   | ok  539 |
| verdict-mismatch | community-linux-formal | DentryAtomic.tla | fixed_parallel.cfg | timeout   | ok  576 |
| verdict-mismatch | community-linux-formal | DentryAtomic.tla | fixed_parallel_del.cfg | timeout   | ok  852 |
| verdict-mismatch | community-linux-formal | DentryAtomic.tla | fixed_parallel_loop.cfg | timeout   | ok  305 |
| verdict-mismatch | community-linux-formal | DentryAtomic.tla | fixed_parallel_loop_lru.cfg | timeout   | ok  5054 |
| verdict-mismatch | community-linux-formal | DentryAtomic.tla | fixed_parent.cfg | timeout   | ok  285 |
| verdict-mismatch | community-linux-formal | DentryAtomic.tla | fixed_parent_twice.cfg | timeout   | ok  507 |
| verdict-mismatch | community-linux-formal | DentryAtomic.tla | fixed_pinned.cfg | timeout   | ok  3204 |
| verdict-mismatch | community-linux-formal | DentryAtomic.tla | fixed_prune.cfg | timeout   | ok  1702 |
| distinct-mismatch | community-linux-formal | DentryAtomic.tla | fixed_retain.cfg | ok  4 | ok  40 |
| verdict-mismatch | community-linux-formal | DentryAtomic.tla | fixed_stash_kill.cfg | timeout   | ok  271 |
| verdict-mismatch | community-linux-formal | DentryAtomic.tla | fixed_victim.cfg | timeout   | ok  1911 |
| verdict-mismatch | community-linux-formal | DentryAtomic.tla | fixed_walk_collect.cfg | timeout   | ok  279 |
| verdict-mismatch | community-linux-formal | DentryAtomic.tla | fixed_walk_kill.cfg | timeout   | ok  1753 |
| verdict-mismatch | community-linux-formal | DentryAtomic.tla | full_afs.cfg | timeout   | ok  340 |
| verdict-mismatch | community-linux-formal | DentryAtomic.tla | full_delete.cfg | timeout   | ok  208 |
| verdict-mismatch | community-linux-formal | DentryAtomic.tla | full_lru.cfg | timeout   | ok  220 |
| verdict-mismatch | community-linux-formal | DentryAtomic.tla | full_lru_two.cfg | timeout   | ok  772 |
| verdict-mismatch | community-linux-formal | DentryAtomic.tla | full_no_fuse_freeze.cfg | timeout   | ok  223 |
| verdict-mismatch | community-linux-formal | DentryAtomic.tla | full_walk_collect.cfg | timeout   | ok  231 |
| verdict-mismatch | community-linux-formal | DentryAtomic.tla | imb_a_fuse.cfg | timeout   | violated FreezeHeld 66 |
| verdict-mismatch | community-linux-formal | DentryAtomic.tla | imb_a_fuse_busy.cfg | timeout   | violated Reaped 104 |
| verdict-mismatch | community-linux-formal | DentryAtomic.tla | imb_a_lru.cfg | timeout   | violated FreezeHeld 171 |
| verdict-mismatch | community-linux-formal | DentryAtomic.tla | imb_a_lru_busy.cfg | timeout   | violated NotLost 268 |
| verdict-mismatch | community-linux-formal | DentryAtomic.tla | imb_b_fuse.cfg | timeout   | violated ImbWarned 67 |
| verdict-mismatch | community-linux-formal | DentryAtomic.tla | imb_b_fuse_count.cfg | timeout   | violated ImbRestored 67 |
| verdict-mismatch | community-linux-formal | DentryAtomic.tla | imb_b_lookup.cfg | timeout   | violated FreezeHeld 434 |
| verdict-mismatch | community-linux-formal | DentryAtomic.tla | imb_c_kill.cfg | timeout   | violated NoRefOnDead 1667 |
| verdict-mismatch | community-linux-formal | DentryAtomic.tla | imb_c_lookup.cfg | timeout   | violated HeldCounted 24 |
| verdict-mismatch | community-linux-formal | DentryAtomic.tla | imb_c_lookup_kill.cfg | timeout   | violated NoRefOnDead 736 |
| verdict-mismatch | community-linux-formal | DentryAtomic.tla | imb_c_walk.cfg | timeout   | violated HeldCounted 21 |
| verdict-mismatch | community-linux-formal | DentryAtomic.tla | imb_cond_a_fuse.cfg | timeout   | ok  122 |
| verdict-mismatch | community-linux-formal | DentryAtomic.tla | imb_cond_a_lru.cfg | timeout   | ok  376 |
| verdict-mismatch | community-linux-formal | DentryAtomic.tla | imb_cond_b_fuse.cfg | timeout   | ok  122 |
| verdict-mismatch | community-linux-formal | DentryAtomic.tla | imb_cond_b_lookup.cfg | timeout   | ok  1882 |
| verdict-mismatch | community-linux-formal | DentryAtomic.tla | imb_cond_b_walk.cfg | timeout   | ok  2694 |
| verdict-mismatch | community-linux-formal | DentryAtomic.tla | imb_cond_c_kill.cfg | timeout   | ok  3230 |
| verdict-mismatch | community-linux-formal | DentryAtomic.tla | imb_cond_c_lookup.cfg | timeout   | ok  52 |
| verdict-mismatch | community-linux-formal | DentryAtomic.tla | imb_cond_c_lookup_kill.cfg | timeout   | ok  1032 |
| verdict-mismatch | community-linux-formal | DentryAtomic.tla | imb_cond_c_walk.cfg | timeout   | ok  64 |
| verdict-mismatch | community-linux-formal | DentryAtomic.tla | imb_cond_dead.cfg | timeout   | ok  96 |
| verdict-mismatch | community-linux-formal | DentryAtomic.tla | imb_cond_theft.cfg | timeout   | violated HeldCounted 5 |
| verdict-mismatch | community-linux-formal | DentryAtomic.tla | imb_d_count.cfg | timeout   | violated ImbRestored 83 |
| verdict-mismatch | community-linux-formal | DentryAtomic.tla | imb_d_walk.cfg | timeout   | violated NoBalancedWarn 57 |
| verdict-mismatch | community-linux-formal | DentryAtomic.tla | imb_dead.cfg | timeout   | ok  106 |
| verdict-mismatch | community-linux-formal | DentryAtomic.tla | imb_lock_a_fuse.cfg | timeout   | ok  153 |
| verdict-mismatch | community-linux-formal | DentryAtomic.tla | imb_lock_a_lru.cfg | timeout   | ok  429 |
| verdict-mismatch | community-linux-formal | DentryAtomic.tla | imb_lock_b_fuse.cfg | timeout   | ok  138 |
| verdict-mismatch | community-linux-formal | DentryAtomic.tla | imb_lock_c_kill.cfg | timeout   | violated NoRefOnDead 3105 |
| verdict-mismatch | community-linux-formal | DentryAtomic.tla | imb_lock_c_lookup.cfg | timeout   | violated HeldCounted 42 |
