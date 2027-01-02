# Blood language notes (from building tla-blood)

> These notes were written while building the first slice with Blood **0.0.21**
> (`blood 0.0.21 (#ecd70744, store vintage #84dcf744)`). The repository now pins and builds
> with Blood **0.0.30** (see `AGENTS.md`, `.github/workflows/` and `package.blood`); the
> language notes below remain valid unless noted.

Blood toolchain used at the time: **0.0.21**, installed with
`curl -fsSLO https://github.com/anomalyco/blood/raw/HEAD/tools/install/install.sh && sh install.sh`
(binaries in `~/.blood/bin`; add that directory to `PATH`). Upstream docs live in the
`anomalyco/blood` repo: `skills/blood/SKILL.md`, `skills/blood/references/language.md`,
`skills/blood/references/traps.md`, `docs/guide/*`.

## Project setup

- A package is a directory with `package.blood`:

  ```blood
  Package {
      name: "tla-blood"
      version: "0.1.0"
      entry: "tla_blood.main"
      src: "src"
  }
  ```

- Every `.blood` file in the package is compiled together; there are no imports. A file declares
  `namespace tla_blood` and that namespace applies for the rest of the file. Sibling files with
  the same namespace can call each other's `pub` (and same-package `priv`) items directly.
- `.blood/` is the compiler store (gitignored). Commands used here:
  - `blood check` — type/ownership check (~0.2–1 s incremental).
  - `blood test` — runs `test "sentence" { ... }` blocks; tests can use `?` without declaring a
    `fails` row. `blood test -k "name"` selects one test.
  - `blood build tla_blood.main -o ./tla-blood` — native binary (~2–3 s).
  - `blood lint` — many `advice` and `warning` items (mostly `clone_in_loop`); warnings do not
    fail the build.

## Syntax and language facts learned

- **Recursive enums work directly**: `enum Expr { Int(i64), Binary(BinOp, Expr, Expr) }` checks
  and runs. No `Box` needed (and `*x` deref syntax was not valid for `Box<Expr>` in a quick probe).
  `Vec` fields are also fine.
- **Mutability**: `let x = 0` is mutable; `let mut` is rejected. Function parameters are read
  borrows unless marked `mut` or `move`. Passing an owned local to a `move` parameter works;
  passing a field/view or a read parameter requires `.clone()` or `move`.
- **Strings**: `str` is owned; `s[a..b]` is a *view* and must be `.clone()`d when stored in a
  struct, returned, or kept in a `Vec`. There is no `+` for strings and no `.to_owned()` on `str`;
  build with interpolation `"${a}-${b}"` or `let s = ""; s.push(...)`.
  `s.push_byte(b)` requires `b < 128` (lint warns if not proven); for arbitrary scalars use
  `std.text.from_scalar(c)` / `s.chars()` (yields `std.text.Char`, a `u32` alias).
- **Raw strings**: `r#"..."#` are verbatim and span lines — handy for embedding TLA+ specs in
  tests (no escaping of `\` or `"`).
- **Match guards** (`Value.Int(i) if cond =>`) were refused with `unsupported construct: guard`;
  rewrite as a plain arm with an `if` inside. Guards in `if`/`is` work; match arms are
  exhaustive.
- **Equality on custom enums** needs `@derive(Eq)` or an explicit helper: `==` on `Value`
  (an enum with `Vec`/`Map` fields) failed `trait_impl: no impl of the required trait`; this
  code defines `value_eq` by hand. `TokenKind` uses `@derive(Copy, Eq)`.
- **Companion methods**: a dot-call `p.peek()` requires the function to be declared as
  `fn Parser.peek(p: Parser)`, not `fn peek(p: Parser)`. Free helpers stay plain functions.
- **Maps**: `Map.new()` from context; `contains(k)`, `lookup(k) -> Option<V>` (clones the value),
  `insert(move k, move v)` (takes ownership, so insert `name.clone(), value.clone()` when the
  source is borrowed/read).
- **Failure handling**: functions declare `fails { E }`; callers must propagate with `?` or
  handle with `try { ... } catch { E { .. } => ... }`. String interpolation works in `fail`
  messages. Tests infer their failure rows and may use `?` directly.
  - `std.num.parse_u64(s)` returns `u64` and *fails* with `std.Malformed` / `std.Overflow`
    (not a `Result`); wrap in `try/catch` or use `?? default`.
  - `std.sys.Fs.read_text(path)` fails `std.sys.IoError` / `std.Malformed`.
  - `std.sys.Stdio.write_out(s)` needs `std.sys.Stdio` and fails `std.sys.IoError`;
    `eprintln(s)` does not fail. `main() -> u8` returns the process exit status and can declare
    `needs { std.sys.Fs, std.sys.Stdio, std.sys.Env }`.
- **CLI args**: `std.os.args()` returns `Vec<str>` *without* the program name (index 0 is the
  first argument). Needs `std.sys.Env`.
- **Ownership gotchas hit while writing the checker**:
  - `for x in move vec` needs an owned `Vec` (not a read parameter); plain `for x in vec`
    borrows, so storing an element requires `.clone()`.
  - `for` loop elements over a `Vec` are borrows: `.clone()` values kept into structs.
  - A `for` loop binding over a local `Vec` must not outlive the loop: assigning
    `missing = inv` where `inv` is a loop borrow was rejected at lowering (`BIR ownership rule
    LenderKilled`); use `inv.clone()`.
  - Mutating a local `Map` obtained via a read-borrow `env.clone()` is fine, but helper
    parameters that mutate should be owned copies (`env.clone()` then insert) to avoid `mut`
    parameter plumbing.
  - `1u64` suffixes are rarely needed; context types literals. `u64.len()` results are `u64`
    already (no `.to_u64()` method on `u64`).
- **Control flow**: `while cond { ... }` and `loop { ... break x }` work. `continue` is for
  stateful loops (`loop (i: u64 = 0) { ... continue(i + 1) }`); use `if/else` instead of bare
  `continue` in a `while` when unsure.
- **Testing**: `assert a == b` on `Vec<str>` works and failures print both sides. `assert`
  failure messages show helpful diffs (e.g. `"a" != "b"`). `blood test` caches results, including
  failures until the source changes.

## What Blood could and could not do for this slice

**Could:**

- Express the full AST as recursive enums with `Vec` children, pattern-match with `match`/`is`,
  destructure tuples and structs, and recurse freely (parser, evaluator, state search).
- `Map<str, Value>` for variable environments, `Map<str, u64>` for the distinct-state table, and
  `Vec` for the BFS queue and trace nodes.
- `std.Vec.sort_by { a, b => a.0.cmp(b.0) }` for canonical ordering of sets/functions/records.
- Structs with default fields and `Option`/`fail`/`?`/`try`/`catch` for errors.
- Fast native builds (~2–3 s) and a compact CLI with exit codes.
- Unit and end-to-end tests (`blood test`) exercising lexer, parser, evaluator, checker, report.

**Could not / rough edges (with workarounds used):**

- `Expr` match guards: moved the guard into an `if` inside the arm.
- `==` on non-derived recursive enums: wrote `value_eq` manually.
- `Box<Expr>` deref syntax not obvious; avoided `Box` because recursive enums compile directly.
- `let cur = env` from a read parameter is rejected as "unsupported ownership: value that is kept
  must be owned"; used `env.clone()`.
- Returning/keeping slices from `str`: always `.clone()` (or pass `view` deliberately).
- Lint emits many `clone_in_loop` warnings in the evaluator (cloning `Env`/`Expr` per iteration).
  This is a performance improvement opportunity for a later slice, not a correctness issue.
  Adding `blood-lint.json` with `"clone_in_loop": false` or refactoring the evaluator would quiet it.
- `@derive(Show)` was needed if interpolating an enum in a string; otherwise derive or hand-write
  a name function.
- Reading `std.sys.Fs` / `Stdio` in `main` with `needs { ... }` works directly (no explicit
  `provide` needed for the default layers).

## Suggested next slice

1. **Evaluator performance and borrow cleanup**: remove per-iteration clones in `eval.blood`
   (pass `Env` mutably or thread state in `Outcome`s more narrowly), add `blood-lint.json` for
   accepted `clone_in_loop`.
2. **Broader TLA+**: `LET ... IN`, `CASE`, `CHOOSE`, `\o` sequence concatenation, `SUBSET`,
   `UNION`, `{x \in S : p}` with tuple binders, `f.g` vs `r.a` disambiguation, `\X`/cartesian
   product, operator parameters (`Op(_) ==`), `RECURSIVE`/`DEFINE`, constants with `CONSTANT`.
3. **Bounded/queue controls**: `--depth`, `--continue` (report all violations), deadlock checks
   honouring `CHECK_DEADLOCK`, and a `--dump dot` / JSON state-graph output.
4. **Liveness/fairness** (`[]<>`, `~>`, `WF_`, `SF_`) and `SYMMETRY`/`VIEW`/`ALIAS` are the
   natural follow-ups once safety checking is solid; each needs a different exploration engine
   (SCC/counterexample cycle detection) so keep them as separate slices.
5. **Language-independent frontends**: a Blood-source frontend that emits the same `Module` AST
   (or directly constructs `Expr`/`Def`), and/or a tla-ts-style transpiler step, aligning with
   the "for Blood, any language" goal.
