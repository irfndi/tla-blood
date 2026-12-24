# tla-ts bug corpus — `ts` sweep

987 reports, 2.9s.

| outcome | count | share |
|---|---:|---:|
| rejected | 987 | 100.0% |

## Frontend rejection codes (a report can carry several)

| code | count |
|---|---:|
| E_UNSUPPORTED_CALL | 3283 |
| E_SYNTAX | 1246 |
| E_IMPORT | 1102 |
| E_UNSUPPORTED_EXPR | 1011 |
| E_FLOAT | 314 |
| E_EXCEPTION_FLOW | 97 |
| E_LOOP | 62 |
| E_CONCURRENCY | 14 |
| E_UNSUPPORTED_TYPE | 5 |
| E_UNSUPPORTED_CONSTRUCT | 4 |
| E_NO_FINITE_DOMAIN | 3 |
| E_UNBOUNDED_STATE | 2 |

## Top rejection messages

| code | count | message |
|---|---:|---|
| E_IMPORT | 1102 | `import of 'module' is outside the single-file model` |
| E_UNSUPPORTED_CALL | 670 | `ts: call to 'String' is not a known pure helper or state operation` |
| E_UNSUPPORTED_EXPR | 504 | `expression 'new' cannot be lowered to TLA+` |
| E_UNSUPPORTED_EXPR | 330 | `expression 'arrow function' cannot be lowered to TLA+` |
| E_FLOAT | 314 | `ts: floating-point type 'float' has no finite domain` |
| E_UNSUPPORTED_CALL | 264 | `ts: call to 'join' is not a known pure helper or state operation` |
| E_SYNTAX | 246 | `ts: cannot parse expression ')' at line N, column N` |
| E_SYNTAX | 208 | `ts: cannot parse call arguments at line N, column N` |
| E_SYNTAX | 180 | `ts: cannot parse expression ',' at line N, column N` |
| E_UNSUPPORTED_CALL | 104 | `ts: call to 'stringify' is not a known pure helper or state operation` |
| E_SYNTAX | 97 | `ts: cannot parse expression ']' at line N, column N` |
| E_SYNTAX | 79 | `ts: cannot parse expression '.' at line N, column N` |
| E_UNSUPPORTED_EXPR | 75 | `ts: expression cannot be lowered to TLA+` |
| E_SYNTAX | 71 | `ts: cannot parse expression '=>' at line N, column N` |
| E_UNSUPPORTED_CALL | 63 | `ts: call to 'round' is not a known pure helper or state operation` |
| E_LOOP | 62 | `loop at N has no constant bound` |
| E_SYNTAX | 59 | `ts: cannot parse expression '}' at line N, column N` |
| E_UNSUPPORTED_CALL | 56 | `ts: call to 'locale' is not a known pure helper or state operation` |
| E_UNSUPPORTED_EXPR | 54 | `ts: expression 'run' cannot be lowered to TLA+` |
| E_EXCEPTION_FLOW | 49 | `exception control flow 'catch' is not modeled` |
| E_EXCEPTION_FLOW | 48 | `exception control flow 'try' is not modeled` |
| E_SYNTAX | 47 | `ts: cannot parse expression '=' at line N, column N` |
| E_SYNTAX | 42 | `ts: cannot parse expression ';' at line N, column N` |
| E_UNSUPPORTED_CALL | 41 | `ts: call to 'format' is not a known pure helper or state operation` |
| E_UNSUPPORTED_CALL | 36 | `ts: call to 'encodeURIComponent' is not a known pure helper or state operation` |
