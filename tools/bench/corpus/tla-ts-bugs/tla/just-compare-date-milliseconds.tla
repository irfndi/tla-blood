---- MODULE ProgramCode ----
EXTENDS ESRuntime, ESCanonical
CodeBasejclcod4f == 4
Units3 == StringUnits("toString")
Units32 == StringUnits("compare")
Units57 == StringUnits("tested")
Units58 == StringUnits("isEqual")
Units59 == StringUnits("check")
Units60 == StringUnits("checkSecondsApart")
Units61 == StringUnits("checkCalendarDays")
Units62 == StringUnits("holds")
Declarejclcod4f_2(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units57, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, False)) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Declarejclcod4f_3(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units58, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, False)) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Assignjclcod4f_4(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units57, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Ok(t.s, True))
Units63 == StringUnits("Date")
Units64 == <<4588, 55407, 8, 21>>
Newjclcod4f_5(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units63, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE NewNamedAt(Units64, Val(r), Ok(r.s, <<Num([k |-> "int", neg |-> FALSE, i |-> 1, m |-> <<>>, e |-> 0])>>), Units63)
Units65 == <<4588, 55407, 8, 34>>
Newjclcod4f_6(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units63, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE NewNamedAt(Units65, Val(r), Ok(r.s, <<Num([k |-> "int", neg |-> FALSE, i |-> 2, m |-> <<>>, e |-> 0])>>), Units63)
Argumentsjclcod4f_7(s, ctx) ==
  LET a1 == Newjclcod4f_5(s, ctx) IN IF IsAbrupt(a1) THEN a1 ELSE
  LET a2 == Newjclcod4f_6(a1.s, ctx) IN IF IsAbrupt(a2) THEN a2 ELSE
  Ok(a2.s, <<Val(a1), Val(a2)>>)
Units66 == <<4588, 55407, 8, 13>>
Calljclcod4f_8(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units32, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units66, Val(c), Undefined, Argumentsjclcod4f_7(c.s, ctx), Units32)
Assignjclcod4f_9(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units58, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), GetValueThen(Calljclcod4f_8(t.s, ctx)))
Statementsjclcod4f_10(s, ctx) ==
  LET q1 == StatementResult(Assignjclcod4f_4(s, ctx), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  StatementResult(Assignjclcod4f_9(q1.s, ctx), Val(q1))
CodeRecordjclcod4f_1 == [id |-> CodeBasejclcod4f + 1, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 1, 73>>, naming |-> [naming |-> "static", sfi |-> Units59, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_11(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_1, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_12(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units59, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_11(l1.s, ctx, Str(Units59))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Units67 == <<4588, 55407, 13, 21>>
Newjclcod4f_14(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units63, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE NewNamedAt(Units67, Val(r), Ok(r.s, <<Num([k |-> "int", neg |-> FALSE, i |-> 1000, m |-> <<>>, e |-> 0])>>), Units63)
Units68 == <<4588, 55407, 13, 37>>
Newjclcod4f_15(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units63, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE NewNamedAt(Units68, Val(r), Ok(r.s, <<Num([k |-> "int", neg |-> FALSE, i |-> 2000, m |-> <<>>, e |-> 0])>>), Units63)
Argumentsjclcod4f_16(s, ctx) ==
  LET a1 == Newjclcod4f_14(s, ctx) IN IF IsAbrupt(a1) THEN a1 ELSE
  LET a2 == Newjclcod4f_15(a1.s, ctx) IN IF IsAbrupt(a2) THEN a2 ELSE
  Ok(a2.s, <<Val(a1), Val(a2)>>)
Units69 == <<4588, 55407, 13, 13>>
Calljclcod4f_17(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units32, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units69, Val(c), Undefined, Argumentsjclcod4f_16(c.s, ctx), Units32)
Assignjclcod4f_18(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units58, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), GetValueThen(Calljclcod4f_17(t.s, ctx)))
Statementsjclcod4f_19(s, ctx) ==
  LET q1 == StatementResult(Assignjclcod4f_4(s, ctx), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  StatementResult(Assignjclcod4f_18(q1.s, ctx), Val(q1))
CodeRecordjclcod4f_2 == [id |-> CodeBasejclcod4f + 2, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 74, 152>>, naming |-> [naming |-> "static", sfi |-> Units60, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_20(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_2, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_21(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units60, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_20(l1.s, ctx, Str(Units60))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Units70 == StringUnits("iso")
Memberjclcod4f_22(s, ctx) ==
  LET r == ResolveThisBinding(s, ctx) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units70), TRUE, Empty))
Assignjclcod4f_23(s, ctx) ==
  LET t == Memberjclcod4f_22(s, ctx) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), IdentifierValue(t.s, ctx.lex, Units70, TRUE, <<>>))
Statementsjclcod4f_24(s, ctx) ==
  StatementResult(Assignjclcod4f_23(s, ctx), Empty)
Units71 == StringUnits("CalendarDay")
CodeRecordjclcod4f_4 == [id |-> CodeBasejclcod4f + 4, strict |-> TRUE, kind |-> "normal", length |-> 1, sourceText |-> <<300734575, 204, 247>>, naming |-> [naming |-> "static", sfi |-> Units71, inferred |-> Empty], bare |-> FALSE]
Fieldjclcod4f_25(s, ctx, home) ==
  LET k == Ok(s, Str(Units70)) IN IF IsAbrupt(k) THEN k ELSE Ok(k.s, ElementRecord("field", Val(k)))
Units72 == StringUnits("Symbol")
Units73 == StringUnits("toStringTag")
MemberValuejclcod4f_26(s, ctx, pos) ==
  LET r == IdentifierValue(s, ctx.lex, Units72, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE PropertyValue(r.s, Val(r), Str(Units73), pos)
Statementsjclcod4f_27(s, ctx) ==
  StatementResult(ReturnValueThen(Ok(s, Str(Units63))), Empty)
CodeRecordjclcod4f_5 == [id |-> CodeBasejclcod4f + 5, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 253, 297>>, naming |-> [naming |-> "runtime", sfi |-> <<>>, inferred |-> Empty], bare |-> FALSE]
Units74 == <<4588, 55407, 20, 17>>
Elementjclcod4f_28(s, ctx, home) ==
  LET k == ToPropertyKeyThen(MemberValuejclcod4f_26(s, ctx, Units74)) IN IF IsAbrupt(k) THEN k ELSE LET f == CodeFunctionCreate(k.s, Intrinsic(k.s, "FunctionPrototype"), CodeRecordjclcod4f_5, FALSE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(MakeMethod(f.s, f.v, home), f.v, Val(k), <<103, 101, 116>>), [ElementRecord("getter", Val(k)) EXCEPT !.get = f.v])
MemberValuejclcod4f_29(s, ctx, pos) ==
  LET r == ResolveThisBinding(s, ctx) IN IF IsAbrupt(r) THEN r ELSE PropertyValue(r.s, Val(r), Str(Units70), pos)
Units75 == <<4588, 55407, 21, 30>>
Statementsjclcod4f_30(s, ctx) ==
  StatementResult(ReturnValueThen(MemberValuejclcod4f_29(s, ctx, Units75)), Empty)
CodeRecordjclcod4f_6 == [id |-> CodeBasejclcod4f + 6, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 303, 333>>, naming |-> [naming |-> "static", sfi |-> Units3, inferred |-> Empty], bare |-> FALSE]
Elementjclcod4f_31(s, ctx, home) ==
  LET k == Ok(s, Str(Units3)) IN IF IsAbrupt(k) THEN k ELSE LET f == CodeFunctionCreate(k.s, Intrinsic(k.s, "FunctionPrototype"), CodeRecordjclcod4f_6, FALSE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(MakeMethod(f.s, f.v, home), f.v, Val(k), <<>>), [ElementRecord("method", Val(k)) EXCEPT !.value = f.v])
Units76 == StringUnits("constructor")
Classjclcod4f_32(s, ctx, name) ==
  LET env == NewDeclarativeEnvironment(s, ctx.lex)
      s0 == CreateImmutableBinding(env.s, env.e, Units71, TRUE).s
      priv == NewPrivateEnvironment(s0, ctx.priv, <<>>)
      s1 == priv.s
      cctx == [ctx EXCEPT !.lex = env.e, !.priv = priv.env] IN
  LET h == Ok(s1, Empty) IN IF IsAbrupt(h) THEN h ELSE
  LET parents == Ok(h.s, [proto |-> Intrinsic(h.s, "ObjectPrototype"), ctor |-> Intrinsic(h.s, "FunctionPrototype")]) IN IF IsAbrupt(parents) THEN parents ELSE
  LET proto == OrdinaryObjectCreate(parents.s, Val(parents).proto) IN
  LET made == LET m == CodeFunctionCreate(proto.s, Val(parents).ctor, CodeRecordjclcod4f_4, FALSE, cctx.lex, cctx.priv) IN Ok(SetFunctionName(MakeClassConstructor(MakeMethod(m.s, m.v, Val(proto)), m.v), m.v, Str(Units71), <<>>), m.v) IN
  LET F == Val(made)
      s2 == MakeConstructor(made.s, F, FALSE, Val(proto))
      s3 == SetO(s2, F, [O(s2, F) EXCEPT !.slots = [ctorKind |-> "base", sourceText |-> <<300734575, 163, 337>>] @@ @])
      s4 == CreateMethodProperty(s3, Val(proto), Str(Units76), F).s IN
  LET els == LET c1 == Fieldjclcod4f_25(s4, cctx, Val(proto)) IN IF IsAbrupt(c1) THEN c1 ELSE
  LET c2 == Elementjclcod4f_28(c1.s, cctx, Val(proto)) IN IF IsAbrupt(c2) THEN c2 ELSE
  LET c3 == Elementjclcod4f_31(c2.s, cctx, Val(proto)) IN IF IsAbrupt(c3) THEN c3 ELSE
  Ok(c3.s, <<Val(c1), Val(c2), Val(c3)>>) IN IF IsAbrupt(els) THEN els ELSE
  LET ds == DefineElementsOn(els.s, F, <<>>) IN IF IsAbrupt(ds) THEN ds ELSE
  LET di == DefineElementsOn(ds.s, Val(proto), <<Val(els)[2], Val(els)[3]>>) IN IF IsAbrupt(di) THEN di ELSE
  LET sf == SetO(di.s, F, [O(di.s, F) EXCEPT !.slots = [privateMethods |-> PrivateMethodsOf(<<Val(els)[2], Val(els)[3]>>, <<>>), fields |-> <<Val(els)[1]>>, initializers |-> Empty] @@ @]) IN
  LET sm == AddPrivateMethods(sf, F, PrivateMethodsOf(<<>>, <<>>)) IN IF IsAbrupt(sm) THEN sm ELSE
  LET sb == InitializeBinding(sm.s, env.e, Units71, F).s IN
  LET st == StaticElementsEvaluation(sb, F, <<>>) IN IF IsAbrupt(st) THEN st ELSE Ok(st.s, F)
ClassDeclarationjclcod4f_33(s, ctx) ==
  LET r == Classjclcod4f_32(s, ctx, EmptyStr) IN IF IsAbrupt(r) THEN r ELSE LET b == LocalInitialize(r.s, 1, Val(r)) IN IF IsAbrupt(b) THEN b ELSE Ok(b.s, Empty)
Units77 == <<4588, 55407, 26, 23>>
Units78 == StringUnits("2025-04-01")
Newjclcod4f_35(s, ctx) ==
  LET r == LocalValue(s, 1, Units71) IN IF IsAbrupt(r) THEN r ELSE NewNamedAt(Units77, Val(r), Ok(r.s, <<Str(Units78)>>), Units71)
Units79 == <<4588, 55407, 26, 54>>
Units80 == StringUnits("2025-04-02")
Newjclcod4f_36(s, ctx) ==
  LET r == LocalValue(s, 1, Units71) IN IF IsAbrupt(r) THEN r ELSE NewNamedAt(Units79, Val(r), Ok(r.s, <<Str(Units80)>>), Units71)
Argumentsjclcod4f_37(s, ctx) ==
  LET a1 == Newjclcod4f_35(s, ctx) IN IF IsAbrupt(a1) THEN a1 ELSE
  LET a2 == Newjclcod4f_36(a1.s, ctx) IN IF IsAbrupt(a2) THEN a2 ELSE
  Ok(a2.s, <<Val(a1), Val(a2)>>)
Units81 == <<4588, 55407, 26, 15>>
Calljclcod4f_38(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units32, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units81, Val(c), Undefined, Argumentsjclcod4f_37(c.s, ctx), Units32)
Assignjclcod4f_39(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units58, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), GetValueThen(Calljclcod4f_38(t.s, ctx)))
Statementsjclcod4f_40(s, ctx) ==
  StatementResult(Assignjclcod4f_39(s, ctx), Empty)
Assignjclcod4f_41(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units58, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Ok(t.s, True))
Statementsjclcod4f_42(s, ctx) ==
  StatementResult(Assignjclcod4f_41(s, ctx), Empty)
Tryjclcod4f_43(s, ctx) ==
  LET r == Statementsjclcod4f_40(s, ctx) IN
  LET c == IF r.c.type = "throw" THEN IF IsExiting(r.s) THEN r ELSE Statementsjclcod4f_42(r.s, ctx) ELSE r IN
  UpdateEmptyThen(Undefined, c)
Statementsjclcod4f_44(s, ctx) ==
  LET q1 == StatementResult(ClassDeclarationjclcod4f_33(s, ctx), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  LET q2 == StatementResult(Assignjclcod4f_4(q1.s, ctx), Val(q1)) IN IF IsAbrupt(q2) THEN q2 ELSE
  StatementResult(Tryjclcod4f_43(q2.s, ctx), Val(q2))
Bodyjclcod4f_3(s, f, ctx, args) ==
  LET bodyCtx == [ctx EXCEPT !.var = ctx.lex] IN
  Statementsjclcod4f_44(s, bodyCtx)
CodeRecordjclcod4f_3 == [id |-> CodeBasejclcod4f + 3, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 153, 542>>, naming |-> [naming |-> "static", sfi |-> Units61, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_45(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_3, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_46(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units61, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_45(l1.s, ctx, Str(Units61))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Unaryjclcod4f_47(s, ctx) ==
  UnaryThen("!", IdentifierValue(s, ctx.lex, Units57, TRUE, <<>>))
Unaryjclcod4f_48(s, ctx) ==
  UnaryThen("!", IdentifierValue(s, ctx.lex, Units58, TRUE, <<>>))
Logicaljclcod4f_49(s, ctx) ==
  LET r == Unaryjclcod4f_47(s, ctx) IN IF IsAbrupt(r) THEN r ELSE IF ToBooleanValue(Val(r)) THEN r ELSE Unaryjclcod4f_48(r.s, ctx)
CodeRecordjclcod4f_7 == [id |-> CodeBasejclcod4f + 7, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 543, 567>>, naming |-> [naming |-> "static", sfi |-> Units62, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_50(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_7, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_51(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units62, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_50(l1.s, ctx, Str(Units62))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Codejclcod4f_1(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  Statementsjclcod4f_10(i.s, i.ctx)
Codejclcod4f_2(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  Statementsjclcod4f_19(i.s, i.ctx)
Codejclcod4f_3(s, f, ctx, args) ==
  LET r == Bodyjclcod4f_3([s EXCEPT !.frame = <<Empty>>], f, ctx, args) IN [r EXCEPT !.s.frame = s.frame]
Codejclcod4f_4(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<Units70>>, args, TRUE) IN
  Statementsjclcod4f_24(i.s, i.ctx)
Codejclcod4f_5(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  Statementsjclcod4f_27(i.s, i.ctx)
Codejclcod4f_6(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  Statementsjclcod4f_30(i.s, i.ctx)
Codejclcod4f_7(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  LET e == Logicaljclcod4f_49(i.s, i.ctx) IN IF IsAbrupt(e) THEN e ELSE Abrupt(e.s, Completion("return", Val(e), Empty))
VARIABLE heap
vars == <<heap>>
Step1(a) ==
  LET s == StepStart(a[1])
      converted == [s |-> s, args |-> <<>>]
  IN FaultActionOf(s, <<99, 104, 101, 99, 107>>, converted, {}, a, "check throws: ", ", at model.ts:6")
check == heap' \in ApplyTo(Step1, <<heap>>)
Step2(a) ==
  LET s == StepStart(a[1])
      converted == [s |-> s, args |-> <<>>]
  IN FaultActionOf(s, <<99, 104, 101, 99, 107, 83, 101, 99, 111, 110, 100, 115, 65, 112, 97, 114, 116>>, converted, {}, a, "checkSecondsApart throws: ", ", at model.ts:11")
checkSecondsApart == heap' \in ApplyTo(Step2, <<heap>>)
Step3(a) ==
  LET s == StepStart(a[1])
      converted == [s |-> s, args |-> <<>>]
  IN FaultActionOf(s, <<99, 104, 101, 99, 107, 67, 97, 108, 101, 110, 100, 97, 114, 68, 97, 121, 115>>, converted, {}, a, "checkCalendarDays throws: ", ", at model.ts:16")
checkCalendarDays == heap' \in ApplyTo(Step3, <<heap>>)
Check4(a) ==
  LET converted == [s |-> StepStart(a[1]), args |-> <<>>]
  IN HoldsOf(converted.s, <<104, 111, 108, 100, 115>>, converted.args)
holds == ApplyTo(Check4, <<heap>>)
InitialSet == ApplyTo(InitialStates, InitialState)
Init == heap \in InitialSet
Next == \/ check
        \/ checkSecondsApart
        \/ checkCalendarDays
Spec == /\ Init
        /\ [][Next]_vars
====