# Source frontends notes (TS/JS, Python, Go, Java, Ruby, C#, C++, Rust and PHP)

Implementation of the design handoff in
`handoffs/frontend-design/` (shared IR, TLA+ emitter, bounds inference,
TypeScript/JavaScript and Python extractors, CLI dispatch).

## Files

- `src/ir.blood` — shared IR (types prefixed `Ir`; namespace `tla_blood`).
- `src/tla_emit.blood` — language-agnostic emitter (IR -> `.tla` + `.cfg`).
- `src/frontend.blood` — source AST, annotation scanner, symbolic
  state-transformer, interval bounds inference, type-text domain parser.
- `src/build_model.blood` — export classification, helper registration,
  bounds pragmas (`@tla:bound`, `--bound`), diagnostics.
- `src/py_frontend.blood` — indentation parser for the Python subset.
- `src/ts_frontend.blood` — brace parser for the TS/JS subset.
- `src/go_frontend.blood` — Go tokenizer/parser (newline semicolons, zero
  values, iota constants, struct types, switch -> If).
- `src/java_frontend.blood` — Java tokenizer/parser (class members, static
  fields/methods, switch -> If, `new` collection literals).
- `src/cs_frontend.blood` — C# tokenizer/parser (static fields and
  auto-properties as state, `const`/`static readonly` constants, `public static`
  methods, switch -> If, async/await/lock/Thread -> `E_CONCURRENCY`).
- `src/cpp_frontend.blood` — C++ preprocessor + tokenizer/parser (namespace
  variables, `const`/`constexpr` constants, free functions, `#define` literal
  macros, whitelisted includes, braces/vector initializers).
- `src/rust_frontend.blood` — Rust tokenizer/parser (`static mut` and
  `static COUNT: AtomicI32 = AtomicI32::new(0)` state, `const`, `pub fn`
  exports, `load`/`store`/`fetch_add`/`fetch_sub`/`swap`, tail expressions).
- `src/php_frontend.blood` — PHP tokenizer/parser (top-level `$vars`,
  `global`, functions, `const`/`define`, `===`/`!==`, `assert`).
- `src/ruby_frontend.blood` — Ruby line/token parser (top-level `$globals` as
  state, uppercase constants, `def` exports, `return if` guards, `name?`
  boolean readers as invariants, a single `# @tla:model` class with `@ivars`).
- `src/frontends.blood` — extension dispatch and `tla-blood check <source>`
  pipeline (extract -> emit in memory -> existing core checker).
- `src/frontend_tests.blood` — end-to-end tests (samples through emit + core).
- `src/main.blood` — additive CLI options: `check` subcommand, `--emit-tla`,
  `--emit-cfg`, `--lang`, `--bound`. Existing `tla-blood <spec.tla>` behaviour
  is unchanged.

## Divergences from the handoff samples

1. **Inequality operator.** The handoff's emitted `.tla` samples use `#` for
   not-equal. The core's lexer/parser only accepts `/=` (the README table lists
   `=` and `/=`). The emitter writes `/=`; semantics are identical, but the
   handoff sample text cannot be parsed by this core as-is.
2. **`UNCHANGED` tuples.** The emitter writes one `/\ UNCHANGED v` conjunct per
   unchanged variable rather than a tuple; the core accepts both forms, so
   semantics are identical.
3. **Domain sets are concrete.** `DomainSet` is emitted as an explicit finite
   set literal enumerated from the `IrDomain` (capped at 4096 values), which is
   the same finite set for the small default domains and accepted by the core
   and standard TLA+ tools.
4. **Fairness.** `@fair` / `@strong_fair` are recorded on the action and noted
   in the emitted module as a comment; the generated `Spec` still omits fairness
   conjuncts, so source-mode models are safety/liveness checks without fairness
   (the TLA+ engine itself parses and checks `WF_`/`SF_` when a spec asks for
   them).
5. **Temporal properties.** `Eventually`, `AlwaysEventually`,
   `EventuallyAlways` and `LeadsTo` emit standard TLA+ temporal syntax and cfg
   `PROPERTY` entries, which the engine checks (violations exit `13` with a
   lasso trace). `@tla:leads_to` currently has no target-expression grammar and
   emits `~> TRUE`.
6. **IR shape.** Blood has no imports, so all IR types live in `tla_blood` with
   an `Ir` prefix and positional enum payloads instead of the named-field
   variants in the handoff `ir.blood`. Semantics match.
7. **Bounds inference for guarded growth.** The interval fixpoint over-
   approximates relational guards (e.g. `p1 == 1` in the lost-update sample):
   growth under a non-true action guard is bounded to a small inferred range
   with a warning rather than rejected, because the terminated-state protocol
   (p1 == 2 disables write1) is not visible to an interval domain. Growth with
   no guard at all still reports `E_UNBOUNDED_STATE`.
8. **Type defaults.** TypeScript `number` is the fixed TLA-ts domain
   `-3..3` (not widened from call sites); Python `int` and untyped state are
   inferred from initializers, guards and updates. Python `int` uses the
   inferred range.
9. **`@always`.** A parameterless/parameterized predicate annotated `@always`
   (or JSDoc `@always`) becomes an action property; `before.x` lowers to the
   pre-state variable `x` (unprimed) while `x` is primed, e.g.
   `monotonic == [][(n') >= (n)]_vars`.

## Subset implemented

- Python: module-level assignments and annotated declarations, public `def`
  exports, `global`, `if/elif/else`, early `return`, `assert`, assignments,
  augmented assignments, tuple swap, field/index writes, mutating methods
  (`append`, `push`, `add`, `pop`, `remove`, `discard`, `clear`), expressions
  (`and/or/not/in/not in`, comparisons, chained comparisons, arithmetic,
  conditional expression, calls, indexing, attribute access, literals,
  list/set/dict literals, comprehensions rejected), `typing`/`dataclasses`
  imports allowed, other imports `E_IMPORT`, classes/async/loops/try/raise
  rejected with the shared diagnostics.
- TypeScript/JavaScript: top-level `let`/`var`/`const` (primitive `const` is a
  constant), `export function`, `export const f = (...) => ...`, trailing
  `export { ... }`, private helpers, JSDoc `@tla:*` and TLA-ts tags,
  annotations, type annotations (literal unions, arrays, tuples, objects,
  `Set`, `Map`, `Record`, `Optional`/`T | null`), statements/expressions as
  above, JS shares the parser with types disabled and infers domains from
  initializers. Rejections: classes, `import`, `async`/`await`, `export
  default`, loops (`E_LOOP`), exceptions (`E_EXCEPTION_FLOW`), `console`
  (`E_UNSUPPORTED_CALL`), floats (`E_FLOAT`).

- Go: package-level `var` (single/grouped) with explicit zero values,
  `const` including `iota` groups, named types (`type X int`, struct records),
  capitalized `func` exports, lowercase pure helpers, receivers/methods
  rejected with a conversion hint, `if`/`else`, `switch` without fallthrough
  -> `If`, early `return`, assignments (`=`, `:=`, compound, tuple swap),
  `append(a, x)` -> `Append`. Rejections: `go`/`select`/`chan` -> `E_CONCURRENCY`,
  `interface{}`/pointers/func types -> `E_UNSUPPORTED_TYPE`, `defer` ->
  `E_UNSUPPORTED_CONSTRUCT`, `panic`/`recover` -> `E_EXCEPTION_FLOW`,
  loops -> `E_LOOP`, `import` -> `E_IMPORT`, `delete`/`close` calls.
- Java: one `class`; `static` fields as state, `static final` primitives as
  constants, `public static` methods as exports, non-public static methods as
  helpers, parameterless static boolean methods as invariants, `if`/`else`,
  `return`, `assert`, `switch` on literals -> `If`, `++`/`--`, compound
  assignments, `new ArrayList<>()`/`new int[]{}` initializers. Rejections:
  instance fields/methods -> `E_UNSUPPORTED_CONSTRUCT` with hint to make them
  `static`, `volatile`/`synchronized`/Thread types -> `E_CONCURRENCY`,
  `try/catch/throw` -> `E_EXCEPTION_FLOW`, loops -> `E_LOOP`, imports ->
  `E_IMPORT`, native/constructors/nested types.

Not implemented in v1: constant loop unrolling, Python loops, `match` in
Python, Java `enum`/`record` type declarations, Go multi-file package loading,
and wrapper `--emit-dir`.

## Verified runs

```
$ ./tla-blood check examples/counter.py
Model checking completed. No error has been found.
3 states generated, 3 distinct states found, 0 states left on queue.

$ ./tla-blood check examples/counter.ts
Model checking completed. No error has been found.
3 states generated, 3 distinct states found, 0 states left on queue.

$ ./tla-blood check examples/lost_update.py
Error: Invariant no_lost_update is violated.
... (5-state trace) ...
13 states generated, 12 distinct states found, 4 states left on queue.
exit 12

$ ./tla-blood check examples/lost_update.ts
Error: Invariant noLostUpdate is violated.
... (5-state trace) ...
13 states generated, 12 distinct states found, 4 states left on queue.
exit 12

$ ./tla-blood check examples/counter.go
Model checking completed. No error has been found.
3 states generated, 3 distinct states found, 0 states left on queue.

$ ./tla-blood check examples/lost_update.go
Error: Invariant NoLostUpdate is violated.
... (5-state trace) ...
13 states generated, 12 distinct states found, 4 states left on queue.
exit 12

$ ./tla-blood check examples/Counter.java
Model checking completed. No error has been found.
3 states generated, 3 distinct states found, 0 states left on queue.

$ ./tla-blood check examples/lost_update.java
Error: Invariant noLostUpdate is violated.
... (5-state trace) ...
13 states generated, 12 distinct states found, 4 states left on queue.
exit 12

$ ./tla-blood check examples/counter.cs
Model checking completed. No error has been found.
3 states generated, 3 distinct states found, 0 states left on queue.

$ ./tla-blood check examples/lost_update.cs
Error: Invariant NoLostUpdate is violated.
... (5-state trace) ...
13 states generated, 12 distinct states found, 4 states left on queue.
exit 12

$ ./tla-blood check examples/counter.cpp
Model checking completed. No error has been found.
3 states generated, 3 distinct states found, 0 states left on queue.

$ ./tla-blood check examples/lost_update.cpp
Error: Invariant noLostUpdate is violated.
... (5-state trace) ...
13 states generated, 12 distinct states found, 4 states left on queue.
exit 12

$ ./tla-blood check examples/counter.rs
Model checking completed. No error has been found.
3 states generated, 3 distinct states found, 0 states left on queue.

$ ./tla-blood check examples/lost_update.rs
Error: Invariant noLostUpdate is violated.
... (5-state trace) ...
13 states generated, 12 distinct states found, 4 states left on queue.
exit 12

$ ./tla-blood check examples/counter.php
Model checking completed. No error has been found.
3 states generated, 3 distinct states found, 0 states left on queue.

$ ./tla-blood check examples/lost_update.php
Error: Invariant noLostUpdate is violated.
... (5-state trace) ...
13 states generated, 12 distinct states found, 4 states left on queue.
exit 12
```

`tla-blood check <file>` routes through
extract -> emit -> core check; `--emit-tla` and `--emit-cfg` print the generated
module/config. Emitter change: `IF ... THEN ... ELSE ...` expressions are now
always parenthesized so a following `/\` conjunct is not swallowed by the core
parser.

`blood test` runs 44 tests including the end-to-end frontend tests (TS/JS,
Python, Go, Java, Ruby, C#, C++, Rust, PHP; happy paths and out-of-scope diagnostics).
Source-mode failures: an unreadable source file exits `150`, a missing `--cfg`
exits `151`, an invalid `--lang` value is a usage error (exit `2`), and a model
rejected by a frontend prints its `E_*` diagnostic and exits `255`.
- C#: one class; `static` fields and `static` auto-properties as state,
  `const`/`static readonly` primitives as constants, `public static` methods as
  exports, non-public static methods as helpers. `async`/`await`, `lock`,
  `Thread`/`Task`/`Monitor`/`Mutex` report `E_CONCURRENCY`; `foreach`/`for`/
  `while` report `E_LOOP`; `using` reports `E_IMPORT`.
- C++: namespace-level variables as state, `const`/`constexpr` globals as
  constants, free functions as exports/`static` functions as helpers,
  `bool` functions as invariants, `std::vector`/`std::array`/`std::set`/
  `std::map`/`std::optional`/`std::tuple` types; `#define NAME literal`
  macros inlined; `#include` whitelist (`cstdint`, `string`, `vector`,
  `array`, `set`, `map`, `optional`, `tuple`, `cassert`, `iostream`, `cstdio`,
  `unordered_set`, `unordered_map`); `<thread>`/`<mutex>`/`<atomic>` report
  `E_CONCURRENCY`, conditional compilation and other includes report
  `E_UNSUPPORTED_CONSTRUCT`/`E_IMPORT`.
- Rust: `static mut NAME: T = init;` and `static NAME: AtomicI32 =
  AtomicI32::new(init);` state, `const NAME: T = init;` constants, `pub fn`
  exports (non-`pub` helpers), `bool` functions and tail expressions as
  invariants; atomic `load` reads, `store`/`swap`/`fetch_add`/`fetch_sub`
  write; `assert!`/`assert_eq!`/`assert_ne!`; `use` reports `E_IMPORT`,
  `thread`/`Mutex`/`async` report `E_CONCURRENCY`, loops report `E_LOOP`.
- PHP: top-level `$var = expr;` state, functions as exports, `bool`-returning
  parameterless functions as invariants, `global` accepted, `const`/`define`
  constants, `===`/`!==` normalized, `assert(cond)` guards; `include`/`require`
  report `E_IMPORT`, classes report `E_UNSUPPORTED_CONSTRUCT`, loops report
  `E_LOOP`.

