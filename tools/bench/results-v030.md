# tla-blood benchmark results

Raw: 568/2063 cases produce ok/violated (27.5%), elapsed 190s, everystate=on.
Valid-input oracle (everystate returns ok/violated): 421/1212 produce a verdict (34.7%); exact match (verdict, invariant name, distinct count): 355/1212 (29.3%).

| source | cases | pass | violated | error | timeout | es compared | match | mismatch | es-error (tb ok) |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| community-fpaxos-tlaplus | 1 | 0 | 0 | 1 | 0 | 0 | 0 | 0 | 0 |
| community-kafka-tlaplus | 35 | 0 | 0 | 35 | 0 | 35 | 0 | 0 | 0 |
| community-tlaplus-communitymodules | 4 | 0 | 0 | 4 | 0 | 3 | 0 | 0 | 0 |
| community-tlaplus-specs | 2 | 0 | 0 | 2 | 0 | 2 | 0 | 0 | 0 |
| everystate | 107 | 43 | 10 | 62 | 2 | 90 | 25 | 16 | 4 |
| tla-ts | 719 | 236 | 54 | 467 | 16 | 533 | 129 | 91 | 32 |
| tlaplus | 724 | 127 | 23 | 589 | 8 | 629 | 62 | 64 | 13 |
| tlaplus-examples | 242 | 5 | 1 | 226 | 11 | 240 | 11 | 5 | 0 |
| workspace-aetherdex | 23 | 17 | 13 | 0 | 6 | 23 | 18 | 5 | 0 |
| workspace-beam-clmm | 1 | 0 | 0 | 0 | 1 | 1 | 0 | 1 | 0 |
| workspace-goflux | 5 | 0 | 0 | 3 | 2 | 5 | 0 | 2 | 0 |
| workspace-meets-match | 1 | 1 | 0 | 0 | 0 | 1 | 1 | 0 | 0 |
| workspace-nexus-arc | 9 | 9 | 9 | 0 | 0 | 9 | 1 | 8 | 0 |
| workspace-open-polymarket | 5 | 3 | 1 | 2 | 0 | 5 | 3 | 0 | 0 |
| workspace-perpflip | 19 | 7 | 5 | 0 | 12 | 19 | 7 | 12 | 0 |
| workspace-prism-liquidity-agent | 166 | 120 | 92 | 8 | 38 | 158 | 115 | 43 | 0 |

## Failure groups (tla-blood errors, normalised)

| count | error | sources | minimal repro |
|---:|---|---|---|
| 590 | parse error at line 26: expected ')', found ':' | tlaplus(247), tla-ts(156), tlaplus-examples(142), everystate(42), community-tlaplus-communitymodules(2), community-tlaplus-specs(1) | `corpus/community-tlaplus-communitymodules/tests/GH037/ShiVizTests.tla` + `corpus/community-tlaplus-communitymodules/tests/GH037/ShiVizTests.cfg` |
| 161 | unknown operator 'Init' for Init | tlaplus(92), tlaplus-examples(39), tla-ts(28), community-tlaplus-communitymodules(1), everystate(1) | `corpus/community-tlaplus-communitymodules/tests/AllTests.tla` + `corpus/community-tlaplus-communitymodules/tests/AllTests.cfg` |
| 129 | unknown operator 'Seq' | tlaplus(82), tla-ts(46), tlaplus-examples(1) | `corpus/tla-ts/packages/tla-ts/benchmarks/queue/Queue.tla` + `corpus/tla-ts/packages/tla-ts/benchmarks/queue/Queue.cfg` |
| 82 | parse error at line 14: unexpected token ':' at top level | tlaplus(44), tla-ts(20), tlaplus-examples(18) | `corpus/tla-ts/packages/tla-ts/tests/fixtures/bags/BagsTest.tla` + `corpus/tla-ts/packages/tla-ts/tests/fixtures/bags/BagsTest.cfg` |
| 68 | unknown identifier 'con_unfenced' | tla-ts(41), tlaplus(13), everystate(5), tlaplus-examples(4), community-kafka-tlaplus(2), workspace-open-polymarket(2), community-tlaplus-communitymodules(1) | `corpus/community-kafka-tlaplus/kafka_data_replication/kraft/kip-966/kafka_replication_kip_966.tla` + `corpus/community-kafka-tlaplus/kafka_data_replication/kraft/kip-966/kafka_replication_kip_966.cfg` |
| 55 | unknown invariant 'Foo' | tla-ts(20), tlaplus(19), tlaplus-examples(14), everystate(2) | `corpus/everystate/test/pcal/OkCfgHasSpec.tla` + `corpus/everystate/test/pcal/OkCfgHasSpec.cfg` |
| 54 | parse error at line 8: expected an identifier, found '{' | tlaplus(39), tla-ts(8), tlaplus-examples(4), workspace-goflux(3) | `corpus/tla-ts/packages/tla-ts/tests/fixtures/bags/test36.tla` + `corpus/tla-ts/packages/tla-ts/tests/fixtures/bags/test36.cfg` |
| 12 | primed variable 'current' is not bound | tlaplus(7), tla-ts(3), tlaplus-examples(2) | `corpus/tla-ts/packages/tla-ts/tests/fixtures/typed-tier/PrimedLets.tla` + `corpus/tla-ts/packages/tla-ts/tests/fixtures/typed-tier/PrimedLets.cfg` |
| 9 | SUBSET of a set with more than 16 elements is too large | tlaplus(7), everystate(1), tla-ts(1) | `corpus/everystate/test/regress/port/LazyCup.tla` + `corpus/everystate/test/regress/port/LazyCup.cfg` |
| 8 |  | tla-ts(4), tlaplus(4) | `corpus/tla-ts/packages/tla-ts/tests/fixtures/modules/Scoped.tla` + `corpus/tla-ts/packages/tla-ts/tests/fixtures/modules/Scoped.cfg` |
| 7 | temporal operator [] cannot be evaluated | tlaplus(6), community-tlaplus-specs(1) | `corpus/community-tlaplus-specs/Watchdog.tla` + `corpus/community-tlaplus-specs/Watchdog.cfg` |
| 6 | arithmetic requires integers | everystate(6) | `corpus/everystate/test/coverage/E.tla` + `corpus/everystate/test/coverage/E.first.cfg` |
| 5 | variable 'y' is not assigned | tla-ts(3), everystate(2) | `corpus/everystate/test/coverage/D.tla` + `corpus/everystate/test/coverage/D.S2.cfg` |
| 5 | parse error at line 3: unexpected symbol '\X' | tlaplus(4), tla-ts(1) | `corpus/tla-ts/packages/tla-ts/tests/fixtures/cli-output/PrefixProduct.tla` + `corpus/tla-ts/packages/tla-ts/tests/fixtures/cli-output/PrefixProduct.cfg` |
| 5 | Len requires a sequence | tla-ts(5) | `corpus/tla-ts/packages/tla-ts/tests/fixtures/typed-tier/DomainFunctions.tla` + `corpus/tla-ts/packages/tla-ts/tests/fixtures/typed-tier/DomainFunctions.cfg` |
| 4 | \o requires sequences | tla-ts(4) | `corpus/tla-ts/packages/tla-ts/tests/fixtures/state-graph/LongStates.tla` + `corpus/tla-ts/packages/tla-ts/tests/fixtures/state-graph/LongStates.cfg` |
| 4 | parse error at line 27: expected THEN, found 'Step' | tlaplus(4) | `corpus/tlaplus/general/tests/test20.tla` + `corpus/tlaplus/general/tests/test20.cfg` |
| 3 | division by zero | everystate(2), tla-ts(1) | `corpus/everystate/test/coverage/Paren.tla` + `corpus/everystate/test/coverage/Paren.cfg` |
| 3 | unknown operator 'Next' for Next | tlaplus(2), tla-ts(1) | `corpus/tla-ts/packages/tla-ts/tests/fixtures/cli-output/NoNext.tla` + `corpus/tla-ts/packages/tla-ts/tests/fixtures/cli-output/NoNext.cfg` |
| 2 | tuple index 3 out of bounds | everystate(1), tla-ts(1) | `corpus/everystate/test/coverage/E.tla` + `corpus/everystate/test/coverage/E.invq.cfg` |
| 2 | CHOOSE found no satisfying value | tla-ts(2) | `corpus/tla-ts/packages/tla-ts/tests/fixtures/state-graph/FailedInvariant.tla` + `corpus/tla-ts/packages/tla-ts/tests/fixtures/state-graph/FailedInvariant.cfg` |
| 1 | blood crash: SIGSEGV (signal 11) addr=0x7ffc1add7458 (possible stack overflow) | community-kafka-tlaplus(1) | `corpus/community-kafka-tlaplus/groupprotocol/consumergroup/consumer_group_protocol.tla` + `corpus/community-kafka-tlaplus/groupprotocol/consumergroup/cg_3clients_liveness.cfg` |
| 1 | blood crash: SIGSEGV (signal 11) addr=0x7ffe020c7568 (possible stack overflow) | community-kafka-tlaplus(1) | `corpus/community-kafka-tlaplus/groupprotocol/consumergroup/consumer_group_protocol.tla` + `corpus/community-kafka-tlaplus/groupprotocol/consumergroup/cg_3clients_safety.cfg` |
| 1 | blood crash: SIGSEGV (signal 11) addr=0x7ffee938c318 (possible stack overflow) | community-kafka-tlaplus(1) | `corpus/community-kafka-tlaplus/groupprotocol/consumergroup/consumer_group_protocol.tla` + `corpus/community-kafka-tlaplus/groupprotocol/consumergroup/cg_basic_liveness.cfg` |
| 1 | blood crash: SIGSEGV (signal 11) addr=0x7ffd79766848 (possible stack overflow) | community-kafka-tlaplus(1) | `corpus/community-kafka-tlaplus/groupprotocol/consumergroup/consumer_group_protocol.tla` + `corpus/community-kafka-tlaplus/groupprotocol/consumergroup/cg_issue1a_retriable_hb_double_assign.cfg` |
| 1 | blood crash: SIGSEGV (signal 11) addr=0x7fffd8345e08 (possible stack overflow) | community-kafka-tlaplus(1) | `corpus/community-kafka-tlaplus/groupprotocol/consumergroup/consumer_group_protocol.tla` + `corpus/community-kafka-tlaplus/groupprotocol/consumergroup/cg_issue1b_metadata_lag_double_assign.cfg` |
| 1 | blood crash: SIGSEGV (signal 11) addr=0x7ffc28754c98 (possible stack overflow) | community-kafka-tlaplus(1) | `corpus/community-kafka-tlaplus/groupprotocol/consumergroup/consumer_group_protocol.tla` + `corpus/community-kafka-tlaplus/groupprotocol/consumergroup/cg_issue2_stale_fenced_crash.cfg` |
| 1 | blood crash: SIGSEGV (signal 11) addr=0x7ffef2ad0b88 (possible stack overflow) | community-kafka-tlaplus(1) | `corpus/community-kafka-tlaplus/groupprotocol/consumergroup/consumer_group_protocol.tla` + `corpus/community-kafka-tlaplus/groupprotocol/consumergroup/cg_large_sim.cfg` |
| 1 | blood crash: SIGSEGV (signal 11) addr=0x7ffe837c7938 (possible stack overflow) | community-kafka-tlaplus(1) | `corpus/community-kafka-tlaplus/groupprotocol/consumergroup/consumer_group_protocol.tla` + `corpus/community-kafka-tlaplus/groupprotocol/consumergroup/cg_metadata_liveness.cfg` |
| 1 | blood crash: SIGSEGV (signal 11) addr=0x7ffd9858cfa8 (possible stack overflow) | community-kafka-tlaplus(1) | `corpus/community-kafka-tlaplus/groupprotocol/consumergroup/consumer_group_protocol.tla` + `corpus/community-kafka-tlaplus/groupprotocol/consumergroup/cg_offload_liveness.cfg` |
| 1 | blood crash: SIGSEGV (signal 11) addr=0x7ffe2ec60ff8 (possible stack overflow) | community-kafka-tlaplus(1) | `corpus/community-kafka-tlaplus/groupprotocol/consumergroup/consumer_group_protocol.tla` + `corpus/community-kafka-tlaplus/groupprotocol/consumergroup/cg_stress_p2_safety.cfg` |
| 1 | blood crash: SIGSEGV (signal 11) addr=0x7ffd78de3a08 (possible stack overflow) | community-kafka-tlaplus(1) | `corpus/community-kafka-tlaplus/kraft/kip_853/kraft_kip_853.tla` + `corpus/community-kafka-tlaplus/kraft/kip_853/kip853_4node_safety.cfg` |
| 1 | blood crash: SIGSEGV (signal 11) addr=0x7fff24ced2a8 (possible stack overflow) | community-kafka-tlaplus(1) | `corpus/community-kafka-tlaplus/kraft/kip_853/kraft_kip_853.tla` + `corpus/community-kafka-tlaplus/kraft/kip_853/kip853_asymmetric_safety.cfg` |
| 1 | blood crash: SIGSEGV (signal 11) addr=0x7fffe482be48 (possible stack overflow) | community-kafka-tlaplus(1) | `corpus/community-kafka-tlaplus/kraft/kip_853/kraft_kip_853.tla` + `corpus/community-kafka-tlaplus/kraft/kip_853/kip853_issue1_4_nondisruption.cfg` |
| 1 | blood crash: SIGSEGV (signal 11) addr=0x7fffd9667378 (possible stack overflow) | community-kafka-tlaplus(1) | `corpus/community-kafka-tlaplus/kraft/kip_853/kraft_kip_853.tla` + `corpus/community-kafka-tlaplus/kraft/kip_853/kip853_issue1_partial_partition_livelock.cfg` |
| 1 | blood crash: SIGSEGV (signal 11) addr=0x7fff34c0f758 (possible stack overflow) | community-kafka-tlaplus(1) | `corpus/community-kafka-tlaplus/kraft/kip_853/kraft_kip_853.tla` + `corpus/community-kafka-tlaplus/kraft/kip_853/kip853_issue1_write_liveness.cfg` |
| 1 | blood crash: SIGSEGV (signal 11) addr=0x7fff526e99b8 (possible stack overflow) | community-kafka-tlaplus(1) | `corpus/community-kafka-tlaplus/kraft/kip_853/kraft_kip_853.tla` + `corpus/community-kafka-tlaplus/kraft/kip_853/kip853_issue4_isolated_follower_heal.cfg` |
| 1 | blood crash: SIGSEGV (signal 11) addr=0x7fff34c62a58 (possible stack overflow) | community-kafka-tlaplus(1) | `corpus/community-kafka-tlaplus/kraft/kip_853/kraft_kip_853.tla` + `corpus/community-kafka-tlaplus/kraft/kip_853/kip853_reconfig.cfg` |
| 1 | blood crash: SIGSEGV (signal 11) addr=0x7ffd758bbcc8 (possible stack overflow) | community-kafka-tlaplus(1) | `corpus/community-kafka-tlaplus/kraft/kip_853/kraft_kip_853.tla` + `corpus/community-kafka-tlaplus/kraft/kip_853/kip853_reconfig_bfs.cfg` |
| 1 | blood crash: SIGSEGV (signal 11) addr=0x7ffdfad078d8 (possible stack overflow) | community-kafka-tlaplus(1) | `corpus/community-kafka-tlaplus/kraft/kip_853/kraft_kip_853.tla` + `corpus/community-kafka-tlaplus/kraft/kip_853/kip853_safety_large.cfg` |
| 1 | blood crash: SIGSEGV (signal 11) addr=0x7fff349555b8 (possible stack overflow) | community-kafka-tlaplus(1) | `corpus/community-kafka-tlaplus/kraft/kip_853/kraft_kip_853.tla` + `corpus/community-kafka-tlaplus/kraft/kip_853/kip853_symmetric_safety.cfg` |
| 1 | blood crash: SIGSEGV (signal 11) addr=0x7ffd91e3dd88 (possible stack overflow) | community-kafka-tlaplus(1) | `corpus/community-kafka-tlaplus/kraft/kip_996/kraft_kip_996.tla` + `corpus/community-kafka-tlaplus/kraft/kip_996/kip996_4node_safety.cfg` |
| 1 | blood crash: SIGSEGV (signal 11) addr=0x7fff096fed78 (possible stack overflow) | community-kafka-tlaplus(1) | `corpus/community-kafka-tlaplus/kraft/kip_996/kraft_kip_996.tla` + `corpus/community-kafka-tlaplus/kraft/kip_996/kip996_asymmetric.cfg` |
| 1 | blood crash: SIGSEGV (signal 11) addr=0x7fffaccdfe18 (possible stack overflow) | community-kafka-tlaplus(1) | `corpus/community-kafka-tlaplus/kraft/kip_996/kraft_kip_996.tla` + `corpus/community-kafka-tlaplus/kraft/kip_996/kip996_asymmetric_p2_liveness.cfg` |
| 1 | blood crash: SIGSEGV (signal 11) addr=0x7ffdd7f6dda8 (possible stack overflow) | community-kafka-tlaplus(1) | `corpus/community-kafka-tlaplus/kraft/kip_996/kraft_kip_996.tla` + `corpus/community-kafka-tlaplus/kraft/kip_996/kip996_asymmetric_p2_safety.cfg` |
| 1 | blood crash: SIGSEGV (signal 11) addr=0x7fffaac8fde8 (possible stack overflow) | community-kafka-tlaplus(1) | `corpus/community-kafka-tlaplus/kraft/kip_996/kraft_kip_996.tla` + `corpus/community-kafka-tlaplus/kraft/kip_996/kip996_issue1_4_nondisruption.cfg` |
| 1 | blood crash: SIGSEGV (signal 11) addr=0x7ffc1bb3cdc8 (possible stack overflow) | community-kafka-tlaplus(1) | `corpus/community-kafka-tlaplus/kraft/kip_996/kraft_kip_996.tla` + `corpus/community-kafka-tlaplus/kraft/kip_996/kip996_issue2_lease_deadlock.cfg` |
| 1 | blood crash: SIGSEGV (signal 11) addr=0x7ffe162b93f8 (possible stack overflow) | community-kafka-tlaplus(1) | `corpus/community-kafka-tlaplus/kraft/kip_996/kraft_kip_996.tla` + `corpus/community-kafka-tlaplus/kraft/kip_996/kip996_issue3_asymmetric_prospective.cfg` |
| 1 | blood crash: SIGSEGV (signal 11) addr=0x7ffe50c14f68 (possible stack overflow) | community-kafka-tlaplus(1) | `corpus/community-kafka-tlaplus/kraft/kip_996/kraft_kip_996.tla` + `corpus/community-kafka-tlaplus/kraft/kip_996/kip996_reconfig.cfg` |
| 1 | blood crash: SIGSEGV (signal 11) addr=0x7fffe3d66b28 (possible stack overflow) | community-kafka-tlaplus(1) | `corpus/community-kafka-tlaplus/kraft/kip_996/kraft_kip_996.tla` + `corpus/community-kafka-tlaplus/kraft/kip_996/kip996_reconfig_bfs.cfg` |
| 1 | blood crash: SIGSEGV (signal 11) addr=0x7ffe317fcc68 (possible stack overflow) | community-kafka-tlaplus(1) | `corpus/community-kafka-tlaplus/kraft/kip_996/kraft_kip_996.tla` + `corpus/community-kafka-tlaplus/kraft/kip_996/kip996_safety_large.cfg` |
| 1 | blood crash: SIGSEGV (signal 11) addr=0x7ffe02ec9ee8 (possible stack overflow) | community-kafka-tlaplus(1) | `corpus/community-kafka-tlaplus/kraft/kip_996/kraft_kip_996.tla` + `corpus/community-kafka-tlaplus/kraft/kip_996/kip996_symmetric.cfg` |
| 1 | blood crash: SIGSEGV (signal 11) addr=0x7ffc4a87e468 (possible stack overflow) | community-kafka-tlaplus(1) | `corpus/community-kafka-tlaplus/transactions/diary/01_InitPidRequest/tlaplus/kafka_transactions.tla` + `corpus/community-kafka-tlaplus/transactions/diary/01_InitPidRequest/tlaplus/kafka_transactions.cfg` |
| 1 | blood crash: SIGSEGV (signal 11) addr=0x7ffee8ec0f08 (possible stack overflow) | community-kafka-tlaplus(1) | `corpus/community-kafka-tlaplus/transactions/diary/02_AddPartitionsToTxn/tlaplus/kafka_transactions.tla` + `corpus/community-kafka-tlaplus/transactions/diary/02_AddPartitionsToTxn/tlaplus/kafka_transactions.cfg` |
| 1 | \X requires sets | tla-ts(1) | `corpus/tla-ts/packages/tla-ts/tests/fixtures/cli-output/UnfingerprintedPrints.tla` + `corpus/tla-ts/packages/tla-ts/tests/fixtures/cli-output/UnfingerprintedPrints.cfg` |
| 1 | quantifier domain must be a set | tla-ts(1) | `corpus/tla-ts/packages/tla-ts/tests/fixtures/cli-output/UnfingerprintedTupleBound.tla` + `corpus/tla-ts/packages/tla-ts/tests/fixtures/cli-output/UnfingerprintedTupleBound.cfg` |
| 1 | blood crash: SIGSEGV (signal 11) addr=0x7fff664b4f98 (possible stack overflow) | tla-ts(1) | `corpus/tla-ts/packages/tla-ts/tests/fixtures/cli-stack/Sum.tla` + `corpus/tla-ts/packages/tla-ts/tests/fixtures/cli-stack/Overflow.cfg` |
| 1 | blood crash: SIGSEGV (signal 11) addr=0x7ffc24031408 (possible stack overflow) | tla-ts(1) | `corpus/tla-ts/packages/tla-ts/tests/fixtures/cli-stack/Sum.tla` + `corpus/tla-ts/packages/tla-ts/tests/fixtures/cli-stack/Sum.cfg` |
| 1 | config error: invalid value for constant 'Small': expected an identifier, found '{' | tla-ts(1) | `corpus/tla-ts/packages/tla-ts/tests/fixtures/modules/Scoped.tla` + `corpus/tla-ts/packages/tla-ts/tests/fixtures/modules/ScopedRoot.cfg` |
| 1 | blood crash: SIGSEGV (signal 11) addr=0x7ffe7ab30c58 (possible stack overflow) | tla-ts(1) | `corpus/tla-ts/packages/tla-ts/tests/fixtures/symmetry/SymmetricLiveness.tla` + `corpus/tla-ts/packages/tla-ts/tests/fixtures/symmetry/SymmetricLiveness.cfg` |
| 1 | /\ requires booleans | tla-ts(1) | `corpus/tla-ts/packages/tla-ts/tests/fixtures/tlc-continue/ContinueNextFailure.tla` + `corpus/tla-ts/packages/tla-ts/tests/fixtures/tlc-continue/ContinueNextFailure.cfg` |
| 1 | blood crash: SIGSEGV (signal 11) addr=0x7ffcad09c018 (possible stack overflow) | tla-ts(1) | `corpus/tla-ts/packages/tla-ts/tests/fixtures/typed-tier/AsymmetricViews.tla` + `corpus/tla-ts/packages/tla-ts/tests/fixtures/typed-tier/AsymmetricViews.cfg` |
| 1 | blood crash: SIGSEGV (signal 11) addr=0x7ffd9e333728 (possible stack overflow) | tla-ts(1) | `corpus/tla-ts/packages/tla-ts/tests/fixtures/typed-tier/GuessedFunctions.tla` + `corpus/tla-ts/packages/tla-ts/tests/fixtures/typed-tier/GuessedFunctions.cfg` |
| 1 | blood crash: SIGSEGV (signal 11) addr=0x7ffc6fd8b2e8 (possible stack overflow) | tla-ts(1) | `corpus/tla-ts/packages/tla-ts/tests/fixtures/typed-tier/IntegerUnions.tla` + `corpus/tla-ts/packages/tla-ts/tests/fixtures/typed-tier/IntegerUnions.cfg` |
| 1 | blood crash: SIGSEGV (signal 11) addr=0x7ffdfe864ba8 (possible stack overflow) | tla-ts(1) | `corpus/tla-ts/packages/tla-ts/tests/fixtures/typed-tier/NullableDomain.tla` + `corpus/tla-ts/packages/tla-ts/tests/fixtures/typed-tier/NullableDomain.cfg` |
| 1 | blood crash: SIGSEGV (signal 11) addr=0x7ffc8d246168 (possible stack overflow) | tla-ts(1) | `corpus/tla-ts/packages/tla-ts/tests/fixtures/typed-tier/NullableOutside.tla` + `corpus/tla-ts/packages/tla-ts/tests/fixtures/typed-tier/NullableOutside.cfg` |
| 1 | blood crash: SIGSEGV (signal 11) addr=0x7ffd9809cb18 (possible stack overflow) | tla-ts(1) | `corpus/tla-ts/packages/tla-ts/tests/fixtures/typed-tier/NullableRecords.tla` + `corpus/tla-ts/packages/tla-ts/tests/fixtures/typed-tier/NullableRecords.cfg` |
| 1 | function application: key not in domain | tla-ts(1) | `corpus/tla-ts/packages/tla-ts/tests/fixtures/typed-tier/OperatorDomains.tla` + `corpus/tla-ts/packages/tla-ts/tests/fixtures/typed-tier/OperatorDomains.cfg` |
| 1 | blood crash: SIGSEGV (signal 11) addr=0x7fff706b9848 (possible stack overflow) | tla-ts(1) | `corpus/tla-ts/packages/tla-ts/tests/fixtures/typed-tier/OptionValues.tla` + `corpus/tla-ts/packages/tla-ts/tests/fixtures/typed-tier/OptionValues.cfg` |
| 1 | blood crash: SIGSEGV (signal 11) addr=0x7ffecd795d08 (possible stack overflow) | tla-ts(1) | `corpus/tla-ts/packages/tla-ts/tests/fixtures/typed-tier/SetOperations.tla` + `corpus/tla-ts/packages/tla-ts/tests/fixtures/typed-tier/SetOperations.cfg` |
| 1 | blood crash: SIGSEGV (signal 11) addr=0x7fff025ff6e8 (possible stack overflow) | tla-ts(1) | `corpus/tla-ts/packages/tla-ts/tests/fixtures/typed-tier/SymmetricDeadlock.tla` + `corpus/tla-ts/packages/tla-ts/tests/fixtures/typed-tier/SymmetricDeadlock.cfg` |
| 1 | blood crash: SIGSEGV (signal 11) addr=0x7ffc1492dd88 (possible stack overflow) | tla-ts(1) | `corpus/tla-ts/packages/tla-ts/tests/fixtures/typed-tier/SymmetricOptions.tla` + `corpus/tla-ts/packages/tla-ts/tests/fixtures/typed-tier/SymmetricOptions.cfg` |
| 1 | blood crash: SIGSEGV (signal 11) addr=0x7fff31a0b208 (possible stack overflow) | tla-ts(1) | `corpus/tla-ts/packages/tla-ts/tests/fixtures/typed-tier/SymmetricRotations.tla` + `corpus/tla-ts/packages/tla-ts/tests/fixtures/typed-tier/SymmetricRotations.cfg` |
| 1 | blood crash: SIGSEGV (signal 11) addr=0x7ffe3a8df078 (possible stack overflow) | tla-ts(1) | `corpus/tla-ts/packages/tla-ts/tests/fixtures/typed-tier/SymmetricViews.tla` + `corpus/tla-ts/packages/tla-ts/tests/fixtures/typed-tier/SymmetricViews.cfg` |
| 1 | SubSeq requires a sequence | tlaplus(1) | `corpus/tlaplus/tlatools/org.lamport.tlatools/test-model/Github1145b.tla` + `corpus/tlaplus/tlatools/org.lamport.tlatools/test-model/Github1145b.cfg` |
| 1 | config error: invalid value for constant 'Humans': unexpected symbol '%' | tlaplus(1) | `corpus/tlaplus/tlatools/org.lamport.tlatools/test-model/Github432.tla` + `corpus/tlaplus/tlatools/org.lamport.tlatools/test-model/Github432.cfg` |
| 1 | record has no field 'val' | tlaplus(1) | `corpus/tlaplus/tlatools/org.lamport.tlatools/test-model/TESpecTest/TESpecRuntimeErrorTest.tla` + `corpus/tlaplus/tlatools/org.lamport.tlatools/test-model/TESpecTest/TESpecRuntimeErrorTest.cfg` |
| 1 | blood crash: SIGSEGV (signal 11) addr=0x7ffde585f858 (possible stack overflow) | tlaplus(1) | `corpus/tlaplus/tlatools/org.lamport.tlatools/test-model/pcal/Github776.tla` + `corpus/tlaplus/tlatools/org.lamport.tlatools/test-model/pcal/Github776.cfg` |
| 1 | blood crash: SIGSEGV (signal 11) addr=0x7ffda2d63d38 (possible stack overflow) | tlaplus-examples(1) | `corpus/tlaplus-examples/specifications/SimplifiedFastPaxos/Paxos.tla` + `corpus/tlaplus-examples/specifications/SimplifiedFastPaxos/Paxos.cfg` |
| 1 | blood crash: SIGSEGV (signal 11) addr=0x7ffe98940e58 (possible stack overflow) | tlaplus-examples(1) | `corpus/tlaplus-examples/specifications/btree/kvstore.tla` + `corpus/tlaplus-examples/specifications/btree/kvstore.cfg` |

## Differentials vs everystate

| cmp | source | spec | cfg | tb | es |
|---|---|---|---|---|---|
| verdict-mismatch | everystate | IOExecFixture.tla | IOExecFixture.cfg | ok  1 | assumption  0 |
| distinct-mismatch | everystate | A.tla | A.con.cfg | ok  20 | ok  6 |
| verdict-mismatch | everystate | E.tla | E.half.cfg | ok  12 | incomplete  6 |
| verdict-mismatch | everystate | E.tla | E.some.cfg | timeout   | incomplete  5 |
| verdict-mismatch | everystate | Lasso.tla | Lasso.cfg | ok  3 | liveness Live 3 |
| verdict-mismatch | everystate | LetOp.tla | LetOp.cfg | ok  26 | violated Inv 28 |
| verdict-mismatch | everystate | V.tla | V.ap.cfg | ok  9 | action-property AP 9 |
| verdict-mismatch | everystate | V.tla | V.apseen.cfg | ok  10 | action-property APseen 9 |
| verdict-mismatch | everystate | V.tla | V.dead.cfg | ok  9 | violated  9 |
| verdict-mismatch | everystate | V.tla | V.deadd.cfg | ok  4 | violated  4 |
| verdict-mismatch | everystate | V.tla | V.inv0.cfg | violated Inv0 2 | invariant-init Inv0 2 |
| verdict-mismatch | everystate | W.tla | W.also.cfg | ok  4 | violated Safe3 4 |
| verdict-mismatch | everystate | W.tla | W.dead.cfg | ok  5 | violated  3 |
| verdict-mismatch | everystate | SubsetMemo.tla | SubsetMemo.cfg | timeout   | ok  40960 |
| verdict-mismatch | everystate | PrecConflict.tla | PrecConflict.cfg | ok  3 | setup-error  None |
| verdict-mismatch | everystate | PrecConflict2.tla | PrecConflict2.cfg | ok  2 | setup-error  None |
| verdict-mismatch | tla-ts | Behaviors.tla | Behaviors.cfg | ok  5 | violated  5 |
| verdict-mismatch | tla-ts | Renamed.tla | Renamed.cfg | ok  1 | setup-error  None |
| verdict-mismatch | tla-ts | AssumptionFalse.tla | AssumptionFalse.cfg | ok  1 | assumption  0 |
| verdict-mismatch | tla-ts | InitialInvariant.tla | InitialInvariant.cfg | violated Inv 1 | invariant-init Inv 1 |
| verdict-mismatch | tla-ts | Lasso.tla | Lasso.cfg | ok  2 | liveness Prop 2 |
| verdict-mismatch | tla-ts | Lassos.tla | Lassos.cfg | ok  3 | liveness Reach 3 |
| verdict-mismatch | tla-ts | NonBooleanLasso.tla | NonBooleanLasso.cfg | ok  3 | liveness Reach 3 |
| verdict-mismatch | tla-ts | NonBooleanSafety.tla | NonBooleanSafety.cfg | ok  4 | liveness Bounded 3 |
| verdict-mismatch | tla-ts | SafetyProperty.tla | SafetyProperty.cfg | ok  4 | liveness Bounded 3 |
| distinct-mismatch | tla-ts | UnrecoveredViolation.tla | UnrecoveredViolation.cfg | ok  5 | ok  4 |
| verdict-mismatch | tla-ts | ViewLasso.tla | ViewLasso.cfg | ok  2 | liveness Prop 1 |
| verdict-mismatch | tla-ts | Root.tla | Root.cfg | ok  1 | setup-error  None |
| verdict-mismatch | tla-ts | Counter.tla | Counter.cfg | ok  4 | violated  4 |
| verdict-mismatch | tla-ts | Spec.tla | Spec.cfg | ok  2 | violated  2 |
| verdict-mismatch | tla-ts | EmptySets.tla | EmptySets.cfg | ok  1 | assumption  0 |
| verdict-mismatch | tla-ts | Github1515Liveness.tla | Github1515Liveness.cfg | ok  1 | liveness Prop 1 |
| verdict-mismatch | tla-ts | SccResizeLiveness.tla | SccResizeLiveness.cfg | ok  96 | liveness Property 96 |
| verdict-mismatch | tla-ts | Github710d.tla | Github710d.cfg | ok  4 | violated  4 |
| verdict-mismatch | tla-ts | Github710d.tla | Github710dNoDeadlock.cfg | ok  4 | liveness NeverThree 4 |
| verdict-mismatch | tla-ts | Scoped.tla | Scoped.cfg | incomplete  20000 | violated Bounded 5 |
| verdict-mismatch | tla-ts | PossibleFail.tla | PossibleFailNoTransTest.cfg | ok  1 | violated  1 |
| verdict-mismatch | tla-ts | Excluded.tla | Excluded.cfg | ok  5 | liveness Live 3 |
| verdict-mismatch | tla-ts | Unaliased.tla | Unaliased.cfg | ok  4 | violated  4 |
| verdict-mismatch | tla-ts | CounterGuard.tla | CounterGuard.cfg | incomplete  20000 | violated TypeOK 2 |
| verdict-mismatch | tla-ts | CounterInitPast.tla | CounterInitPast.cfg | violated NotNine 1 | invariant-init NotNine 0 |
| verdict-mismatch | tla-ts | CounterInitPastHolds.tla | CounterInitPastHolds.cfg | incomplete  20000 | ok  0 |
| verdict-mismatch | tla-ts | CounterLoop.tla | CounterLoop.cfg | ok  3 | liveness ReachesThree 3 |
| verdict-mismatch | tla-ts | CounterStart.tla | CounterStart.cfg | violated TypeOK 2 | invariant-init TypeOK 1 |
| distinct-mismatch | tla-ts | CounterStop.tla | CounterStop.cfg | ok  4 | ok  3 |
| verdict-mismatch | tla-ts | DieHard.tla | DieHard.cfg | ok  16 | violated NotSolved 14 |
| verdict-mismatch | tla-ts | FirstRule.tla | FirstRule.cfg | ok  4 | violated NotOne 2 |
| verdict-mismatch | tla-ts | HiddenClock.tla | HiddenClock.cfg | ok  4 | liveness EndsAtZero 2 |
| verdict-mismatch | tla-ts | TypeGuard.tla | TypeGuard.cfg | ok  3 | violated TypeOK 3 |
| distinct-mismatch | tla-ts | Interpreted.tla | Interpreted.cfg | ok  1023 | ok  143 |
| verdict-mismatch | tla-ts | Repeats.tla | Repeats.cfg | incomplete  20000 | timeout   |
| distinct-mismatch | tla-ts | Bounded.tla | Bounded.cfg | ok  3 | ok  2 |
| verdict-mismatch | tla-ts | Cycle.tla | Cycle.cfg | ok  2 | liveness Reaches 2 |
| verdict-mismatch | tla-ts | Undiameter.tla | Undiameter.cfg | ok  2 | liveness Prop 2 |
| verdict-mismatch | tla-ts | ContinueInitialPrint.tla | ContinueInitialPrint.cfg | ok  2 | invariant-init Positive 1 |
| verdict-mismatch | tla-ts | ContinueSuccessors.tla | ContinueSuccessors.cfg | violated YPositive 1 | invariant-init YPositive 1 |
| verdict-mismatch | tla-ts | DoInitFunctorInvariantContinue.tla | DoInitFunctorInvariantContinue.cfg | ok  11 | invariant-init Inv 1 |
| verdict-mismatch | tla-ts | CounterExample.tla | CounterExampleCycle.cfg | ok  3 | liveness Large 3 |
| verdict-mismatch | tla-ts | CounterExample.tla | CounterExampleDeadlock.cfg | ok  3 | violated  3 |
| verdict-mismatch | tla-ts | CounterExample.tla | CounterExampleStutter.cfg | ok  3 | liveness Large 3 |
| verdict-mismatch | tla-ts | Always.tla | Always.cfg | ok  4 | violated Small 3 |
| verdict-mismatch | tla-ts | ViewLoop.tla | ViewLoop.cfg | ok  4 | liveness Live 4 |
| verdict-mismatch | tla-ts | ViewSteps.tla | ViewSteps.cfg | ok  4 | violated  4 |
| verdict-mismatch | tla-ts | Live.tla | Live.cfg | ok  3 | liveness Prop 3 |
| verdict-mismatch | tla-ts | ActionConstraints.tla | ActionConstraints.cfg | ok  25 | liveness Reaches 25 |
| verdict-mismatch | tla-ts | ActionFails.tla | ActionFails.cfg | ok  20 | action-property Falls 3 |
| distinct-mismatch | tla-ts | BoundOrder.tla | BoundOrder.cfg | ok  21 | ok  4 |
| verdict-mismatch | tla-ts | BoundedQueues.tla | BoundedQueues.cfg | violated TypeOK 1 | ok  25 |
| verdict-mismatch | tla-ts | ConstrainedDeadlock.tla | ConstrainedDeadlock.cfg | ok  3 | violated  2 |
| verdict-mismatch | tla-ts | DeadlockedCounters.tla | DeadlockedCounters.cfg | ok  11 | violated  11 |
| verdict-mismatch | tla-ts | GrowingSet.tla | GrowingSet.cfg | ok  31 | violated  31 |
| verdict-mismatch | tla-ts | InitialFails.tla | InitialFails.cfg | ok  20 | implied-init StartsLow 2 |
| verdict-mismatch | tla-ts | LateCycle.tla | LateCycle.cfg | ok  1681 | liveness Settles 1681 |
| verdict-mismatch | tla-ts | LateDeadlock.tla | LateDeadlock.cfg | ok  2001 | violated  2001 |
| verdict-mismatch | tla-ts | LiveDeadlock.tla | LiveDeadlock.cfg | ok  8 | violated  8 |
| verdict-mismatch | tla-ts | LiveDeadlockMissed.tla | LiveDeadlockMissed.cfg | ok  8 | violated  8 |
| verdict-mismatch | tla-ts | LiveDeadlockViolated.tla | LiveDeadlockViolated.cfg | ok  8 | violated Reaches 7 |
| verdict-mismatch | tla-ts | LongNames.tla | LongNames.cfg | timeout   | ok  57600 |
| verdict-mismatch | tla-ts | MaskedCounters.tla | MaskedCounters.cfg | timeout   | ok  28561 |
| verdict-mismatch | tla-ts | PartialStepsReached.tla | PartialStepsReached.cfg | ok  4 | incomplete  4 |
| verdict-mismatch | tla-ts | PrimedAliases.tla | PrimedAliases.cfg | ok  6 | action-property Stable 4 |
| verdict-mismatch | tla-ts | PrimedShrinks.tla | PrimedShrinks.cfg | ok  48 | action-property Shrinks 2 |
| verdict-mismatch | tla-ts | ProjectedDeadlock.tla | ProjectedDeadlock.cfg | timeout   | violated  5 |
| distinct-mismatch | tla-ts | ProjectedViews.tla | ProjectedViews.cfg | ok  37 | ok  12 |
| verdict-mismatch | tla-ts | RecordBounds.tla | RecordBounds.cfg | violated TypeOK 1 | ok  30 |
| verdict-mismatch | tla-ts | RecordMembership.tla | RecordMembership.cfg | timeout   | ok  12 |
| distinct-mismatch | tla-ts | RecordSetValues.tla | RecordSetValues.cfg | ok  9 | ok  15 |
| distinct-mismatch | tla-ts | ScalarMemberships.tla | ScalarMemberships.cfg | ok  32 | ok  19 |
| verdict-mismatch | tla-ts | ShallowDeadlock.tla | ShallowDeadlock.cfg | ok  9 | violated  7 |
| verdict-mismatch | tla-ts | SharedArguments.tla | SharedArguments.cfg | timeout   | ok  41 |
| distinct-mismatch | tla-ts | StepLoopBounds.tla | StepLoopBounds.cfg | ok  14 | ok  20 |
| verdict-mismatch | tla-ts | StringFields.tla | StringFields.cfg | violated Bounded 195 | ok  52 |
| distinct-mismatch | tla-ts | SubsetBounds.tla | SubsetBounds.cfg | ok  16 | ok  128 |
| verdict-mismatch | tla-ts | SubsetMembership.tla | SubsetMembership.cfg | timeout   | ok  32 |
| verdict-mismatch | tla-ts | SubsetOutside.tla | SubsetOutside.cfg | timeout   | violated TypeOK 5 |
| distinct-mismatch | tla-ts | SubstitutedLength.tla | SubstitutedLength.cfg | ok  1 | ok  8 |
| verdict-mismatch | tla-ts | Torus.tla | Torus.cfg | timeout   | ok  45076 |
| verdict-mismatch | tla-ts | UnionMembership.tla | UnionMembership.cfg | timeout   | ok  32 |
| verdict-mismatch | tla-ts | UnionOutside.tla | UnionOutside.cfg | timeout   | violated TypeOK 5 |
| verdict-mismatch | tla-ts | ValueOverride.tla | ValueOverride.cfg | ok  6 | setup-error  None |
| verdict-mismatch | tla-ts | ViolatedStep.tla | ViolatedStep.cfg | ok  24 | action-property Monotone 23 |
| verdict-mismatch | tla-ts | TokenRing.tla | TokenRing.cfg | timeout   | ok  3125 |
| verdict-mismatch | tla-ts | Recover.tla | Recover.cfg | ok  4 | liveness Never 3 |
| verdict-mismatch | tla-ts | InitExcept.tla | InitExcept.cfg | ok  4 | violated  4 |
| verdict-mismatch | tla-ts | LazyExcept.tla | LazyExcept.cfg | ok  4 | violated  4 |
| verdict-mismatch | tla-ts | NextExcept.tla | NextExcept.cfg | ok  4 | violated  4 |
| verdict-mismatch | tla-ts | OperatorExcept.tla | OperatorExcept.cfg | ok  4 | violated  4 |
| verdict-mismatch | tlaplus | DieHard.tla | DieHard.cfg | ok  101 | violated Inv 54 |
| verdict-mismatch | tlaplus | DiffTrace.tla | DiffTraceFailingAlias.cfg | violated InvD 5 | setup-error  None |
| verdict-mismatch | tlaplus | DiffTrace.tla | DiffTraceLasso.cfg | ok  5 | setup-error  None |
| verdict-mismatch | tlaplus | DiffTrace.tla | DiffTraceMixedAlias.cfg | violated InvD 5 | setup-error  None |
| verdict-mismatch | tlaplus | DiffTrace.tla | DiffTraceMixedAliasLasso.cfg | ok  5 | setup-error  None |
| verdict-mismatch | tlaplus | DiffTrace.tla | DiffTraceSafetyProp.cfg | ok  5 | setup-error  None |
| verdict-mismatch | tlaplus | DiffTraceTypeChange.tla | DiffTraceTypeChangeLasso.cfg | ok  4 | violated  4 |
| verdict-mismatch | tlaplus | DistributedTrace.tla | DistributedTrace.cfg | incomplete  20000 | violated Inv 20 |
| verdict-mismatch | tlaplus | DoInitFunctorInvariant.tla | DoInitFunctorInvariant.cfg | ok  11 | invariant-init NotNine 9 |
| verdict-mismatch | tlaplus | DoInitFunctorInvariantContinue.tla | DoInitFunctorInvariantContinue.cfg | ok  11 | invariant-init Inv 1 |
| verdict-mismatch | tlaplus | DoInitFunctorProperty.tla | DoInitFunctorProperty.cfg | ok  11 | implied-init NotNine 9 |
| verdict-mismatch | tlaplus | Github1389Counting.tla | Github1389Counting.cfg | ok  2 | liveness CountAtMostFour 2 |
| verdict-mismatch | tlaplus | Github1389StateGuard.tla | Github1389StateGuard.cfg | ok  4 | timeout   |
| verdict-mismatch | tlaplus | Github1389Violated.tla | Github1389Violated.cfg | ok  2 | liveness PropViolated 2 |
| verdict-mismatch | tlaplus | Github1389ViolatedB.tla | Github1389ViolatedB.cfg | ok  2 | liveness PropViolated 2 |
| verdict-mismatch | tlaplus | Github1389ViolatedC.tla | Github1389ViolatedC.cfg | ok  100 | liveness PropViolated 100 |
| verdict-mismatch | tlaplus | Github1455.tla | Github1455.cfg | violated Never 1 | setup-error  None |
| verdict-mismatch | tlaplus | Github1497.tla | Github1497.cfg | ok  2 | liveness Prop 2 |
| verdict-mismatch | tlaplus | Github1515Liveness.tla | Github1515Liveness.cfg | ok  1 | liveness Prop 1 |
| verdict-mismatch | tlaplus | Github1532Init.tla | Github1532Init.cfg | violated Inv 1 | invariant-init Inv 1 |
| verdict-mismatch | tlaplus | Github1559.tla | Github1559b.cfg | ok  3 | liveness Cycles 3 |
| verdict-mismatch | tlaplus | Github1559.tla | Github1559c.cfg | ok  3 | liveness NoWitness 3 |
| verdict-mismatch | tlaplus | Github1559.tla | Github1559e.cfg | ok  4 | liveness NoWitness 4 |
| verdict-mismatch | tlaplus | Github710b.tla | Github710b.cfg | incomplete  20000 | liveness AtMostOnce 3 |
| verdict-mismatch | tlaplus | Github710d.tla | Github710d.cfg | ok  4 | violated  4 |
| verdict-mismatch | tlaplus | Github710e.tla | Github710e.cfg | ok  3 | violated  3 |
| verdict-mismatch | tlaplus | Github743.tla | Github743.cfg | incomplete  20000 | violated Inv 9 |
| verdict-mismatch | tlaplus | Github746.tla | Github746.cfg | violated Inv 1 | invariant-init Inv 1 |
| verdict-mismatch | tlaplus | Github971.tla | Github971a.cfg | ok  2 | liveness AtMostOnce 2 |
| verdict-mismatch | tlaplus | Github971.tla | Github971b.cfg | ok  3 | liveness AtMostOnce 3 |
| verdict-mismatch | tlaplus | Github971.tla | Github971c.cfg | ok  4 | liveness AtMostOnceC 4 |
| verdict-mismatch | tlaplus | Github971.tla | Github971d.cfg | ok  2 | liveness LeadsTo 2 |
| verdict-mismatch | tlaplus | LetDef1Boxed.tla | LetDef1Boxedb.cfg | ok  2 | action-property Prop2 2 |
| verdict-mismatch | tlaplus | SystemLoop.tla | SystemLoop.cfg | ok  4 | liveness Liveness 4 |
| verdict-mismatch | tlaplus | ModuleOverwrites.tla | ModuleOverwrites.cfg | ok  1 | invariant-init InvAsModuleOverwrite 1 |
| verdict-mismatch | tlaplus | PossibleFail.tla | PossibleFailNoTransTest.cfg | ok  1 | violated  1 |
| verdict-mismatch | tlaplus | PostConditionsTest.tla | PostConditionsTest.cfg | ok  4 | violated  4 |
| verdict-mismatch | tlaplus | SccResizeLiveness.tla | SccResizeLiveness.cfg | ok  96 | liveness Property 96 |
| verdict-mismatch | tlaplus | TESpecDeadlockTest.tla | TESpecDeadlockTest.cfg | ok  5 | violated  5 |
| verdict-mismatch | tlaplus | TESpecDependencyTest.tla | TESpecDependencyTest.cfg | ok  4 | setup-error  None |
| verdict-mismatch | tlaplus | ExitStatus.tla | BadInit.cfg | violated Inv 1 | invariant-init Inv 1 |
| verdict-mismatch | tlaplus | ExitStatus.tla | Safe.cfg | ok  2 | violated  2 |
| verdict-mismatch | tlaplus | Test2a.tla | Test2a.cfg | ok  5 | liveness Prop1 5 |
| verdict-mismatch | tlaplus | Test3.tla | Test3.cfg | ok  3 | liveness Prop1 3 |
| verdict-mismatch | tlaplus | UnicodeStringDiskStateQueue.tla | UnicodeStringDiskStateQueue.cfg | ok  22 | violated  22 |
| verdict-mismatch | tlaplus | UserModuleOverride.tla | UserModuleOverride.cfg | ok  2 | liveness Prop 2 |
| verdict-mismatch | tlaplus | UserModuleOverrideAnnotation.tla | UserModuleOverrideAnnotation.cfg | ok  1 | liveness Prop 1 |
| verdict-mismatch | tlaplus | M.tla | M.cfg | timeout   | ok  192 |
| verdict-mismatch | tlaplus | bcastByz.tla | bcastByz.cfg | timeout   | ok  45 |
| verdict-mismatch | tlaplus | bcastFolklore.tla | bcastFolklore.cfg | timeout   | liveness CrashCountInfOftenZero 2632 |
| verdict-mismatch | tlaplus | cf1s_folklore.tla | cf1s_folklore.cfg | timeout   | ok  10016 |
| verdict-mismatch | tlaplus | Lock.tla | Lock.cfg | ok  12 | liveness WaitingLeadsToCS 12 |
| verdict-mismatch | tlaplus | FastMutexWithGoto2.tla | FastMutexWithGoto2.cfg | timeout   | ok  15900 |
| verdict-mismatch | tlaplus | Peterson.tla | Peterson.cfg | violated Inv 25 | ok  42 |
| verdict-mismatch | tlaplus | BasicMultiTrace.tla | MC.cfg | ok  61 | violated  61 |
| verdict-mismatch | tlaplus | BasicMultiTrace.tla | MCActionProp.cfg | ok  61 | action-property ActionProp 12 |
| verdict-mismatch | tlaplus | BasicMultiTrace.tla | MCInv.cfg | ok  61 | violated Inv 22 |
| verdict-mismatch | tlaplus | BasicMultiTrace.tla | MCInvInitState.cfg | ok  61 | invariant-init InvInitState 1 |
| verdict-mismatch | tlaplus | BasicMultiTrace.tla | MCLivenessProp.cfg | ok  61 | violated  61 |
| verdict-mismatch | tlaplus | BasicMultiTrace.tla | MCUnderspecInit.cfg | ok  61 | init-error  0 |
| verdict-mismatch | tlaplus | BasicMultiTrace.tla | MCUnderspecNext.cfg | ok  61 | incomplete  1 |
| distinct-mismatch | tlaplus | BasicMultiTrace.tla | MCWithActionConstraint.cfg | ok  61 | ok  41 |
| distinct-mismatch | tlaplus | BasicMultiTrace.tla | MCWithConstraint.cfg | ok  61 | ok  41 |
| verdict-mismatch | tlaplus | BenchmarkSpec.tla | MCInv.cfg | incomplete  20000 | timeout   |
| verdict-mismatch | tlaplus-examples | StaleShrink.tla | StaleShrink.cfg | timeout   | ok  16848 |
| verdict-mismatch | tlaplus-examples | StaleShrink.tla | StaleShrinkV3Cascade.cfg | timeout   | violated Safety 32551 |
| verdict-mismatch | tlaplus-examples | StaleShrink.tla | StaleShrinkV6TooShort.cfg | timeout   | violated Safety 2132 |
| verdict-mismatch | tlaplus-examples | nbacc_ray97.tla | nbacc_ray97.cfg | timeout   | ok  3016 |
| verdict-mismatch | tlaplus-examples | nbacg_guer01.tla | nbacg_guer01.cfg | timeout   | ok  24922 |
| verdict-mismatch | workspace-aetherdex | HookBufferWraparound.tla | HookBufferWraparoundBuggyOverwritten.cfg | timeout   | violated NoServedOverwritten 6159 |
| verdict-mismatch | workspace-aetherdex | HookBufferWraparound.tla | HookBufferWraparoundBuggySaturate.cfg | timeout   | violated CumCongruentMod 1143 |
| verdict-mismatch | workspace-aetherdex | HookBufferWraparound.tla | HookBufferWraparoundBuggyStale.cfg | timeout   | violated NoStaleUse 6116 |
| verdict-mismatch | workspace-aetherdex | HookBufferWraparound.tla | HookBufferWraparoundReachability.cfg | timeout   | violated NeverBothWrapped 8854 |
| verdict-mismatch | workspace-aetherdex | TwapBuffer.tla | TwapBuffer.cfg | timeout   | ok  15931 |
| verdict-mismatch | workspace-beam-clmm | BeamDecision.tla | BeamDecision.cfg | timeout   | ok  12992 |
| verdict-mismatch | workspace-goflux | RuleStrategy.tla | RuleStrategy.cfg | timeout   | ok  480 |
| verdict-mismatch | workspace-goflux | RuleStrategy.tla | RuleStrategyNeg.cfg | timeout   | ok  480 |
| verdict-mismatch | workspace-nexus-arc | GatewayJobs.tla | GatewayJobs.cfg | violated DeliverableWrittenOnce 1 | ok  5841 |
| verdict-mismatch | workspace-nexus-arc | GatewayJobs.tla | GatewayJobsLarge.cfg | violated DeliverableWrittenOnce 1 | timeout   |
| verdict-mismatch | workspace-nexus-arc | NexusEscrow.tla | NexusEscrow.cfg | violated NoDoubleSettle 1 | ok  50 |
| name-mismatch | workspace-nexus-arc | GatewayDisputeSettles.tla | GatewayDisputeSettles.cfg | violated DeliverableWrittenOnce 1 | violated DisputeLeavesBalances 4 |
| name-mismatch | workspace-nexus-arc | NexusEscrowDeadlineBoundary.tla | NexusEscrowDeadlineBoundary.cfg | violated NoDoubleSettle 1 | violated NeverSubmittedAtDeadline 42 |
| name-mismatch | workspace-nexus-arc | NexusEscrowNegativePayout.tla | NexusEscrowNegativePayout.cfg | violated NoDoubleSettle 1 | violated AmountsNonNegative 39 |
| name-mismatch | workspace-nexus-arc | NexusEscrowNoDeadline.tla | NexusEscrowNoDeadline.cfg | violated NoDoubleSettle 1 | violated NeverLatePaid 42 |
| name-mismatch | workspace-nexus-arc | NexusEscrowRejectPaysOut.tla | NexusEscrowRejectPaysOut.cfg | violated NoDoubleSettle 1 | violated FeePayoutExact 31 |
| verdict-mismatch | workspace-perpflip | HlPaperLane.tla | HlPaperLane.cfg | timeout   | ok  7697 |
| verdict-mismatch | workspace-perpflip | HlPaperLane.tla | HlPaperLaneBuggyDaily.cfg | timeout   | violated DailyCapNotExceeded 7020 |
| verdict-mismatch | workspace-perpflip | HlPaperLane.tla | HlPaperLaneBuggyPerCoin.cfg | timeout   | violated AtMostOneOpenPerCoin 7016 |
| verdict-mismatch | workspace-perpflip | HlPaperLane.tla | HlPaperLaneFixed.cfg | timeout   | ok  7697 |
| verdict-mismatch | workspace-perpflip | LiveOrderLifecycle.tla | LiveOrderLifecycle.cfg | timeout   | ok  228 |
| verdict-mismatch | workspace-perpflip | LiveOrderLifecycle.tla | LiveOrderLifecycleBuggyArmed.cfg | timeout   | violated NeverSubmitWhenUnarmedOrKeyless 440 |
| verdict-mismatch | workspace-perpflip | LiveOrderLifecycle.tla | LiveOrderLifecycleBuggyCaps.cfg | timeout   | violated AllowlistAndCapsRespected 516 |
| verdict-mismatch | workspace-perpflip | LiveOrderLifecycle.tla | LiveOrderLifecycleBuggyDuplicate.cfg | timeout   | violated NoDuplicateLiveSubmit 7185 |
