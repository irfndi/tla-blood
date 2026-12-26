# tla-blood benchmark results

Raw: 29/2063 cases produce ok/violated (1.4%), elapsed 104s, everystate=on.
Valid-input oracle (everystate returns ok/violated): 0/0 produce a verdict (0.0%); exact match (verdict, invariant name, distinct count): 0/0 (0.0%).

| source | cases | pass | violated | error | timeout | es compared | match | mismatch | es-error (tb ok) |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| community-fpaxos-tlaplus | 1 | 0 | 0 | 1 | 0 | 0 | 0 | 0 | 0 |
| community-kafka-tlaplus | 35 | 0 | 0 | 35 | 0 | 0 | 0 | 0 | 0 |
| community-tlaplus-communitymodules | 4 | 0 | 0 | 4 | 0 | 0 | 0 | 0 | 0 |
| community-tlaplus-specs | 2 | 0 | 0 | 2 | 0 | 0 | 0 | 0 | 0 |
| everystate | 107 | 5 | 4 | 102 | 0 | 0 | 0 | 0 | 5 |
| tla-ts | 719 | 20 | 17 | 698 | 1 | 0 | 0 | 0 | 20 |
| tlaplus | 724 | 4 | 4 | 720 | 0 | 0 | 0 | 0 | 4 |
| tlaplus-examples | 242 | 0 | 0 | 242 | 0 | 0 | 0 | 0 | 0 |
| workspace-aetherdex | 23 | 0 | 0 | 23 | 0 | 0 | 0 | 0 | 0 |
| workspace-beam-clmm | 1 | 0 | 0 | 1 | 0 | 0 | 0 | 0 | 0 |
| workspace-goflux | 5 | 0 | 0 | 5 | 0 | 0 | 0 | 0 | 0 |
| workspace-meets-match | 1 | 0 | 0 | 1 | 0 | 0 | 0 | 0 | 0 |
| workspace-nexus-arc | 9 | 0 | 0 | 9 | 0 | 0 | 0 | 0 | 0 |
| workspace-open-polymarket | 5 | 0 | 0 | 5 | 0 | 0 | 0 | 0 | 0 |
| workspace-perpflip | 19 | 0 | 0 | 19 | 0 | 0 | 0 | 0 | 0 |
| workspace-prism-liquidity-agent | 166 | 0 | 0 | 166 | 0 | 0 | 0 | 0 | 0 |

## Failure groups (tla-blood errors, normalised)

| count | error | sources | minimal repro |
|---:|---|---|---|
| 881 | parse error at line 32: expected '==', found 'CONSTANTS' | tlaplus(292), tla-ts(193), workspace-prism-liquidity-agent(156), tlaplus-examples(136), everystate(50), workspace-perpflip(19), workspace-aetherdex(13), workspace-nexus-arc(9), workspace-open-polymarket(5), community-tlaplus-communitymodules(3), community-kafka-tlaplus(1), community-tlaplus-specs(1), workspace-beam-clmm(1), workspace-goflux(1), workspace-meets-match(1) | `corpus/community-kafka-tlaplus/transactions/diary/01_InitPidRequest/tlaplus/kafka_transactions.tla` + `corpus/community-kafka-tlaplus/transactions/diary/01_InitPidRequest/tlaplus/kafka_transactions.cfg` |
| 258 | parse error at line 11: unexpected token '\o' at top level | tlaplus(107), tla-ts(98), everystate(29), tlaplus-examples(14), workspace-aetherdex(10) | `corpus/everystate/test/community/IOFixture.tla` + `corpus/everystate/test/community/IOFixture.cfg` |
| 228 | parse error at line 365: unexpected backslash | tlaplus(65), tlaplus-examples(64), tla-ts(54), community-kafka-tlaplus(34), everystate(9), workspace-prism-liquidity-agent(2) | `corpus/community-kafka-tlaplus/groupprotocol/consumergroup/consumer_group_protocol.tla` + `corpus/community-kafka-tlaplus/groupprotocol/consumergroup/cg_3clients_liveness.cfg` |
| 175 | no invariant specified (add INVARIANT NAME to the .cfg or pass --invariant NAME) | tla-ts(99), tlaplus(59), tlaplus-examples(14), everystate(2), community-tlaplus-communitymodules(1) | `corpus/community-tlaplus-communitymodules/tests/IncompleteStates.tla` + `corpus/community-tlaplus-communitymodules/tests/IncompleteStates.cfg` |
| 152 | parse error at line 18: unexpected symbol '<' | tla-ts(77), tlaplus(68), everystate(4), tlaplus-examples(3) | `corpus/everystate/test/coverage/F.tla` + `corpus/everystate/test/coverage/F.s1.cfg` |
| 116 | parse error at line 28: expected an identifier, found '->' | tlaplus(63), tla-ts(41), tlaplus-examples(6), everystate(4), community-tlaplus-specs(1), workspace-goflux(1) | `corpus/community-tlaplus-specs/Watchdog.tla` + `corpus/community-tlaplus-specs/Watchdog.cfg` |
| 34 | unknown operator 'SUBSET' | tlaplus(22), tla-ts(11), everystate(1) | `corpus/everystate/test/regress/port/LazyCup.tla` + `corpus/everystate/test/regress/port/LazyCup.cfg` |
| 17 | unknown invariant 'Foo' | tla-ts(6), tlaplus(5), tlaplus-examples(4), everystate(2) | `corpus/everystate/test/pcal/OkCfgHasSpec.tla` + `corpus/everystate/test/pcal/OkCfgHasSpec.cfg` |
| 10 | unknown identifier 'Nat' | tlaplus(5), workspace-goflux(3), tla-ts(2) | `corpus/tla-ts/packages/tla-ts/tests/fixtures/modules/Scoped.tla` + `corpus/tla-ts/packages/tla-ts/tests/fixtures/modules/Scoped.cfg` |
| 8 | UNCHANGED applies to a state variable | tlaplus(5), tla-ts(3) | `corpus/tla-ts/packages/tla-ts/tests/fixtures/statechart/LoginGuarded/spec/LoginGuarded.tla` + `corpus/tla-ts/packages/tla-ts/tests/fixtures/statechart/LoginGuarded/spec/LoginGuarded.cfg` |
| 7 | parse error at line 15: prime (') applies only to a variable | tlaplus(6), tla-ts(1) | `corpus/tla-ts/packages/tla-ts/tests/fixtures/typed-tier/PrimedExpressions.tla` + `corpus/tla-ts/packages/tla-ts/tests/fixtures/typed-tier/PrimedExpressions.cfg` |
| 5 | parse error at line 5: expected THEN, found 'segments' | tlaplus(3), tla-ts(1), tlaplus-examples(1) | `corpus/tla-ts/packages/tla-ts/tests/fixtures/typed-tier/MissingSegments.tla` + `corpus/tla-ts/packages/tla-ts/tests/fixtures/typed-tier/MissingSegments.cfg` |
| 3 |  | tlaplus(2), tla-ts(1) | `corpus/tla-ts/packages/tla-ts/tests/fixtures/statechart/CounterInitPastHolds/spec/CounterInitPastHolds.tla` + `corpus/tla-ts/packages/tla-ts/tests/fixtures/statechart/CounterInitPastHolds/spec/CounterInitPastHolds.cfg` |
| 3 | parse error at line 7: expected EXCEPT or ]_var, found 'Next' | tla-ts(3) | `corpus/tla-ts/packages/tla-ts/tests/fixtures/tool-output/Replayed.tla` + `corpus/tla-ts/packages/tla-ts/tests/fixtures/tool-output/Replayed.cfg` |
| 2 | division by zero | everystate(1), tla-ts(1) | `corpus/everystate/test/regress/port/LazyParam.tla` + `corpus/everystate/test/regress/port/LazyParam.cfg` |
| 2 | unknown operator 'Init' for Init | tla-ts(2) | `corpus/tla-ts/packages/tla-ts/tests/fixtures/tlc-ext/TLCExtTrace.tla` + `corpus/tla-ts/packages/tla-ts/tests/fixtures/tlc-ext/TLCExtTrace.cfg` |
| 2 | parse error at line 16: expected '==', found ''' | tlaplus(2) | `corpus/tlaplus/general/tests/etest3.tla` + `corpus/tlaplus/general/tests/etest3.cfg` |
| 1 | quantifier domain must be a set | tla-ts(1) | `corpus/tla-ts/packages/tla-ts/tests/fixtures/cli-output/UnfingerprintedTupleBound.tla` + `corpus/tla-ts/packages/tla-ts/tests/fixtures/cli-output/UnfingerprintedTupleBound.cfg` |
| 1 | parse error at line 9: unexpected token '====' | tla-ts(1) | `corpus/tla-ts/packages/tla-ts/tests/fixtures/tool-output/Always.tla` + `corpus/tla-ts/packages/tla-ts/tests/fixtures/tool-output/Always.cfg` |
| 1 | parse error at line 3: expected ELSE, found 'x' | tla-ts(1) | `corpus/tla-ts/packages/tla-ts/tests/fixtures/typed-tier/FailedPrint.tla` + `corpus/tla-ts/packages/tla-ts/tests/fixtures/typed-tier/FailedPrint.cfg` |
| 1 | primed variable 'F' is not bound | tlaplus(1) | `corpus/tlaplus/tlatools/org.lamport.tlatools/test-model/PrimedFcnApply.tla` + `corpus/tlaplus/tlatools/org.lamport.tlatools/test-model/PrimedFcnApply.cfg` |
