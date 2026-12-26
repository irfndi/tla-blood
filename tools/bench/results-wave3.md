# tla-blood benchmark results

Raw: 3593/6623 cases produce ok/violated (54.3%), elapsed 631s, everystate=on.
Valid-input oracle (everystate returns ok/violated): 2578/3301 produce a verdict (78.1%); exact match (verdict, invariant name, distinct count): 1674/3301 (50.7%).

| source | cases | pass | violated | error | timeout | es compared | match | mismatch | es-error (tb ok) |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| community-blockingqueue | 10 | 2 | 0 | 4 | 4 | 3 | 1 | 2 | 1 |
| community-bookkeeper-tlaplus | 4 | 0 | 0 | 3 | 1 | 2 | 0 | 1 | 0 |
| community-ceph-consensus | 11 | 0 | 0 | 1 | 10 | 1 | 0 | 1 | 0 |
| community-ewd998 | 9 | 5 | 1 | 3 | 1 | 6 | 4 | 1 | 0 |
| community-fpaxos-tlaplus | 1 | 0 | 0 | 1 | 0 | 0 | 0 | 0 | 0 |
| community-fuzztla | 1404 | 1013 | 791 | 383 | 8 | 628 | 512 | 66 | 296 |
| community-irontla | 74 | 61 | 14 | 11 | 2 | 53 | 48 | 4 | 0 |
| community-jolt-tla | 10 | 0 | 0 | 10 | 0 | 0 | 0 | 0 | 0 |
| community-kafka-tlaplus | 35 | 2 | 0 | 0 | 33 | 7 | 0 | 7 | 0 |
| community-linux-formal | 2208 | 919 | 14 | 1144 | 145 | 813 | 14 | 799 | 0 |
| community-mongodb-tla | 13 | 0 | 0 | 10 | 3 | 1 | 0 | 0 | 0 |
| community-paxos-simple | 2 | 0 | 0 | 1 | 1 | 0 | 0 | 0 | 0 |
| community-pragmatic-formal | 31 | 1 | 1 | 8 | 22 | 17 | 1 | 16 | 0 |
| community-radix-tree | 5 | 2 | 0 | 3 | 0 | 0 | 0 | 0 | 0 |
| community-raft-tlaplus | 9 | 0 | 0 | 0 | 9 | 0 | 0 | 0 | 0 |
| community-s3-wal-tlaplus | 15 | 0 | 0 | 7 | 8 | 0 | 0 | 0 | 0 |
| community-table-formats-tlaplus | 2 | 0 | 0 | 0 | 2 | 0 | 0 | 0 | 0 |
| community-tezedge | 19 | 0 | 0 | 12 | 7 | 0 | 0 | 0 | 0 |
| community-tidb-tlaplus | 24 | 12 | 0 | 6 | 6 | 9 | 0 | 8 | 0 |
| community-tlaplus-communitymodules | 4 | 1 | 0 | 2 | 1 | 2 | 1 | 0 | 0 |
| community-tlaplus-specs | 2 | 0 | 0 | 1 | 1 | 2 | 0 | 1 | 0 |
| community-tlx | 692 | 409 | 186 | 225 | 58 | 390 | 235 | 113 | 60 |
| community-vsr-tlaplus | 18 | 4 | 0 | 11 | 3 | 0 | 0 | 0 | 0 |
| everystate | 107 | 80 | 23 | 23 | 4 | 75 | 57 | 7 | 7 |
| tla-ts | 719 | 456 | 170 | 226 | 37 | 451 | 332 | 77 | 53 |
| tlaplus | 724 | 394 | 151 | 239 | 91 | 498 | 272 | 89 | 45 |
| tlaplus-examples | 242 | 81 | 20 | 68 | 93 | 142 | 58 | 58 | 1 |
| workspace-aetherdex | 23 | 15 | 12 | 0 | 8 | 22 | 15 | 7 | 0 |
| workspace-beam-clmm | 1 | 0 | 0 | 0 | 1 | 1 | 0 | 1 | 0 |
| workspace-goflux | 5 | 2 | 1 | 0 | 3 | 5 | 2 | 3 | 0 |
| workspace-meets-match | 1 | 1 | 0 | 0 | 0 | 1 | 1 | 0 | 0 |
| workspace-nexus-arc | 9 | 7 | 6 | 0 | 2 | 8 | 7 | 1 | 0 |
| workspace-open-polymarket | 5 | 5 | 2 | 0 | 0 | 5 | 5 | 0 | 0 |
| workspace-perpflip | 19 | 5 | 3 | 0 | 14 | 19 | 5 | 14 | 0 |
| workspace-prism-liquidity-agent | 166 | 116 | 90 | 8 | 42 | 140 | 104 | 36 | 0 |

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
| verdict-mismatch | community-ceph-consensus | MC.tla | MC.cfg | timeout   | violated  1726 |
| verdict-mismatch | community-ewd998 | MCAsyncTerminationDetection.tla | MCAsyncTerminationDetection.cfg | timeout   | ok  513 |
| verdict-mismatch | community-fuzztla | SharedSet.tla | SharedSet.cfg | timeout   | violated  4000 |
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
| name-mismatch | community-fuzztla | SafetyConjunct.tla | SafetyConjunct.cfg | violated  3 | violated Prop 2 |
| name-mismatch | community-fuzztla | ConstantFalseProperty.tla | ConstantFalseProperty.cfg | violated  3 | violated Prop 2 |
| name-mismatch | community-fuzztla | ActionPropertyFirst.tla | ActionPropertyFirst.cfg | violated Inv 3 | violated Prop 2 |
| name-mismatch | community-fuzztla | InfiniteProduct.tla | InfiniteProduct.cfg | violated Inv 1 | violated  3 |
| name-mismatch | community-fuzztla | InfiniteProduct.tla | InfiniteProduct.cfg | violated Inv 1 | violated  3 |
| name-mismatch | community-fuzztla | InfiniteProduct.tla | InfiniteProduct.cfg | violated Inv 1 | violated  3 |
| name-mismatch | community-fuzztla | InfiniteProduct.tla | InfiniteProduct.cfg | violated Inv 1 | violated  3 |
| verdict-mismatch | community-fuzztla | LabelledLetOperator.tla | LabelledLetOperator.cfg | ok  0 | violated  3 |
| name-mismatch | community-fuzztla | Mult.tla | Mult.cfg | violated  3 | violated P 2 |
| name-mismatch | community-fuzztla | IfProp.tla | IfProp.cfg | violated  4 | violated Prop 2 |
| name-mismatch | community-fuzztla | IfProp.tla | IfProp.cfg | violated  4 | violated Prop 2 |
| name-mismatch | community-fuzztla | IfProp.tla | IfProp.cfg | violated  4 | violated Prop 2 |
| name-mismatch | community-fuzztla | IfProp.tla | IfProp.cfg | violated  4 | violated Prop 2 |
| name-mismatch | community-fuzztla | IfProp.tla | IfProp.cfg | violated  4 | violated Prop 2 |
| name-mismatch | community-fuzztla | IfProp.tla | IfProp.cfg | violated  4 | violated Prop 2 |
| verdict-mismatch | community-fuzztla | ForallThenError.tla | ForallThenError.cfg | timeout   | ok  2 |
| name-mismatch | community-fuzztla | StepProperty.tla | StepProperty.cfg | violated  3 | violated Prop 2 |
| name-mismatch | community-fuzztla | EnabledPrime.tla | EnabledPrime.cfg | violated  2 | violated Inv 2 |
| verdict-mismatch | community-fuzztla | SubsetBound.tla | SubsetBound.cfg | ok  1 | violated Inv 2 |
| name-mismatch | community-fuzztla | SafetyTableau.tla | SafetyTableau.cfg | violated  3 | violated Prop 3 |
| name-mismatch | community-fuzztla | SafetyTableau.tla | SafetyTableau.cfg | violated  3 | violated Prop 2 |
| verdict-mismatch | community-fuzztla | M.tla | M.cfg | timeout   | ok  6 |
| name-mismatch | community-fuzztla | EnabledPrime.tla | EnabledPrime.cfg | violated  2 | violated Inv 2 |
| name-mismatch | community-fuzztla | LabelledFalse.tla | LabelledFalse.cfg | violated  3 | violated Prop 2 |
| verdict-mismatch | community-fuzztla | ConstantBound.tla | ConstantBound.cfg | timeout   | violated Inv 2 |
| verdict-mismatch | community-fuzztla | ConstantBound.tla | ConstantBound.cfg | timeout   | violated Inv 2 |
| verdict-mismatch | community-fuzztla | ConstantBound.tla | ConstantBound.cfg | timeout   | violated Inv 2 |
| verdict-mismatch | community-fuzztla | InfiniteFinite.tla | InfiniteFinite.cfg | violated Inv 1 | ok  1 |
| verdict-mismatch | community-fuzztla | InfiniteFinite.tla | InfiniteFinite.cfg | violated Inv 1 | ok  1 |
| verdict-mismatch | community-fuzztla | InfiniteFinite.tla | InfiniteFinite.cfg | violated Inv 1 | ok  1 |
| verdict-mismatch | community-fuzztla | InfiniteFinite.tla | InfiniteFinite.cfg | violated Inv 1 | ok  1 |
| verdict-mismatch | community-fuzztla | InfiniteFinite.tla | InfiniteFinite.cfg | violated Inv 1 | ok  1 |
| verdict-mismatch | community-fuzztla | InfiniteFinite.tla | InfiniteFinite.cfg | violated Inv 1 | ok  1 |
| name-mismatch | community-fuzztla | BoxBox.tla | BoxBox.cfg | violated  3 | violated Prop 3 |
| name-mismatch | community-fuzztla | ConstantFalseTableau.tla | ConstantFalseTableau.cfg | violated  3 | violated Prop 2 |
| verdict-mismatch | community-irontla | LargeLiveness.tla | LargeLiveness.cfg | timeout   | ok  110000 |
| verdict-mismatch | community-irontla | NestedTemporal.tla | NestedTemporal.cfg | ok  2 | violated Property 2 |
| verdict-mismatch | community-irontla | StutterEventually.tla | StutterEventually.cfg | ok  2 | violated Stable 2 |
| distinct-mismatch | community-irontla | StutterUnionNat.tla | StutterUnionNat.cfg | ok  1 | ok  4 |
| verdict-mismatch | community-kafka-tlaplus | kraft_kip_853.tla | kip853_issue1_4_nondisruption.cfg | timeout   | violated NoDisruptiveElection 19 |
| verdict-mismatch | community-kafka-tlaplus | kraft_kip_853.tla | kip853_reconfig_bfs.cfg | timeout   | violated  144 |
| verdict-mismatch | community-kafka-tlaplus | kraft_kip_996.tla | kip996_issue2_lease_deadlock.cfg | timeout   | violated  49 |
| verdict-mismatch | community-kafka-tlaplus | kraft_kip_996.tla | kip996_issue3_asymmetric_prospective.cfg | timeout   | violated  2073 |
| verdict-mismatch | community-kafka-tlaplus | kraft_kip_996.tla | kip996_reconfig_bfs.cfg | timeout   | violated  1856 |
| verdict-mismatch | community-kafka-tlaplus | kafka_transactions.tla | kafka_transactions.cfg | ok  0 | violated  12 |
| verdict-mismatch | community-kafka-tlaplus | kafka_transactions.tla | kafka_transactions.cfg | ok  0 | violated  4762 |
| distinct-mismatch | community-linux-formal | DentryAtomic.tla | cas_afs.cfg | ok  0 | ok  438 |
| distinct-mismatch | community-linux-formal | DentryAtomic.tla | cas_afs_put.cfg | ok  0 | ok  1340 |
| distinct-mismatch | community-linux-formal | DentryAtomic.tla | cas_afsmv.cfg | ok  0 | ok  548 |
| distinct-mismatch | community-linux-formal | DentryAtomic.tla | cas_afsmv_put.cfg | ok  0 | ok  2592 |
| distinct-mismatch | community-linux-formal | DentryAtomic.tla | cas_alias_dance.cfg | ok  0 | ok  5713 |
| distinct-mismatch | community-linux-formal | DentryAtomic.tla | cas_alias_stash.cfg | ok  0 | ok  5087 |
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
| distinct-mismatch | community-linux-formal | DentryAtomic.tla | cas_fuse_lru.cfg | ok  0 | ok  6469 |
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
| distinct-mismatch | community-linux-formal | DentryAtomic.tla | cas_negative.cfg | ok  0 | ok  7615 |
| distinct-mismatch | community-linux-formal | DentryAtomic.tla | cas_nfsmv.cfg | ok  0 | ok  238 |
| distinct-mismatch | community-linux-formal | DentryAtomic.tla | cas_nfsul.cfg | ok  0 | ok  185 |
| distinct-mismatch | community-linux-formal | DentryAtomic.tla | cas_nfsul_look.cfg | ok  0 | ok  130 |
| distinct-mismatch | community-linux-formal | DentryAtomic.tla | cas_nfsul_put.cfg | ok  0 | ok  758 |
| distinct-mismatch | community-linux-formal | DentryAtomic.tla | cas_norcu.cfg | ok  0 | ok  132 |
| distinct-mismatch | community-linux-formal | DentryAtomic.tla | cas_norcu_hold.cfg | ok  0 | ok  1122 |
| distinct-mismatch | community-linux-formal | DentryAtomic.tla | cas_ovl.cfg | ok  0 | ok  495 |
| distinct-mismatch | community-linux-formal | DentryAtomic.tla | cas_ovl_two.cfg | ok  0 | ok  5726 |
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
| distinct-mismatch | community-linux-formal | DentryAtomic.tla | fixed_alias_dance.cfg | ok  0 | ok  6332 |
| distinct-mismatch | community-linux-formal | DentryAtomic.tla | fixed_alias_stash.cfg | ok  0 | ok  5699 |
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
| distinct-mismatch | community-linux-formal | DentryAtomic.tla | fixed_negative.cfg | ok  0 | ok  8087 |
| distinct-mismatch | community-linux-formal | DentryAtomic.tla | fixed_negpolicy.cfg | ok  0 | ok  4363 |
| distinct-mismatch | community-linux-formal | DentryAtomic.tla | fixed_nfsmv.cfg | ok  0 | ok  241 |
| distinct-mismatch | community-linux-formal | DentryAtomic.tla | fixed_nfsul.cfg | ok  0 | ok  186 |
| distinct-mismatch | community-linux-formal | DentryAtomic.tla | fixed_nfsul_look.cfg | ok  0 | ok  130 |
| distinct-mismatch | community-linux-formal | DentryAtomic.tla | fixed_nfsul_put.cfg | ok  0 | ok  764 |
| distinct-mismatch | community-linux-formal | DentryAtomic.tla | fixed_norcu.cfg | ok  0 | ok  132 |
| distinct-mismatch | community-linux-formal | DentryAtomic.tla | fixed_norcu_hold.cfg | ok  0 | ok  1122 |
| distinct-mismatch | community-linux-formal | DentryAtomic.tla | fixed_ovl.cfg | ok  0 | ok  539 |
| distinct-mismatch | community-linux-formal | DentryAtomic.tla | fixed_ovl_two.cfg | ok  0 | ok  6167 |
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
