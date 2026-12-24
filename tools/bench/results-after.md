# tla-blood benchmark results

Raw: 545/2063 cases produce ok/violated (26.4%), elapsed 0s, everystate=on.
Valid-input oracle (everystate returns ok/violated): 398/1230 produce a verdict (32.4%); exact match (verdict, invariant name, distinct count): 318/1230 (25.9%).

| source | cases | pass | violated | error | timeout | es compared | match | mismatch | es-error (tb ok) |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| community-fpaxos-tlaplus | 1 | 0 | 0 | 1 | 0 | 0 | 0 | 0 | 0 |
| community-kafka-tlaplus | 35 | 0 | 0 | 35 | 0 | 35 | 0 | 0 | 0 |
| community-tlaplus-communitymodules | 4 | 0 | 0 | 4 | 0 | 3 | 0 | 0 | 0 |
| community-tlaplus-specs | 2 | 0 | 0 | 2 | 0 | 2 | 0 | 0 | 0 |
| everystate | 107 | 43 | 11 | 62 | 2 | 90 | 23 | 18 | 4 |
| tla-ts | 719 | 228 | 54 | 470 | 21 | 533 | 114 | 103 | 32 |
| tlaplus | 724 | 126 | 22 | 590 | 8 | 629 | 57 | 68 | 13 |
| tlaplus-examples | 242 | 5 | 1 | 231 | 6 | 240 | 8 | 4 | 0 |
| workspace-aetherdex | 23 | 17 | 11 | 0 | 6 | 23 | 15 | 8 | 0 |
| workspace-beam-clmm | 1 | 0 | 0 | 0 | 1 | 1 | 0 | 1 | 0 |
| workspace-goflux | 5 | 0 | 0 | 3 | 2 | 5 | 0 | 2 | 0 |
| workspace-meets-match | 1 | 1 | 0 | 0 | 0 | 1 | 1 | 0 | 0 |
| workspace-nexus-arc | 9 | 7 | 6 | 0 | 2 | 9 | 8 | 1 | 0 |
| workspace-open-polymarket | 5 | 3 | 1 | 2 | 0 | 5 | 3 | 0 | 0 |
| workspace-perpflip | 19 | 0 | 0 | 0 | 19 | 19 | 0 | 19 | 0 |
| workspace-prism-liquidity-agent | 166 | 115 | 80 | 8 | 43 | 158 | 99 | 59 | 0 |

## Failure groups (tla-blood errors, normalised)

| count | error | sources | minimal repro |
|---:|---|---|---|
| 593 | parse error at line 17: expected '\in', found ':' | tlaplus(249), tla-ts(156), tlaplus-examples(143), everystate(42), community-tlaplus-communitymodules(2), community-tlaplus-specs(1) | `corpus/community-tlaplus-specs/Scheduler.tla` + `corpus/community-tlaplus-specs/Scheduler.cfg` |
| 164 | unknown operator 'Init' for Init | tlaplus(93), tlaplus-examples(41), tla-ts(28), community-tlaplus-communitymodules(1), everystate(1) | `corpus/community-tlaplus-communitymodules/tests/AllTests.tla` + `corpus/community-tlaplus-communitymodules/tests/AllTests.cfg` |
| 129 | unknown operator 'Seq' | tlaplus(82), tla-ts(46), tlaplus-examples(1) | `corpus/tla-ts/packages/tla-ts/benchmarks/queue/Queue.tla` + `corpus/tla-ts/packages/tla-ts/benchmarks/queue/Queue.cfg` |
| 82 | parse error at line 14: unexpected token '\oplus' at top level | tlaplus(44), tla-ts(20), tlaplus-examples(18) | `corpus/tla-ts/packages/tla-ts/tests/fixtures/bags/test50.tla` + `corpus/tla-ts/packages/tla-ts/tests/fixtures/bags/test50.cfg` |
| 69 | unknown identifier 'con_unfenced' | tla-ts(42), tlaplus(13), everystate(5), tlaplus-examples(4), community-kafka-tlaplus(2), workspace-open-polymarket(2), community-tlaplus-communitymodules(1) | `corpus/community-kafka-tlaplus/kafka_data_replication/kraft/v3.5/kafka_replication_v3_5.tla` + `corpus/community-kafka-tlaplus/kafka_data_replication/kraft/v3.5/kafka_replication_v3_5.cfg` |
| 55 | unknown invariant 'AllCorrect' | tla-ts(20), tlaplus(19), tlaplus-examples(14), everystate(2) | `corpus/tla-ts/packages/tla-ts/tests/fixtures/github1521/Github1521.tla` + `corpus/tla-ts/packages/tla-ts/tests/fixtures/github1521/Github1521A.cfg` |
| 48 | parse error at line 7: expected an identifier, found '^' | tlaplus(36), tla-ts(8), workspace-goflux(3), tlaplus-examples(1) | `corpus/tla-ts/packages/tla-ts/tests/fixtures/typed-tier/SharedRecursions.tla` + `corpus/tla-ts/packages/tla-ts/tests/fixtures/typed-tier/SharedRecursions.cfg` |
| 14 | primed variable 'chosen' is not bound | tlaplus(7), tla-ts(5), tlaplus-examples(2) | `corpus/tla-ts/packages/tla-ts/tests/fixtures/typed-tier/RecordSetValues.tla` + `corpus/tla-ts/packages/tla-ts/tests/fixtures/typed-tier/RecordSetValues.cfg` |
| 9 |  | tla-ts(4), tlaplus(4), tlaplus-examples(1) | `corpus/tla-ts/packages/tla-ts/tests/fixtures/modules/Scoped.tla` + `corpus/tla-ts/packages/tla-ts/tests/fixtures/modules/Scoped.cfg` |
| 9 | SUBSET of a set with more than 16 elements is too large | tlaplus(7), everystate(1), tla-ts(1) | `corpus/tlaplus/tlatools/org.lamport.tlatools/test-model/FingerprintExceptionInit.tla` + `corpus/tlaplus/tlatools/org.lamport.tlatools/test-model/FingerprintExceptionInit.cfg` |
| 7 | temporal operator [] cannot be evaluated | tlaplus(6), community-tlaplus-specs(1) | `corpus/tlaplus/tlatools/org.lamport.tlatools/test-model/Github1559.tla` + `corpus/tlaplus/tlatools/org.lamport.tlatools/test-model/Github1559d.cfg` |
| 6 | arithmetic requires integers | everystate(6) | `corpus/everystate/test/coverage/E.tla` + `corpus/everystate/test/coverage/E.firstd.cfg` |
| 6 | variable 'y' is not assigned | tla-ts(3), everystate(2), tlaplus(1) | `corpus/tla-ts/packages/tla-ts/tests/fixtures/cli-output/IllegalInitialState.tla` + `corpus/tla-ts/packages/tla-ts/tests/fixtures/cli-output/IllegalInitialState.cfg` |
| 5 | parse error at line 3: unexpected symbol '\X' | tlaplus(4), tla-ts(1) | `corpus/tla-ts/packages/tla-ts/tests/fixtures/cli-output/PrefixProduct.tla` + `corpus/tla-ts/packages/tla-ts/tests/fixtures/cli-output/PrefixProduct.cfg` |
| 5 | /\ requires booleans | tlaplus-examples(4), tla-ts(1) | `corpus/tlaplus-examples/specifications/StaleViewShrink/StaleShrink.tla` + `corpus/tlaplus-examples/specifications/StaleViewShrink/StaleShrinkV3Cascade.cfg` |
| 4 | division by zero | everystate(2), tla-ts(2) | `corpus/everystate/test/coverage/Paren.tla` + `corpus/everystate/test/coverage/Paren.cfg` |
| 4 | \o requires sequences | tla-ts(4) | `corpus/tla-ts/packages/tla-ts/tests/fixtures/state-graph/LongStates.tla` + `corpus/tla-ts/packages/tla-ts/tests/fixtures/state-graph/LongStates.cfg` |
| 4 | Len requires a sequence | tla-ts(4) | `corpus/tla-ts/packages/tla-ts/tests/fixtures/typed-tier/SparseSuffix.tla` + `corpus/tla-ts/packages/tla-ts/tests/fixtures/typed-tier/SparseSuffix.cfg` |
| 4 | parse error at line 27: expected THEN, found 'Step' | tlaplus(4) | `corpus/tlaplus/general/tests/test20.tla` + `corpus/tlaplus/general/tests/test20.cfg` |
| 3 | unknown operator 'Next' for Next | tlaplus(2), tla-ts(1) | `corpus/tlaplus/tlatools/org.lamport.tlatools/test-model/LivenessConstraintWarning.tla` + `corpus/tlaplus/tlatools/org.lamport.tlatools/test-model/LivenessConstraintWarning.cfg` |
| 2 | CHOOSE found no satisfying value | tla-ts(2) | `corpus/tla-ts/packages/tla-ts/tests/fixtures/state-graph/FailedInvariant.tla` + `corpus/tla-ts/packages/tla-ts/tests/fixtures/state-graph/FailedInvariant.cfg` |
| 2 | tuple index 2 out of bounds | tla-ts(1), everystate(1) | `corpus/tla-ts/packages/tla-ts/tests/fixtures/typed-tier/TupleWidening.tla` + `corpus/tla-ts/packages/tla-ts/tests/fixtures/typed-tier/TupleWidening.cfg` |
| 1 | blood crash: SIGSEGV (signal 11) addr=0x7ffc17862e68 (possible stack overflow) | community-kafka-tlaplus(1) | `corpus/community-kafka-tlaplus/groupprotocol/consumergroup/consumer_group_protocol.tla` + `corpus/community-kafka-tlaplus/groupprotocol/consumergroup/cg_issue1a_retriable_hb_double_assign.cfg` |
| 1 | blood crash: SIGSEGV (signal 11) addr=0x7ffee34c1ff8 (possible stack overflow) | community-kafka-tlaplus(1) | `corpus/community-kafka-tlaplus/groupprotocol/consumergroup/consumer_group_protocol.tla` + `corpus/community-kafka-tlaplus/groupprotocol/consumergroup/cg_metadata_liveness.cfg` |
| 1 | blood crash: SIGSEGV (signal 11) addr=0x7ffefcd3af78 (possible stack overflow) | community-kafka-tlaplus(1) | `corpus/community-kafka-tlaplus/kraft/kip_853/kraft_kip_853.tla` + `corpus/community-kafka-tlaplus/kraft/kip_853/kip853_issue1_partial_partition_livelock.cfg` |
| 1 | blood crash: SIGSEGV (signal 11) addr=0x7ffd7a71a418 (possible stack overflow) | community-kafka-tlaplus(1) | `corpus/community-kafka-tlaplus/kraft/kip_853/kraft_kip_853.tla` + `corpus/community-kafka-tlaplus/kraft/kip_853/kip853_reconfig_bfs.cfg` |
| 1 | blood crash: SIGSEGV (signal 11) addr=0x7fff9bef3818 (possible stack overflow) | community-kafka-tlaplus(1) | `corpus/community-kafka-tlaplus/kraft/kip_996/kraft_kip_996.tla` + `corpus/community-kafka-tlaplus/kraft/kip_996/kip996_asymmetric.cfg` |
| 1 | blood crash: SIGSEGV (signal 11) addr=0x7ffee00b00e8 (possible stack overflow) | community-kafka-tlaplus(1) | `corpus/community-kafka-tlaplus/kraft/kip_996/kraft_kip_996.tla` + `corpus/community-kafka-tlaplus/kraft/kip_996/kip996_issue2_lease_deadlock.cfg` |
| 1 | blood crash: SIGSEGV (signal 11) addr=0x7ffcdb6140d8 (possible stack overflow) | community-kafka-tlaplus(1) | `corpus/community-kafka-tlaplus/kraft/kip_996/kraft_kip_996.tla` + `corpus/community-kafka-tlaplus/kraft/kip_996/kip996_safety_large.cfg` |
| 1 | \X requires sets | tla-ts(1) | `corpus/tla-ts/packages/tla-ts/tests/fixtures/cli-output/UnfingerprintedPrints.tla` + `corpus/tla-ts/packages/tla-ts/tests/fixtures/cli-output/UnfingerprintedPrints.cfg` |
| 1 | blood crash: SIGSEGV (signal 11) addr=0x7ffdb02fa058 (possible stack overflow) | tla-ts(1) | `corpus/tla-ts/packages/tla-ts/tests/fixtures/cli-stack/Sum.tla` + `corpus/tla-ts/packages/tla-ts/tests/fixtures/cli-stack/Overflow.cfg` |
| 1 | blood crash: SIGSEGV (signal 11) addr=0x7ffdf62bf768 (possible stack overflow) | tla-ts(1) | `corpus/tla-ts/packages/tla-ts/tests/fixtures/symmetry/SymmetricLiveness.tla` + `corpus/tla-ts/packages/tla-ts/tests/fixtures/symmetry/SymmetricLiveness.cfg` |
| 1 | function application: key not in domain | tla-ts(1) | `corpus/tla-ts/packages/tla-ts/tests/fixtures/typed-tier/OperatorDomains.tla` + `corpus/tla-ts/packages/tla-ts/tests/fixtures/typed-tier/OperatorDomains.cfg` |
| 1 | config error: invalid value for constant 'Humans': unexpected symbol '%' | tlaplus(1) | `corpus/tlaplus/tlatools/org.lamport.tlatools/test-model/Github432.tla` + `corpus/tlaplus/tlatools/org.lamport.tlatools/test-model/Github432.cfg` |
| 1 | blood crash: SIGSEGV (signal 11) addr=0x7ffd3c856458 (possible stack overflow) | community-kafka-tlaplus(1) | `corpus/community-kafka-tlaplus/groupprotocol/consumergroup/consumer_group_protocol.tla` + `corpus/community-kafka-tlaplus/groupprotocol/consumergroup/cg_3clients_liveness.cfg` |
| 1 | blood crash: SIGSEGV (signal 11) addr=0x7ffc202fd698 (possible stack overflow) | community-kafka-tlaplus(1) | `corpus/community-kafka-tlaplus/groupprotocol/consumergroup/consumer_group_protocol.tla` + `corpus/community-kafka-tlaplus/groupprotocol/consumergroup/cg_issue1b_metadata_lag_double_assign.cfg` |
| 1 | blood crash: SIGSEGV (signal 11) addr=0x7ffcc7413bd8 (possible stack overflow) | community-kafka-tlaplus(1) | `corpus/community-kafka-tlaplus/groupprotocol/consumergroup/consumer_group_protocol.tla` + `corpus/community-kafka-tlaplus/groupprotocol/consumergroup/cg_offload_liveness.cfg` |
| 1 | blood crash: SIGSEGV (signal 11) addr=0x7ffefa132f38 (possible stack overflow) | community-kafka-tlaplus(1) | `corpus/community-kafka-tlaplus/kraft/kip_853/kraft_kip_853.tla` + `corpus/community-kafka-tlaplus/kraft/kip_853/kip853_4node_safety.cfg` |
| 1 | blood crash: SIGSEGV (signal 11) addr=0x7fffc50f95c8 (possible stack overflow) | community-kafka-tlaplus(1) | `corpus/community-kafka-tlaplus/kraft/kip_853/kraft_kip_853.tla` + `corpus/community-kafka-tlaplus/kraft/kip_853/kip853_issue1_write_liveness.cfg` |
| 1 | blood crash: SIGSEGV (signal 11) addr=0x7ffe13c6ff08 (possible stack overflow) | community-kafka-tlaplus(1) | `corpus/community-kafka-tlaplus/kraft/kip_853/kraft_kip_853.tla` + `corpus/community-kafka-tlaplus/kraft/kip_853/kip853_safety_large.cfg` |
| 1 | blood crash: SIGSEGV (signal 11) addr=0x7fff415908c8 (possible stack overflow) | community-kafka-tlaplus(1) | `corpus/community-kafka-tlaplus/kraft/kip_996/kraft_kip_996.tla` + `corpus/community-kafka-tlaplus/kraft/kip_996/kip996_asymmetric_p2_liveness.cfg` |
| 1 | blood crash: SIGSEGV (signal 11) addr=0x7ffec81fdae8 (possible stack overflow) | community-kafka-tlaplus(1) | `corpus/community-kafka-tlaplus/kraft/kip_996/kraft_kip_996.tla` + `corpus/community-kafka-tlaplus/kraft/kip_996/kip996_issue3_asymmetric_prospective.cfg` |
| 1 | blood crash: SIGSEGV (signal 11) addr=0x7ffc27fa2058 (possible stack overflow) | community-kafka-tlaplus(1) | `corpus/community-kafka-tlaplus/kraft/kip_996/kraft_kip_996.tla` + `corpus/community-kafka-tlaplus/kraft/kip_996/kip996_symmetric.cfg` |
| 1 | blood crash: SIGSEGV (signal 11) addr=0x7ffc823a1e88 (possible stack overflow) | tla-ts(1) | `corpus/tla-ts/packages/tla-ts/tests/fixtures/cli-stack/Sum.tla` + `corpus/tla-ts/packages/tla-ts/tests/fixtures/cli-stack/Sum.cfg` |
| 1 | config error: invalid value for constant 'Small': expected an identifier, found '{' | tla-ts(1) | `corpus/tla-ts/packages/tla-ts/tests/fixtures/modules/Scoped.tla` + `corpus/tla-ts/packages/tla-ts/tests/fixtures/modules/ScopedRoot.cfg` |
| 1 | blood crash: SIGSEGV (signal 11) addr=0x7ffe526c3e58 (possible stack overflow) | tla-ts(1) | `corpus/tla-ts/packages/tla-ts/tests/fixtures/typed-tier/GuessedFunctions.tla` + `corpus/tla-ts/packages/tla-ts/tests/fixtures/typed-tier/GuessedFunctions.cfg` |
| 1 | blood crash: SIGSEGV (signal 11) addr=0x7ffebee31a78 (possible stack overflow) | tla-ts(1) | `corpus/tla-ts/packages/tla-ts/tests/fixtures/typed-tier/NullableDomain.tla` + `corpus/tla-ts/packages/tla-ts/tests/fixtures/typed-tier/NullableDomain.cfg` |
| 1 | blood crash: SIGSEGV (signal 11) addr=0x7ffd6b3d65d8 (possible stack overflow) | tla-ts(1) | `corpus/tla-ts/packages/tla-ts/tests/fixtures/typed-tier/OptionValues.tla` + `corpus/tla-ts/packages/tla-ts/tests/fixtures/typed-tier/OptionValues.cfg` |
| 1 | blood crash: SIGSEGV (signal 11) addr=0x7ffe83ec9ff8 (possible stack overflow) | tla-ts(1) | `corpus/tla-ts/packages/tla-ts/tests/fixtures/typed-tier/SetOperations.tla` + `corpus/tla-ts/packages/tla-ts/tests/fixtures/typed-tier/SetOperations.cfg` |
| 1 | SubSeq requires a sequence | tlaplus(1) | `corpus/tlaplus/tlatools/org.lamport.tlatools/test-model/Github1145b.tla` + `corpus/tlaplus/tlatools/org.lamport.tlatools/test-model/Github1145b.cfg` |
| 1 | blood crash: SIGSEGV (signal 11) addr=0x7ffd7b1a6d58 (possible stack overflow) | tlaplus-examples(1) | `corpus/tlaplus-examples/specifications/btree/kvstore.tla` + `corpus/tlaplus-examples/specifications/btree/kvstore.cfg` |
| 1 | blood crash: SIGSEGV (signal 11) addr=0x7ffecd46af28 (possible stack overflow) | community-kafka-tlaplus(1) | `corpus/community-kafka-tlaplus/groupprotocol/consumergroup/consumer_group_protocol.tla` + `corpus/community-kafka-tlaplus/groupprotocol/consumergroup/cg_3clients_safety.cfg` |
| 1 | blood crash: SIGSEGV (signal 11) addr=0x7ffedcd240c8 (possible stack overflow) | community-kafka-tlaplus(1) | `corpus/community-kafka-tlaplus/groupprotocol/consumergroup/consumer_group_protocol.tla` + `corpus/community-kafka-tlaplus/groupprotocol/consumergroup/cg_issue2_stale_fenced_crash.cfg` |
| 1 | blood crash: SIGSEGV (signal 11) addr=0x7ffd2b22a1c8 (possible stack overflow) | community-kafka-tlaplus(1) | `corpus/community-kafka-tlaplus/groupprotocol/consumergroup/consumer_group_protocol.tla` + `corpus/community-kafka-tlaplus/groupprotocol/consumergroup/cg_stress_p2_safety.cfg` |
| 1 | blood crash: SIGSEGV (signal 11) addr=0x7ffe890d3588 (possible stack overflow) | community-kafka-tlaplus(1) | `corpus/community-kafka-tlaplus/kraft/kip_853/kraft_kip_853.tla` + `corpus/community-kafka-tlaplus/kraft/kip_853/kip853_asymmetric_safety.cfg` |
| 1 | blood crash: SIGSEGV (signal 11) addr=0x7ffc70634698 (possible stack overflow) | community-kafka-tlaplus(1) | `corpus/community-kafka-tlaplus/kraft/kip_853/kraft_kip_853.tla` + `corpus/community-kafka-tlaplus/kraft/kip_853/kip853_issue4_isolated_follower_heal.cfg` |
| 1 | blood crash: SIGSEGV (signal 11) addr=0x7ffd195a7d78 (possible stack overflow) | community-kafka-tlaplus(1) | `corpus/community-kafka-tlaplus/kraft/kip_853/kraft_kip_853.tla` + `corpus/community-kafka-tlaplus/kraft/kip_853/kip853_symmetric_safety.cfg` |
| 1 | blood crash: SIGSEGV (signal 11) addr=0x7ffd39f83348 (possible stack overflow) | community-kafka-tlaplus(1) | `corpus/community-kafka-tlaplus/kraft/kip_996/kraft_kip_996.tla` + `corpus/community-kafka-tlaplus/kraft/kip_996/kip996_asymmetric_p2_safety.cfg` |
| 1 | blood crash: SIGSEGV (signal 11) addr=0x7ffcf8be9878 (possible stack overflow) | community-kafka-tlaplus(1) | `corpus/community-kafka-tlaplus/kraft/kip_996/kraft_kip_996.tla` + `corpus/community-kafka-tlaplus/kraft/kip_996/kip996_reconfig.cfg` |
| 1 | blood crash: SIGSEGV (signal 11) addr=0x7ffd86995418 (possible stack overflow) | community-kafka-tlaplus(1) | `corpus/community-kafka-tlaplus/transactions/diary/01_InitPidRequest/tlaplus/kafka_transactions.tla` + `corpus/community-kafka-tlaplus/transactions/diary/01_InitPidRequest/tlaplus/kafka_transactions.cfg` |
| 1 | blood crash: SIGSEGV (signal 11) addr=0x7ffd22638078 (possible stack overflow) | tla-ts(1) | `corpus/tla-ts/packages/tla-ts/tests/fixtures/typed-tier/IntegerUnions.tla` + `corpus/tla-ts/packages/tla-ts/tests/fixtures/typed-tier/IntegerUnions.cfg` |
| 1 | blood crash: SIGSEGV (signal 11) addr=0x7ffe2d649588 (possible stack overflow) | tla-ts(1) | `corpus/tla-ts/packages/tla-ts/tests/fixtures/typed-tier/NullableOutside.tla` + `corpus/tla-ts/packages/tla-ts/tests/fixtures/typed-tier/NullableOutside.cfg` |
| 1 | blood crash: SIGSEGV (signal 11) addr=0x7fffda9c5ff8 (possible stack overflow) | tla-ts(1) | `corpus/tla-ts/packages/tla-ts/tests/fixtures/typed-tier/SymmetricDeadlock.tla` + `corpus/tla-ts/packages/tla-ts/tests/fixtures/typed-tier/SymmetricDeadlock.cfg` |
| 1 | blood crash: SIGSEGV (signal 11) addr=0x7fff5af9cfa8 (possible stack overflow) | tla-ts(1) | `corpus/tla-ts/packages/tla-ts/tests/fixtures/typed-tier/SymmetricOptions.tla` + `corpus/tla-ts/packages/tla-ts/tests/fixtures/typed-tier/SymmetricOptions.cfg` |
| 1 | blood crash: SIGSEGV (signal 11) addr=0x7fff7ad23ff8 (possible stack overflow) | tla-ts(1) | `corpus/tla-ts/packages/tla-ts/tests/fixtures/typed-tier/SymmetricRotations.tla` + `corpus/tla-ts/packages/tla-ts/tests/fixtures/typed-tier/SymmetricRotations.cfg` |
| 1 | blood crash: SIGSEGV (signal 11) addr=0x7ffca36e83f8 (possible stack overflow) | tla-ts(1) | `corpus/tla-ts/packages/tla-ts/tests/fixtures/typed-tier/SymmetricViews.tla` + `corpus/tla-ts/packages/tla-ts/tests/fixtures/typed-tier/SymmetricViews.cfg` |
| 1 | blood crash: SIGSEGV (signal 11) addr=0x7ffedcd27778 (possible stack overflow) | community-kafka-tlaplus(1) | `corpus/community-kafka-tlaplus/groupprotocol/consumergroup/consumer_group_protocol.tla` + `corpus/community-kafka-tlaplus/groupprotocol/consumergroup/cg_basic_liveness.cfg` |
| 1 | blood crash: SIGSEGV (signal 11) addr=0x7fffa1f32618 (possible stack overflow) | community-kafka-tlaplus(1) | `corpus/community-kafka-tlaplus/groupprotocol/consumergroup/consumer_group_protocol.tla` + `corpus/community-kafka-tlaplus/groupprotocol/consumergroup/cg_large_sim.cfg` |
| 1 | blood crash: SIGSEGV (signal 11) addr=0x7ffd80de5f08 (possible stack overflow) | community-kafka-tlaplus(1) | `corpus/community-kafka-tlaplus/kraft/kip_853/kraft_kip_853.tla` + `corpus/community-kafka-tlaplus/kraft/kip_853/kip853_issue1_4_nondisruption.cfg` |
| 1 | blood crash: SIGSEGV (signal 11) addr=0x7ffd8a5d4118 (possible stack overflow) | community-kafka-tlaplus(1) | `corpus/community-kafka-tlaplus/kraft/kip_853/kraft_kip_853.tla` + `corpus/community-kafka-tlaplus/kraft/kip_853/kip853_reconfig.cfg` |
| 1 | blood crash: SIGSEGV (signal 11) addr=0x7fffedecad98 (possible stack overflow) | community-kafka-tlaplus(1) | `corpus/community-kafka-tlaplus/kraft/kip_996/kraft_kip_996.tla` + `corpus/community-kafka-tlaplus/kraft/kip_996/kip996_4node_safety.cfg` |
| 1 | blood crash: SIGSEGV (signal 11) addr=0x7ffecc906798 (possible stack overflow) | community-kafka-tlaplus(1) | `corpus/community-kafka-tlaplus/kraft/kip_996/kraft_kip_996.tla` + `corpus/community-kafka-tlaplus/kraft/kip_996/kip996_issue1_4_nondisruption.cfg` |
| 1 | blood crash: SIGSEGV (signal 11) addr=0x7ffd689b6188 (possible stack overflow) | community-kafka-tlaplus(1) | `corpus/community-kafka-tlaplus/kraft/kip_996/kraft_kip_996.tla` + `corpus/community-kafka-tlaplus/kraft/kip_996/kip996_reconfig_bfs.cfg` |
| 1 | blood crash: SIGSEGV (signal 11) addr=0x7ffc34c6ace8 (possible stack overflow) | community-kafka-tlaplus(1) | `corpus/community-kafka-tlaplus/transactions/diary/02_AddPartitionsToTxn/tlaplus/kafka_transactions.tla` + `corpus/community-kafka-tlaplus/transactions/diary/02_AddPartitionsToTxn/tlaplus/kafka_transactions.cfg` |
| 1 | quantifier domain must be a set | tla-ts(1) | `corpus/tla-ts/packages/tla-ts/tests/fixtures/cli-output/UnfingerprintedTupleBound.tla` + `corpus/tla-ts/packages/tla-ts/tests/fixtures/cli-output/UnfingerprintedTupleBound.cfg` |
| 1 | blood crash: SIGSEGV (signal 11) addr=0x7ffdae304eb0 (possible stack overflow) | tla-ts(1) | `corpus/tla-ts/packages/tla-ts/tests/fixtures/typed-tier/AsymmetricViews.tla` + `corpus/tla-ts/packages/tla-ts/tests/fixtures/typed-tier/AsymmetricViews.cfg` |
| 1 | blood crash: SIGSEGV (signal 11) addr=0x7fff61fb0048 (possible stack overflow) | tla-ts(1) | `corpus/tla-ts/packages/tla-ts/tests/fixtures/typed-tier/NullableRecords.tla` + `corpus/tla-ts/packages/tla-ts/tests/fixtures/typed-tier/NullableRecords.cfg` |
| 1 | record has no field 'val' | tlaplus(1) | `corpus/tlaplus/tlatools/org.lamport.tlatools/test-model/TESpecTest/TESpecRuntimeErrorTest.tla` + `corpus/tlaplus/tlatools/org.lamport.tlatools/test-model/TESpecTest/TESpecRuntimeErrorTest.cfg` |
| 1 | blood crash: SIGSEGV (signal 11) addr=0x7ffca1ff0788 (possible stack overflow) | tlaplus(1) | `corpus/tlaplus/tlatools/org.lamport.tlatools/test-model/pcal/Github776.tla` + `corpus/tlaplus/tlatools/org.lamport.tlatools/test-model/pcal/Github776.cfg` |
| 1 | blood crash: SIGSEGV (signal 11) addr=0x7ffdc2ca9ef0 (possible stack overflow) | tlaplus-examples(1) | `corpus/tlaplus-examples/specifications/SimplifiedFastPaxos/Paxos.tla` + `corpus/tlaplus-examples/specifications/SimplifiedFastPaxos/Paxos.cfg` |

## Differentials vs everystate

| cmp | source | spec | cfg | tb | es |
|---|---|---|---|---|---|
| verdict-mismatch | everystate | E.tla | E.some.cfg | timeout   | incomplete  5 |
| verdict-mismatch | everystate | V.tla | V.deadd.cfg | ok  4 | violated  4 |
| distinct-mismatch | everystate | Returns.tla | Returns.cfg | ok  1 | ok  116 |
| verdict-mismatch | tla-ts | SafetyProperty.tla | SafetyProperty.cfg | ok  4 | liveness Bounded 3 |
| distinct-mismatch | tla-ts | UnrecoveredViolation.tla | UnrecoveredViolation.cfg | ok  5 | ok  4 |
| verdict-mismatch | tla-ts | EmptySets.tla | EmptySets.cfg | ok  1 | assumption  0 |
| verdict-mismatch | tla-ts | Github1515Liveness.tla | Github1515Liveness.cfg | ok  1 | liveness Prop 1 |
| verdict-mismatch | tla-ts | SccResizeLiveness.tla | SccResizeLiveness.cfg | ok  96 | liveness Property 96 |
| verdict-mismatch | tla-ts | Github710d.tla | Github710dNoDeadlock.cfg | ok  4 | liveness NeverThree 4 |
| verdict-mismatch | tla-ts | Scoped.tla | Scoped.cfg | incomplete  20000 | violated Bounded 5 |
| verdict-mismatch | tla-ts | Unaliased.tla | Unaliased.cfg | ok  4 | violated  4 |
| verdict-mismatch | tla-ts | CounterStart.tla | CounterStart.cfg | violated TypeOK 2 | invariant-init TypeOK 1 |
| distinct-mismatch | tla-ts | CounterStop.tla | CounterStop.cfg | ok  4 | ok  3 |
| verdict-mismatch | tla-ts | TypeGuard.tla | TypeGuard.cfg | ok  3 | violated TypeOK 3 |
| verdict-mismatch | tla-ts | Fallback.tla | Fallback.cfg | timeout   | ok  310 |
| verdict-mismatch | tla-ts | Repeats.tla | Repeats.cfg | incomplete  20000 | timeout   |
| verdict-mismatch | tla-ts | Cycle.tla | Cycle.cfg | ok  2 | liveness Reaches 2 |
| verdict-mismatch | tla-ts | ContinueInitialPrint.tla | ContinueInitialPrint.cfg | ok  2 | invariant-init Positive 1 |
| verdict-mismatch | tla-ts | ContinueSuccessors.tla | ContinueSuccessors.cfg | violated YPositive 1 | invariant-init YPositive 1 |
| verdict-mismatch | tla-ts | CounterExample.tla | CounterExampleCycle.cfg | ok  3 | liveness Large 3 |
| verdict-mismatch | tla-ts | CounterExample.tla | CounterExampleStutter.cfg | ok  3 | liveness Large 3 |
| verdict-mismatch | tla-ts | Always.tla | Always.cfg | ok  4 | violated Small 3 |
| verdict-mismatch | tla-ts | ViewSteps.tla | ViewSteps.cfg | ok  4 | violated  4 |
| verdict-mismatch | tla-ts | ConstrainedDeadlock.tla | ConstrainedDeadlock.cfg | ok  3 | violated  2 |
| distinct-mismatch | tla-ts | ForallBranches.tla | ForallBranches.cfg | ok  1 | ok  4 |
| verdict-mismatch | tla-ts | GrowingSet.tla | GrowingSet.cfg | ok  31 | violated  31 |
| verdict-mismatch | tla-ts | LiveDeadlockMissed.tla | LiveDeadlockMissed.cfg | ok  8 | violated  8 |
| verdict-mismatch | tla-ts | PrimedAliases.tla | PrimedAliases.cfg | ok  6 | action-property Stable 4 |
| distinct-mismatch | tla-ts | ProjectedViews.tla | ProjectedViews.cfg | ok  37 | ok  12 |
| verdict-mismatch | tla-ts | RecordBounds.tla | RecordBounds.cfg | violated TypeOK 1 | ok  30 |
| distinct-mismatch | tla-ts | StepLoopBounds.tla | StepLoopBounds.cfg | ok  14 | ok  20 |
| verdict-mismatch | tla-ts | SubsetMembership.tla | SubsetMembership.cfg | timeout   | ok  32 |
| verdict-mismatch | tla-ts | Torus.tla | Torus.cfg | timeout   | ok  45076 |
| verdict-mismatch | tla-ts | ViolatedStep.tla | ViolatedStep.cfg | ok  24 | action-property Monotone 23 |
| verdict-mismatch | tla-ts | TokenRing.tla | TokenRing.cfg | timeout   | ok  3125 |
| verdict-mismatch | tla-ts | LazyExcept.tla | LazyExcept.cfg | ok  4 | violated  4 |
| verdict-mismatch | tlaplus | DieHard.tla | DieHard.cfg | ok  101 | violated Inv 54 |
| verdict-mismatch | tlaplus | DiffTrace.tla | DiffTraceMixedAlias.cfg | violated InvD 5 | setup-error  None |
| verdict-mismatch | tlaplus | DoInitFunctorProperty.tla | DoInitFunctorProperty.cfg | ok  11 | implied-init NotNine 9 |
| verdict-mismatch | tlaplus | Github1389Counting.tla | Github1389Counting.cfg | ok  2 | liveness CountAtMostFour 2 |
| verdict-mismatch | tlaplus | Github1389ViolatedB.tla | Github1389ViolatedB.cfg | ok  2 | liveness PropViolated 2 |
| verdict-mismatch | tlaplus | Github1455.tla | Github1455.cfg | violated Never 1 | setup-error  None |
| verdict-mismatch | tlaplus | Github1532Init.tla | Github1532Init.cfg | violated Inv 1 | invariant-init Inv 1 |
| verdict-mismatch | tlaplus | Github746.tla | Github746.cfg | violated Inv 1 | invariant-init Inv 1 |
| verdict-mismatch | tlaplus | Github971.tla | Github971c.cfg | ok  4 | liveness AtMostOnceC 4 |
| verdict-mismatch | tlaplus | TESpecDeadlockTest.tla | TESpecDeadlockTest.cfg | ok  5 | violated  5 |
| verdict-mismatch | tlaplus | ExitStatus.tla | BadInit.cfg | violated Inv 1 | invariant-init Inv 1 |
| verdict-mismatch | tlaplus | cf1s_folklore.tla | cf1s_folklore.cfg | timeout   | ok  10016 |
| verdict-mismatch | tlaplus | nbacg_guer01.tla | nbacg_guer01.cfg | timeout   | liveness AllCommit 24922 |
| verdict-mismatch | tlaplus | BasicMultiTrace.tla | MCLivenessProp.cfg | ok  61 | violated  61 |
| distinct-mismatch | tlaplus | BasicMultiTrace.tla | MCWithConstraint.cfg | ok  61 | ok  41 |
| verdict-mismatch | tlaplus | test19.tla | test19.cfg | timeout   | ok  400000 |
| distinct-mismatch | tlaplus-examples | DiningPhilosophersPCal.tla | DiningPhilosophersPCal.cfg | ok  1 | ok  67 |
| verdict-mismatch | workspace-aetherdex | HookBufferWraparound.tla | HookBufferWraparoundBuggyOverwritten.cfg | timeout   | violated NoServedOverwritten 6159 |
| verdict-mismatch | workspace-aetherdex | TwapBuffer.tla | TwapBufferReachability.cfg | ok  7 | violated NeverFull 650 |
| verdict-mismatch | workspace-goflux | RuleStrategy.tla | RuleStrategyNeg.cfg | timeout   | ok  480 |
| verdict-mismatch | workspace-nexus-arc | GatewayJobs.tla | GatewayJobs.cfg | timeout   | ok  5841 |
| verdict-mismatch | workspace-perpflip | HlPaperLane.tla | HlPaperLaneBuggyFunding.cfg | timeout   | violated FundingMonotonic 100 |
| verdict-mismatch | workspace-perpflip | LiveOrderLifecycle.tla | LiveOrderLifecycle.cfg | timeout   | ok  228 |
| verdict-mismatch | workspace-perpflip | LiveOrderLifecycle.tla | LiveOrderLifecycleBuggyKill.cfg | timeout   | violated KillNeverCancelsFilled 936 |
| verdict-mismatch | workspace-perpflip | RotationRebalance.tla | RotationRebalance.cfg | timeout   | ok  44 |
| verdict-mismatch | workspace-perpflip | RotationRebalance.tla | RotationRebalanceFixed.cfg | timeout   | ok  44 |
| verdict-mismatch | workspace-prism-liquidity-agent | CircuitBreakerOwnership.tla | CircuitBreakerOwnershipFixed.cfg | timeout   | ok  1299 |
| verdict-mismatch | workspace-prism-liquidity-agent | Cooldown.tla | CooldownExitBuggy.cfg | timeout   | violated CooldownNeverBlocksExit 256 |
| verdict-mismatch | workspace-prism-liquidity-agent | Cooldown.tla | CooldownLedgerBuggy.cfg | timeout   | violated UnreadableLedgerBlocksEnter 9 |
| verdict-mismatch | workspace-prism-liquidity-agent | Cooldown.tla | CooldownReadFailFixed.cfg | timeout   | ok  17550 |
| verdict-mismatch | workspace-prism-liquidity-agent | FeeDecayExit.tla | FeeDecayExitHoldBiasBuggy.cfg | timeout   | violated FeeDecayHoldBiasSuppressed 13171 |
| verdict-mismatch | workspace-prism-liquidity-agent | FeeDecayExit.tla | FeeDecayExitPriorityBuggy.cfg | timeout   | violated FeeDecayNeverPreemptsCapital 12812 |
| verdict-mismatch | workspace-prism-liquidity-agent | JupiterSwapV2.tla | JupiterSwapV2RfqMutatedBuggy.cfg | timeout   | violated SubmittedOnlyUnmutatedRfq 37984 |
| verdict-mismatch | workspace-prism-liquidity-agent | PositionsRisk.tla | PositionsRiskCooldownBuggy.cfg | ok  6 | violated CooldownBlocksEnter 205 |
| verdict-mismatch | workspace-prism-liquidity-agent | PositionsRisk.tla | PositionsRiskPoolCapBuggy.cfg | ok  6 | violated PoolCountWithinCap 34 |
| verdict-mismatch | workspace-prism-liquidity-agent | Proposals.tla | ProposalsExitDowngradeBuggy.cfg | timeout   | violated ExitNeverDowngraded 3703 |
| verdict-mismatch | workspace-prism-liquidity-agent | Proposals.tla | ProposalsReplaceApprovedBuggy.cfg | timeout   | violated ApprovedProposalNeverReplaced 647 |
| verdict-mismatch | workspace-prism-liquidity-agent | Resilience.tla | ResilienceAllParkedBuggy.cfg | violated AllParkedRejectsWithoutCall 5 | invariant-init AllParkedRejectsWithoutCall 1797 |
| verdict-mismatch | workspace-prism-liquidity-agent | Resilience.tla | ResilienceCapabilityBuggy.cfg | violated CapabilityNeverStrikes 49 | invariant-init CapabilityNeverStrikes 1937 |
| verdict-mismatch | workspace-prism-liquidity-agent | RwaMarketHours.tla | RwaMarketHoursIgnoreEnterBuggy.cfg | violated ClosedRwaBlocksEnter 1 | invariant-init ClosedRwaBlocksEnter 1 |
| verdict-mismatch | workspace-prism-liquidity-agent | TxHistory.tla | TxHistoryFixed.cfg | timeout   | ok  592 |
| verdict-mismatch | everystate | E.tla | E.half.cfg | ok  12 | incomplete  6 |
| verdict-mismatch | everystate | V.tla | V.ap.cfg | ok  9 | action-property AP 9 |
| verdict-mismatch | everystate | V.tla | V.inv0.cfg | violated Inv0 2 | invariant-init Inv0 2 |
| verdict-mismatch | everystate | W.tla | W.also.cfg | ok  4 | violated Safe3 4 |
| distinct-mismatch | everystate | RecordIn.tla | RecordIn.cfg | ok  2 | ok  5 |
| verdict-mismatch | tla-ts | Behaviors.tla | Behaviors.cfg | ok  5 | violated  5 |
| verdict-mismatch | tla-ts | Renamed.tla | Renamed.cfg | ok  1 | setup-error  None |
| verdict-mismatch | tla-ts | InitialInvariant.tla | InitialInvariant.cfg | violated Inv 1 | invariant-init Inv 1 |
| verdict-mismatch | tla-ts | ViewLasso.tla | ViewLasso.cfg | ok  2 | liveness Prop 1 |
| verdict-mismatch | tla-ts | CounterGuard.tla | CounterGuard.cfg | incomplete  20000 | violated TypeOK 2 |
| verdict-mismatch | tla-ts | CounterInitPast.tla | CounterInitPast.cfg | violated NotNine 1 | invariant-init NotNine 0 |
| verdict-mismatch | tla-ts | CounterInitPastHolds.tla | CounterInitPastHolds.cfg | incomplete  20000 | ok  0 |
| verdict-mismatch | tla-ts | HiddenClock.tla | HiddenClock.cfg | ok  4 | liveness EndsAtZero 2 |
| verdict-mismatch | tla-ts | Fallback.tla | FallbackInvariant.cfg | timeout   | violated Inv 61 |
| verdict-mismatch | tla-ts | Undiameter.tla | Undiameter.cfg | ok  2 | liveness Prop 2 |
| verdict-mismatch | tla-ts | DoInitFunctorInvariantContinue.tla | DoInitFunctorInvariantContinue.cfg | ok  11 | invariant-init Inv 1 |
| verdict-mismatch | tla-ts | CounterExample.tla | CounterExampleDeadlock.cfg | ok  3 | violated  3 |
| verdict-mismatch | tla-ts | ActionConstraints.tla | ActionConstraints.cfg | ok  25 | liveness Reaches 25 |
| distinct-mismatch | tla-ts | BoundOrder.tla | BoundOrder.cfg | ok  21 | ok  4 |
| distinct-mismatch | tla-ts | EmptyReplies.tla | EmptyReplies.cfg | ok  9 | ok  33 |
| verdict-mismatch | tla-ts | LateCycle.tla | LateCycle.cfg | ok  1681 | liveness Settles 1681 |
| verdict-mismatch | tla-ts | LiveDeadlockViolated.tla | LiveDeadlockViolated.cfg | ok  8 | violated Reaches 7 |
| verdict-mismatch | tla-ts | RepeatedActions.tla | RepeatedActions.cfg | timeout   | ok  178 |
| verdict-mismatch | tla-ts | UnionMembership.tla | UnionMembership.cfg | timeout   | ok  32 |
| verdict-mismatch | tla-ts | ValueOverride.tla | ValueOverride.cfg | ok  6 | setup-error  None |
| verdict-mismatch | tla-ts | ReadersWriters.tla | ReadersWriters.cfg | timeout   | ok  390 |
| verdict-mismatch | tla-ts | Recover.tla | Recover.cfg | ok  4 | liveness Never 3 |
| verdict-mismatch | tla-ts | NextExcept.tla | NextExcept.cfg | ok  4 | violated  4 |
| verdict-mismatch | tlaplus | DiffTrace.tla | DiffTraceMixedAliasLasso.cfg | ok  5 | setup-error  None |
| verdict-mismatch | tlaplus | DoInitFunctorInvariant.tla | DoInitFunctorInvariant.cfg | ok  11 | invariant-init NotNine 9 |
| verdict-mismatch | tlaplus | Github1389ViolatedC.tla | Github1389ViolatedC.cfg | ok  100 | liveness PropViolated 100 |
| verdict-mismatch | tlaplus | Github1515Liveness.tla | Github1515Liveness.cfg | ok  1 | liveness Prop 1 |
| verdict-mismatch | tlaplus | Github1559.tla | Github1559e.cfg | ok  4 | liveness NoWitness 4 |
| verdict-mismatch | tlaplus | Github710d.tla | Github710d.cfg | ok  4 | violated  4 |
| verdict-mismatch | tlaplus | Github971.tla | Github971d.cfg | ok  2 | liveness LeadsTo 2 |
| verdict-mismatch | tlaplus | SystemLoop.tla | SystemLoop.cfg | ok  4 | liveness Liveness 4 |
| verdict-mismatch | tlaplus | TESpecDependencyTest.tla | TESpecDependencyTest.cfg | ok  4 | setup-error  None |
| verdict-mismatch | tlaplus | Test2a.tla | Test2a.cfg | ok  5 | liveness Prop1 5 |
| verdict-mismatch | tlaplus | UserModuleOverride.tla | UserModuleOverride.cfg | ok  2 | liveness Prop 2 |
| verdict-mismatch | tlaplus | bcastByz.tla | bcastByz.cfg | timeout   | ok  45 |
| verdict-mismatch | tlaplus | Lock.tla | Lock.cfg | ok  12 | liveness WaitingLeadsToCS 12 |
| verdict-mismatch | tlaplus | BasicMultiTrace.tla | MC.cfg | ok  61 | violated  61 |
| verdict-mismatch | tlaplus | BasicMultiTrace.tla | MCUnderspecInit.cfg | ok  61 | init-error  0 |
| verdict-mismatch | tlaplus | BenchmarkSpec.tla | MCInv.cfg | incomplete  20000 | timeout   |
| verdict-mismatch | tlaplus-examples | nbacc_ray97.tla | nbacc_ray97.cfg | timeout   | ok  3016 |
| verdict-mismatch | workspace-aetherdex | HookBufferWraparound.tla | HookBufferWraparoundBuggySaturate.cfg | timeout   | violated CumCongruentMod 1143 |
| verdict-mismatch | workspace-beam-clmm | BeamDecision.tla | BeamDecision.cfg | timeout   | ok  12992 |
| verdict-mismatch | workspace-perpflip | HlPaperLane.tla | HlPaperLaneBuggyPerCoin.cfg | timeout   | violated AtMostOneOpenPerCoin 7016 |
| verdict-mismatch | workspace-perpflip | LiveOrderLifecycle.tla | LiveOrderLifecycleBuggyArmed.cfg | timeout   | violated NeverSubmitWhenUnarmedOrKeyless 440 |
| verdict-mismatch | workspace-perpflip | LiveOrderLifecycle.tla | LiveOrderLifecycleBuggyReconcile.cfg | timeout   | violated ReconcileMatchesVenue 937 |
| verdict-mismatch | workspace-perpflip | RotationRebalance.tla | RotationRebalanceBuggyClaim.cfg | timeout   | violated RebalanceOnlyAfterClaim 23 |
| verdict-mismatch | workspace-prism-liquidity-agent | Cooldown.tla | CooldownLedgerFixed.cfg | timeout   | ok  9461 |
| verdict-mismatch | workspace-prism-liquidity-agent | CopySignalV2AndPack.tla | CopySignalV2AndPackFixed.cfg | timeout   | ok  46080 |
| verdict-mismatch | workspace-prism-liquidity-agent | DailyDrawdownLatch.tla | DailyDrawdownLatchRolloverBuggy.cfg | timeout   | violated ResolvedImpliesRecovered 18518 |
| verdict-mismatch | workspace-prism-liquidity-agent | FeeDecayExit.tla | FeeDecayExitDecayBuggy.cfg | timeout   | violated FeeDecayImpliesDecayed 12793 |
| verdict-mismatch | workspace-prism-liquidity-agent | FeeDecayExit.tla | FeeDecayExitLaneBuggy.cfg | timeout   | violated FeeDecayNormalLaneOnly 12337 |
| verdict-mismatch | workspace-prism-liquidity-agent | FeeDecayExit.tla | FeeDecayExitUnmeasuredBuggy.cfg | timeout   | violated FeeDecayRequiresMeasured 12793 |
| verdict-mismatch | workspace-prism-liquidity-agent | Ledger.tla | LedgerSettlementFixed.cfg | timeout   | ok  51793 |
| verdict-mismatch | workspace-prism-liquidity-agent | PositionsRisk.tla | PositionsRiskExitGateBuggy.cfg | ok  6 | violated ExitAlwaysAllowed 68 |
| verdict-mismatch | workspace-prism-liquidity-agent | PositionsRisk.tla | PositionsRiskRebalanceGateBuggy.cfg | ok  6 | violated EnterOnlyGatesNeverBlockRebalance 68 |
| verdict-mismatch | workspace-prism-liquidity-agent | Proposals.tla | ProposalsStaleApproveBuggy.cfg | timeout   | violated StaleProposalNeverApproved 5801 |
| verdict-mismatch | workspace-prism-liquidity-agent | RaydiumPaper.tla | RaydiumPaperFixed.cfg | timeout   | ok  27297 |
| verdict-mismatch | workspace-prism-liquidity-agent | Resilience.tla | ResilienceAuthNoParkBuggy.cfg | violated AuthQuotaTerminalParksLeg 1 | invariant-init AuthQuotaTerminalParksLeg 1953 |
| verdict-mismatch | workspace-prism-liquidity-agent | Resilience.tla | ResilienceFixed.cfg | timeout   | ok  5376 |
| verdict-mismatch | workspace-prism-liquidity-agent | RwaMarketHours.tla | RwaMarketHoursBlockWhenOpenBuggy.cfg | violated OpenSessionNeverBlocks 1 | invariant-init OpenSessionNeverBlocks 1 |
| verdict-mismatch | workspace-prism-liquidity-agent | VersionPolicy.tla | VersionPolicyExitBlockBuggy.cfg | violated NoNonEnterActionBlocked 2 | invariant-init NoNonEnterActionBlocked 1 |
| verdict-mismatch | everystate | IOExecFixture.tla | IOExecFixture.cfg | ok  1 | assumption  0 |
| verdict-mismatch | everystate | V.tla | V.apseen.cfg | ok  10 | action-property APseen 9 |
| verdict-mismatch | everystate | W.tla | W.dead.cfg | ok  5 | violated  3 |
| verdict-mismatch | everystate | SubsetMemo.tla | SubsetMemo.cfg | timeout   | ok  40960 |
| verdict-mismatch | everystate | PrecConflict.tla | PrecConflict.cfg | ok  3 | setup-error  None |
| verdict-mismatch | tla-ts | AssumptionFalse.tla | AssumptionFalse.cfg | ok  1 | assumption  0 |
| verdict-mismatch | tla-ts | Lasso.tla | Lasso.cfg | ok  2 | liveness Prop 2 |
| verdict-mismatch | tla-ts | NonBooleanLasso.tla | NonBooleanLasso.cfg | ok  3 | liveness Reach 3 |
| verdict-mismatch | tla-ts | Counter.tla | Counter.cfg | ok  4 | violated  4 |
| verdict-mismatch | tla-ts | PossibleFail.tla | PossibleFailNoTransTest.cfg | ok  1 | violated  1 |
| verdict-mismatch | tla-ts | Excluded.tla | Excluded.cfg | ok  5 | liveness Live 3 |
| verdict-mismatch | tla-ts | MediaPlayerFixed.tla | MediaPlayerFixed.cfg | violated LoudWhenStopped 10 | ok  11 |
| distinct-mismatch | tla-ts | Bounded.tla | Bounded.cfg | ok  3 | ok  2 |
| verdict-mismatch | tla-ts | ActionFails.tla | ActionFails.cfg | ok  20 | action-property Falls 3 |
| verdict-mismatch | tla-ts | BoundedQueues.tla | BoundedQueues.cfg | violated TypeOK 1 | ok  25 |
| verdict-mismatch | tla-ts | DeadlockedCounters.tla | DeadlockedCounters.cfg | ok  11 | violated  11 |
| verdict-mismatch | tla-ts | LateDeadlock.tla | LateDeadlock.cfg | ok  2001 | violated  2001 |
| verdict-mismatch | tla-ts | MaskedCounters.tla | MaskedCounters.cfg | timeout   | ok  28561 |
| verdict-mismatch | tla-ts | PrimedShrinks.tla | PrimedShrinks.cfg | ok  48 | action-property Shrinks 2 |
| verdict-mismatch | tla-ts | ProjectedDeadlock.tla | ProjectedDeadlock.cfg | timeout   | violated  5 |
| verdict-mismatch | tla-ts | RecordMembership.tla | RecordMembership.cfg | timeout   | ok  12 |
| distinct-mismatch | tla-ts | RecursiveOperators.tla | RecursiveOperators.cfg | ok  183 | ok  243 |
| distinct-mismatch | tla-ts | ScalarMemberships.tla | ScalarMemberships.cfg | ok  32 | ok  19 |
| verdict-mismatch | tla-ts | ShallowDeadlock.tla | ShallowDeadlock.cfg | ok  9 | violated  7 |
| verdict-mismatch | tla-ts | StringFields.tla | StringFields.cfg | violated Bounded 195 | ok  52 |
| verdict-mismatch | tla-ts | SubsetOutside.tla | SubsetOutside.cfg | timeout   | violated TypeOK 5 |
| verdict-mismatch | tla-ts | UnionOutside.tla | UnionOutside.cfg | timeout   | violated TypeOK 5 |
| verdict-mismatch | tla-ts | OperatorExcept.tla | OperatorExcept.cfg | ok  4 | violated  4 |
| verdict-mismatch | tlaplus | test19.tla | test19.cfg | timeout   | ok  400000 |
| verdict-mismatch | tlaplus | DiffTrace.tla | DiffTraceFailingAlias.cfg | violated InvD 5 | setup-error  None |
| verdict-mismatch | tlaplus | DiffTrace.tla | DiffTraceSafetyProp.cfg | ok  5 | setup-error  None |
| verdict-mismatch | tlaplus | DiffTraceTypeChange.tla | DiffTraceTypeChangeLasso.cfg | ok  4 | violated  4 |
| verdict-mismatch | tlaplus | DoInitFunctorInvariantContinue.tla | DoInitFunctorInvariantContinue.cfg | ok  11 | invariant-init Inv 1 |
| verdict-mismatch | tlaplus | Github1389StateGuard.tla | Github1389StateGuard.cfg | ok  4 | timeout   |
| verdict-mismatch | tlaplus | Github1559.tla | Github1559b.cfg | ok  3 | liveness Cycles 3 |
| verdict-mismatch | tlaplus | Github971.tla | Github971a.cfg | ok  2 | liveness AtMostOnce 2 |
| verdict-mismatch | tlaplus | LetDef1Boxed.tla | LetDef1Boxedb.cfg | ok  2 | action-property Prop2 2 |
| verdict-mismatch | tlaplus | ModuleOverwrites.tla | ModuleOverwrites.cfg | ok  1 | invariant-init InvAsModuleOverwrite 1 |
| verdict-mismatch | tlaplus | PossibleFail.tla | PossibleFailNoTransTest.cfg | ok  1 | violated  1 |
| verdict-mismatch | tlaplus | PostConditionsTest.tla | PostConditionsTest.cfg | ok  4 | violated  4 |
| verdict-mismatch | tlaplus | SccResizeLiveness.tla | SccResizeLiveness.cfg | ok  96 | liveness Property 96 |
| verdict-mismatch | tlaplus | ExitStatus.tla | Safe.cfg | ok  2 | violated  2 |
| verdict-mismatch | tlaplus | Test3.tla | Test3.cfg | ok  3 | liveness Prop1 3 |
| verdict-mismatch | tlaplus | UserModuleOverrideAnnotation.tla | UserModuleOverrideAnnotation.cfg | ok  1 | liveness Prop 1 |
| verdict-mismatch | tlaplus | M.tla | M.cfg | timeout   | ok  192 |
| verdict-mismatch | tlaplus | bcastFolklore.tla | bcastFolklore.cfg | timeout   | liveness CrashCountInfOftenZero 2632 |
| distinct-mismatch | tlaplus | FairSeq.tla | FairSeq.cfg | ok  1 | ok  12 |
| verdict-mismatch | tlaplus | BasicMultiTrace.tla | MCActionProp.cfg | ok  61 | action-property ActionProp 12 |
| verdict-mismatch | tlaplus | BasicMultiTrace.tla | MCInv.cfg | ok  61 | violated Inv 22 |
| verdict-mismatch | tlaplus | BasicMultiTrace.tla | MCUnderspecNext.cfg | ok  61 | incomplete  1 |
| verdict-mismatch | tlaplus-examples | TokenRing.tla | TokenRing.cfg | incomplete  20000 | timeout   |
| verdict-mismatch | workspace-aetherdex | EntryFeeConservation.tla | EntryFeeConservation.cfg | timeout   | ok  204 |
| verdict-mismatch | workspace-aetherdex | HookBufferWraparound.tla | HookBufferWraparoundBuggyStale.cfg | timeout   | violated NoStaleUse 6116 |
| distinct-mismatch | workspace-aetherdex | TwapBuffer.tla | TwapBuffer.cfg | ok  7 | ok  15931 |
| verdict-mismatch | workspace-perpflip | HlPaperLane.tla | HlPaperLane.cfg | timeout   | ok  7697 |
| verdict-mismatch | workspace-perpflip | HlPaperLane.tla | HlPaperLaneBuggySold.cfg | timeout   | violated SoldPctMonotonic 104 |
| verdict-mismatch | workspace-perpflip | LiveOrderLifecycle.tla | LiveOrderLifecycleBuggyCaps.cfg | timeout   | violated AllowlistAndCapsRespected 516 |
