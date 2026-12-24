# tla-blood benchmark results

Raw: 210/2063 cases produce ok/violated (10.2%), elapsed 63s, everystate=off.
| source | cases | pass | violated | error | timeout | es compared | match | mismatch | es-error (tb ok) |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| community-fpaxos-tlaplus | 1 | 0 | 0 | 1 | 0 | 0 | 0 | 0 | 0 |
| community-kafka-tlaplus | 35 | 0 | 0 | 35 | 0 | 0 | 0 | 0 | 0 |
| community-tlaplus-communitymodules | 4 | 0 | 0 | 4 | 0 | 0 | 0 | 0 | 0 |
| community-tlaplus-specs | 2 | 0 | 0 | 2 | 0 | 0 | 0 | 0 | 0 |
| everystate | 107 | 8 | 6 | 99 | 0 | 0 | 0 | 0 | 0 |
| tla-ts | 719 | 37 | 29 | 679 | 3 | 0 | 0 | 0 | 0 |
| tlaplus | 724 | 15 | 13 | 709 | 0 | 0 | 0 | 0 | 0 |
| tlaplus-examples | 242 | 1 | 0 | 241 | 0 | 0 | 0 | 0 | 0 |
| workspace-aetherdex | 23 | 15 | 11 | 8 | 0 | 0 | 0 | 0 | 0 |
| workspace-beam-clmm | 1 | 0 | 0 | 0 | 1 | 0 | 0 | 0 | 0 |
| workspace-goflux | 5 | 5 | 1 | 0 | 0 | 0 | 0 | 0 | 0 |
| workspace-meets-match | 1 | 1 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| workspace-nexus-arc | 9 | 7 | 6 | 0 | 2 | 0 | 0 | 0 | 0 |
| workspace-open-polymarket | 5 | 3 | 1 | 2 | 0 | 0 | 0 | 0 | 0 |
| workspace-perpflip | 19 | 0 | 0 | 19 | 0 | 0 | 0 | 0 | 0 |
| workspace-prism-liquidity-agent | 166 | 118 | 81 | 8 | 40 | 0 | 0 | 0 | 0 |

## Failure groups (tla-blood errors, normalised)

| count | error | sources | minimal repro |
|---:|---|---|---|
| 667 | parse error at line 26: expected ')', found ':' | tlaplus(276), tla-ts(184), tlaplus-examples(132), everystate(46), workspace-perpflip(19), workspace-aetherdex(5), community-tlaplus-communitymodules(2), workspace-open-polymarket(2), community-tlaplus-specs(1) | `corpus/community-tlaplus-communitymodules/tests/GH037/ShiVizTests.tla` + `corpus/community-tlaplus-communitymodules/tests/GH037/ShiVizTests.cfg` |
| 448 | no invariant specified (add INVARIANT NAME to the .cfg or pass --invariant NAME) | tla-ts(201), tlaplus(196), tlaplus-examples(33), everystate(16), community-tlaplus-communitymodules(2) | `corpus/community-tlaplus-communitymodules/tests/AllTests.tla` + `corpus/community-tlaplus-communitymodules/tests/AllTests.cfg` |
| 244 | parse error at line 136: unexpected token '#' at top level | tla-ts(102), tlaplus(72), tlaplus-examples(38), everystate(30), community-kafka-tlaplus(2) | `corpus/community-kafka-tlaplus/kafka_data_replication/kraft/kip-966/kafka_replication_kip_966.tla` + `corpus/community-kafka-tlaplus/kafka_data_replication/kraft/kip-966/kafka_replication_kip_966.cfg` |
| 143 | parse error at line 107: expected an identifier, found ':' | tlaplus(70), tla-ts(31), tlaplus-examples(24), community-kafka-tlaplus(12), workspace-aetherdex(3), everystate(2), community-tlaplus-specs(1) | `corpus/community-kafka-tlaplus/groupprotocol/consumergroup/consumer_group_protocol.tla` + `corpus/community-kafka-tlaplus/groupprotocol/consumergroup/cg_3clients_liveness.cfg` |
| 45 | unknown operator 'SUBSET' | tlaplus(27), tla-ts(16), everystate(1), tlaplus-examples(1) | `corpus/everystate/test/regress/port/LazyCup.tla` + `corpus/everystate/test/regress/port/LazyCup.cfg` |
| 37 | parse error at line 12: prime (') applies only to a variable | tlaplus(22), tla-ts(15) | `corpus/tla-ts/packages/tla-ts/tests/fixtures/github1521/Github1521.tla` + `corpus/tla-ts/packages/tla-ts/tests/fixtures/github1521/Github1521.cfg` |
| 25 | unknown invariant 'Foo' | tlaplus-examples(9), tla-ts(8), tlaplus(6), everystate(2) | `corpus/everystate/test/pcal/OkCfgHasSpec.tla` + `corpus/everystate/test/pcal/OkCfgHasSpec.cfg` |
| 22 | parse error at line 77: expected ELSE, found 'Server' | community-kafka-tlaplus(21), tla-ts(1) | `corpus/community-kafka-tlaplus/kraft/kip_853/kraft_kip_853.tla` + `corpus/community-kafka-tlaplus/kraft/kip_853/kip853_4node_safety.cfg` |
| 21 | parse error at line 8: unexpected symbol '+' | tlaplus(9), tla-ts(8), tlaplus-examples(4) | `corpus/tla-ts/packages/tla-ts/tests/fixtures/bags/test36.tla` + `corpus/tla-ts/packages/tla-ts/tests/fixtures/bags/test36.cfg` |
| 8 | unknown identifier 'Nat' | tlaplus(6), tla-ts(2) | `corpus/tla-ts/packages/tla-ts/tests/fixtures/typed-tier/InfiniteDifference.tla` + `corpus/tla-ts/packages/tla-ts/tests/fixtures/typed-tier/InfiniteDifference.cfg` |
| 4 |  | tla-ts(2), tlaplus(2) | `corpus/tla-ts/packages/tla-ts/tests/fixtures/modules/Scoped.tla` + `corpus/tla-ts/packages/tla-ts/tests/fixtures/modules/Scoped.cfg` |
| 3 | division by zero | everystate(2), tla-ts(1) | `corpus/everystate/test/coverage/Paren.tla` + `corpus/everystate/test/coverage/Paren.cfg` |
| 3 | parse error at line 16: expected '==', found ''' | tlaplus(3) | `corpus/tlaplus/general/tests/etest3.tla` + `corpus/tlaplus/general/tests/etest3.cfg` |
| 2 | unknown operator 'Init' for Init | tla-ts(2) | `corpus/tla-ts/packages/tla-ts/tests/fixtures/tlc-ext/TLCExtTrace.tla` + `corpus/tla-ts/packages/tla-ts/tests/fixtures/tlc-ext/TLCExtTrace.cfg` |
| 2 | parse error at line 27: expected THEN, found 'Step' | tlaplus(2) | `corpus/tlaplus/general/tests/test20.tla` + `corpus/tlaplus/general/tests/test20.cfg` |
| 2 | primed variable 'F' is not bound | tlaplus(2) | `corpus/tlaplus/tlatools/org.lamport.tlatools/test-model/PrimedFcnApply.tla` + `corpus/tlaplus/tlatools/org.lamport.tlatools/test-model/PrimedFcnApply.cfg` |
| 1 | quantifier domain must be a set | tla-ts(1) | `corpus/tla-ts/packages/tla-ts/tests/fixtures/cli-output/UnfingerprintedTupleBound.tla` + `corpus/tla-ts/packages/tla-ts/tests/fixtures/cli-output/UnfingerprintedTupleBound.cfg` |
| 1 | config error: invalid value for constant 'Small': expected an identifier, found '{' | tla-ts(1) | `corpus/tla-ts/packages/tla-ts/tests/fixtures/modules/Scoped.tla` + `corpus/tla-ts/packages/tla-ts/tests/fixtures/modules/ScopedRoot.cfg` |
| 1 | variable 'y' is not assigned | tla-ts(1) | `corpus/tla-ts/packages/tla-ts/tests/fixtures/tlc-spec/Rich.tla` + `corpus/tla-ts/packages/tla-ts/tests/fixtures/tlc-spec/Rich.cfg` |
| 1 | Len requires a sequence | tla-ts(1) | `corpus/tla-ts/packages/tla-ts/tests/fixtures/typed-tier/DomainFunctions.tla` + `corpus/tla-ts/packages/tla-ts/tests/fixtures/typed-tier/DomainFunctions.cfg` |
| 1 | config error: invalid value for constant 'Humans': unexpected symbol '%' | tlaplus(1) | `corpus/tlaplus/tlatools/org.lamport.tlatools/test-model/Github432.tla` + `corpus/tlaplus/tlatools/org.lamport.tlatools/test-model/Github432.cfg` |
