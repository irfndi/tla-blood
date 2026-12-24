---- MODULE ProgramCode ----
EXTENDS ESRuntime, ESCanonical
CodeBasejclcod4f == 578
Units296 == StringUnits("0")
Units297 == StringUnits("i")
Units300 == StringUnits("length")
Units603 == StringUnits("1")
Units686 == StringUnits("get")
Units688 == StringUnits("set")
Units728 == StringUnits("arr")
Units830 == StringUnits("v")
Units2255 == StringUnits(",")
Units2265 == StringUnits("join")
Units3963 == StringUnits("data")
Units4020 == StringUnits("tested")
Units4021 == StringUnits("result")
Units4022 == StringUnits("expected")
Units4023 == StringUnits("accessorColumn")
Units4024 == StringUnits("plainColumn")
Units4025 == StringUnits("includesLastSale")
Declarejclcod4f_2(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units4020, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, False)) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Declarejclcod4f_3(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units4021, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, Str(<<>>))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Declarejclcod4f_4(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units4022, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, Str(<<>>))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Assignjclcod4f_5(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units4020, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Ok(t.s, True))
Arrayjclcod4f_6(s, ctx) ==
  LET a == ArrayCreate(s, 0, Intrinsic(s, "ArrayPrototype")) IN
  ArrayLiteralThen(Val(a), LET e1 == ArrayElementResult(Val(a), Str(Units296), Ok(a.s, Num([k |-> "int", neg |-> FALSE, i |-> 0, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(e1) THEN e1 ELSE
  LET e2 == ArrayElementResult(Val(a), Str(Units603), Ok(e1.s, Num([k |-> "int", neg |-> FALSE, i |-> 1, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(e2) THEN e2 ELSE
  Ok(e2.s, 2))
MemberValuejclcod4f_7(s, ctx, pos) ==
  LET r == ResolveThisBinding(s, ctx) IN IF IsAbrupt(r) THEN r ELSE PropertyValue(r.s, Val(r), Str(Units3963), pos)
Units4026 == <<4588, 55407, 12, 34>>
Memberjclcod4f_8(s, ctx) ==
  LET r == MemberValuejclcod4f_7(s, ctx, Units4026) IN IF IsAbrupt(r) THEN r ELSE MemberKeyThen(Val(r), TRUE, LocalValue(r.s, 1, Units297))
Statementsjclcod4f_9(s, ctx) ==
  StatementResult(ReturnValueThen(GetValueThen(Memberjclcod4f_8(s, ctx))), Empty)
Bodyjclcod4f_2(s, f, ctx, args) ==
  LET bodyCtx == [ctx EXCEPT !.var = ctx.lex] IN
  Statementsjclcod4f_9(s, bodyCtx)
CodeRecordjclcod4f_2 == [id |-> CodeBasejclcod4f + 2, strict |-> TRUE, kind |-> "normal", length |-> 1, sourceText |-> <<300734575, 82, 120>>, naming |-> [naming |-> "static", sfi |-> Units686, inferred |-> Empty], bare |-> FALSE]
Elementjclcod4f_10(s, ctx, home) ==
  LET k == Ok(s, Str(Units686)) IN IF IsAbrupt(k) THEN k ELSE LET f == CodeFunctionCreate(k.s, Intrinsic(k.s, "FunctionPrototype"), CodeRecordjclcod4f_2, FALSE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(MakeMethod(f.s, f.v, home), f.v, Val(k), <<>>), [ElementRecord("method", Val(k)) EXCEPT !.value = f.v])
Units4027 == <<4588, 55407, 13, 34>>
Memberjclcod4f_12(s, ctx) ==
  LET r == MemberValuejclcod4f_7(s, ctx, Units4027) IN IF IsAbrupt(r) THEN r ELSE MemberKeyThen(Val(r), TRUE, IdentifierValue(r.s, ctx.lex, Units297, TRUE, <<>>))
Assignjclcod4f_13(s, ctx) ==
  LET t == Memberjclcod4f_12(s, ctx) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), IdentifierValue(t.s, ctx.lex, Units830, TRUE, <<>>))
Statementsjclcod4f_14(s, ctx) ==
  StatementResult(Assignjclcod4f_13(s, ctx), Empty)
CodeRecordjclcod4f_3 == [id |-> CodeBasejclcod4f + 3, strict |-> TRUE, kind |-> "normal", length |-> 1, sourceText |-> <<300734575, 127, 169>>, naming |-> [naming |-> "static", sfi |-> Units688, inferred |-> Empty], bare |-> FALSE]
Elementjclcod4f_15(s, ctx, home) ==
  LET k == Ok(s, Str(Units688)) IN IF IsAbrupt(k) THEN k ELSE LET f == CodeFunctionCreate(k.s, Intrinsic(k.s, "FunctionPrototype"), CodeRecordjclcod4f_3, FALSE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(MakeMethod(f.s, f.v, home), f.v, Val(k), <<>>), [ElementRecord("method", Val(k)) EXCEPT !.value = f.v])
Objectjclcod4f_16(s, ctx) ==
  LET o == OrdinaryObjectCreate(s, Intrinsic(s, "ObjectPrototype")) IN
  LET p1 == CreateDataThen(Val(o), Str(Units300), Ok(o.s, Num([k |-> "int", neg |-> FALSE, i |-> 2, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(p1) THEN p1 ELSE
  LET p2 == CreateDataThen(Val(o), Str(Units3963), Arrayjclcod4f_6(p1.s, ctx)) IN IF IsAbrupt(p2) THEN p2 ELSE
  LET p3 == DefineElementOn(Val(o), Elementjclcod4f_10(p2.s, ctx, Val(o)), TRUE) IN IF IsAbrupt(p3) THEN p3 ELSE
  LET p4 == DefineElementOn(Val(o), Elementjclcod4f_15(p3.s, ctx, Val(o)), TRUE) IN IF IsAbrupt(p4) THEN p4 ELSE
  Ok(p4.s, Val(o))
Units4028 == StringUnits("column")
Declarejclcod4f_17(s, ctx) ==
  LET l1 == Ok(s, LocalReference(1, TRUE, Units4028, TRUE)) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Objectjclcod4f_16(l1.s, ctx)) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
MemberValuejclcod4f_18(s, ctx, pos) ==
  LET r == LocalValue(s, 3, Units728) IN IF IsAbrupt(r) THEN r ELSE PropertyValue(r.s, Val(r), Str(Units300), pos)
Units4029 == <<4588, 55407, 15, 48>>
Binaryjclcod4f_19(s, ctx) ==
  LET r == MemberValuejclcod4f_18(s, ctx, Units4029) IN IF IsAbrupt(r) THEN r ELSE BinaryRightThen(Val(r), "-", Ok(r.s, Num([k |-> "int", neg |-> FALSE, i |-> 1, m |-> <<>>, e |-> 0])))
Binaryjclcod4f_20(s, ctx) ==
  LET r == LocalValue(s, 2, Units297) IN IF IsAbrupt(r) THEN r ELSE EqualityRightThen(Val(r), "===", Binaryjclcod4f_19(r.s, ctx))
Binaryjclcod4f_21(s, ctx) ==
  LET r == LocalValue(s, 1, Units830) IN IF IsAbrupt(r) THEN r ELSE RelationalRightThen(Val(r), ">", Ok(r.s, Num([k |-> "int", neg |-> FALSE, i |-> 0, m |-> <<>>, e |-> 0])))
Logicaljclcod4f_22(s, ctx) ==
  LET r == Binaryjclcod4f_20(s, ctx) IN IF IsAbrupt(r) THEN r ELSE IF ~ToBooleanValue(Val(r)) THEN r ELSE Binaryjclcod4f_21(r.s, ctx)
Bodyjclcod4f_4(s, f, ctx, args) ==
  LET bodyCtx == [ctx EXCEPT !.var = ctx.lex] IN
  LET e == Logicaljclcod4f_22(s, bodyCtx) IN IF IsAbrupt(e) THEN e ELSE Abrupt(e.s, Completion("return", Val(e), Empty))
CodeRecordjclcod4f_4 == [id |-> CodeBasejclcod4f + 4, strict |-> TRUE, kind |-> "normal", length |-> 3, sourceText |-> <<300734575, 199, 242>>, naming |-> [naming |-> "anonymous", sfi |-> <<>>, inferred |-> <<>>], bare |-> TRUE]
Arrowjclcod4f_23(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_4, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Argumentsjclcod4f_24(s, ctx) ==
  LET a1 == LocalValue(s, 1, Units4028) IN IF IsAbrupt(a1) THEN a1 ELSE
  LET a2 == Arrowjclcod4f_23(a1.s, ctx, EmptyStr) IN IF IsAbrupt(a2) THEN a2 ELSE
  Ok(a2.s, <<Val(a1), Val(a2)>>)
Units4030 == StringUnits("fn")
Units4031 == <<4588, 55407, 15, 12>>
Calljclcod4f_25(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units4030, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units4031, Val(c), Undefined, Argumentsjclcod4f_24(c.s, ctx), Units4030)
Memberjclcod4f_26(s, ctx) ==
  LET r == GetValueThen(Calljclcod4f_25(s, ctx)) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units2265), TRUE, Empty))
Units4032 == <<4588, 55407, 15, 69>>
Calljclcod4f_27(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_26(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallArgumentsAt(Units4032, Val(c).f, Val(c).this, Ok(c.s, <<Str(Units2255)>>))
Assignjclcod4f_28(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units4021, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), GetValueThen(Calljclcod4f_27(t.s, ctx)))
Units4033 == StringUnits("true,true")
Assignjclcod4f_29(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units4022, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Ok(t.s, Str(Units4033)))
Statementsjclcod4f_30(s, ctx) ==
  LET q1 == StatementResult(Assignjclcod4f_5(s, ctx), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  LET q2 == StatementResult(Declarejclcod4f_17(q1.s, ctx), Val(q1)) IN IF IsAbrupt(q2) THEN q2 ELSE
  LET q3 == StatementResult(Assignjclcod4f_28(q2.s, ctx), Val(q2)) IN IF IsAbrupt(q3) THEN q3 ELSE
  StatementResult(Assignjclcod4f_29(q3.s, ctx), Val(q3))
Bodyjclcod4f_1(s, f, ctx, args) ==
  LET bodyCtx == [ctx EXCEPT !.var = ctx.lex] IN
  Statementsjclcod4f_30(s, bodyCtx)
CodeRecordjclcod4f_1 == [id |-> CodeBasejclcod4f + 1, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 1, 282>>, naming |-> [naming |-> "static", sfi |-> Units4023, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_31(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_1, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_32(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units4023, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_31(l1.s, ctx, Str(Units4023))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Units4034 == <<4588, 55407, 21, 48>>
Binaryjclcod4f_36(s, ctx) ==
  LET r == MemberValuejclcod4f_18(s, ctx, Units4034) IN IF IsAbrupt(r) THEN r ELSE BinaryRightThen(Val(r), "-", Ok(r.s, Num([k |-> "int", neg |-> FALSE, i |-> 1, m |-> <<>>, e |-> 0])))
Binaryjclcod4f_37(s, ctx) ==
  LET r == LocalValue(s, 2, Units297) IN IF IsAbrupt(r) THEN r ELSE EqualityRightThen(Val(r), "===", Binaryjclcod4f_36(r.s, ctx))
Logicaljclcod4f_39(s, ctx) ==
  LET r == Binaryjclcod4f_37(s, ctx) IN IF IsAbrupt(r) THEN r ELSE IF ~ToBooleanValue(Val(r)) THEN r ELSE Binaryjclcod4f_21(r.s, ctx)
Bodyjclcod4f_6(s, f, ctx, args) ==
  LET bodyCtx == [ctx EXCEPT !.var = ctx.lex] IN
  LET e == Logicaljclcod4f_39(s, bodyCtx) IN IF IsAbrupt(e) THEN e ELSE Abrupt(e.s, Completion("return", Val(e), Empty))
CodeRecordjclcod4f_6 == [id |-> CodeBasejclcod4f + 6, strict |-> TRUE, kind |-> "normal", length |-> 3, sourceText |-> <<300734575, 330, 373>>, naming |-> [naming |-> "anonymous", sfi |-> <<>>, inferred |-> <<>>], bare |-> TRUE]
Arrowjclcod4f_40(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_6, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Argumentsjclcod4f_41(s, ctx) ==
  LET a1 == Arrayjclcod4f_6(s, ctx) IN IF IsAbrupt(a1) THEN a1 ELSE
  LET a2 == Arrowjclcod4f_40(a1.s, ctx, EmptyStr) IN IF IsAbrupt(a2) THEN a2 ELSE
  Ok(a2.s, <<Val(a1), Val(a2)>>)
Units4035 == <<4588, 55407, 21, 12>>
Calljclcod4f_42(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units4030, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units4035, Val(c), Undefined, Argumentsjclcod4f_41(c.s, ctx), Units4030)
Memberjclcod4f_43(s, ctx) ==
  LET r == GetValueThen(Calljclcod4f_42(s, ctx)) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units2265), TRUE, Empty))
Units4036 == <<4588, 55407, 21, 69>>
Calljclcod4f_44(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_43(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallArgumentsAt(Units4036, Val(c).f, Val(c).this, Ok(c.s, <<Str(Units2255)>>))
Assignjclcod4f_45(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units4021, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), GetValueThen(Calljclcod4f_44(t.s, ctx)))
Statementsjclcod4f_47(s, ctx) ==
  LET q1 == StatementResult(Assignjclcod4f_5(s, ctx), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  LET q2 == StatementResult(Assignjclcod4f_45(q1.s, ctx), Val(q1)) IN IF IsAbrupt(q2) THEN q2 ELSE
  StatementResult(Assignjclcod4f_29(q2.s, ctx), Val(q2))
CodeRecordjclcod4f_5 == [id |-> CodeBasejclcod4f + 5, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 283, 413>>, naming |-> [naming |-> "static", sfi |-> Units4024, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_48(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_5, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_49(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units4024, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_48(l1.s, ctx, Str(Units4024))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Unaryjclcod4f_50(s, ctx) ==
  UnaryThen("!", IdentifierValue(s, ctx.lex, Units4020, TRUE, <<>>))
Binaryjclcod4f_51(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units4021, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE EqualityRightThen(Val(r), "===", IdentifierValue(r.s, ctx.lex, Units4022, TRUE, <<>>))
Logicaljclcod4f_52(s, ctx) ==
  LET r == Unaryjclcod4f_50(s, ctx) IN IF IsAbrupt(r) THEN r ELSE IF ToBooleanValue(Val(r)) THEN r ELSE Binaryjclcod4f_51(r.s, ctx)
CodeRecordjclcod4f_7 == [id |-> CodeBasejclcod4f + 7, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 414, 449>>, naming |-> [naming |-> "static", sfi |-> Units4025, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_53(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_7, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_54(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units4025, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_53(l1.s, ctx, Str(Units4025))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Codejclcod4f_1(s, f, ctx, args) ==
  LET r == Bodyjclcod4f_1([s EXCEPT !.frame = <<Empty>>], f, ctx, args) IN [r EXCEPT !.s.frame = s.frame]
Codejclcod4f_2(s, f, ctx, args) ==
  LET r == Bodyjclcod4f_2([s EXCEPT !.frame = <<Arg(args, 1)>>], f, ctx, args) IN [r EXCEPT !.s.frame = s.frame]
Codejclcod4f_3(s, f, ctx, args) ==
  LET env == ctx.lex s1 == CreateBindings(s, env, <<Units830, Units297>>, TRUE, FALSE) IN
  LET b1 == InitializeBoundName(s1, [ctx EXCEPT !.lex = env], Units830, Arg(args, 1), env, TRUE) IN IF IsAbrupt(b1) THEN b1 ELSE
  LET v2 == Ok(b1.s, IF 2 <= Len(args) THEN args[2] ELSE Undefined) IN
  LET w2 == IF Val(v2) # Undefined THEN v2 ELSE Ok(v2.s, Num([k |-> "int", neg |-> FALSE, i |-> 0, m |-> <<>>, e |-> 0])) IN IF IsAbrupt(w2) THEN w2 ELSE
  LET b2 == InitializeBoundName(w2.s, [ctx EXCEPT !.lex = env], Units297, Val(w2), env, TRUE) IN IF IsAbrupt(b2) THEN b2 ELSE
  LET ve == NewDeclarativeEnvironment(b2.s, env) varEnv == ve.e s4 == CreateVarBindings(ve.s, ve.e, <<>>, env, TRUE, {Units830, Units297}) IN
  LET bodyCtx == [ctx EXCEPT !.lex = varEnv, !.var = varEnv] IN
  Statementsjclcod4f_14(s4, bodyCtx)
Codejclcod4f_4(s, f, ctx, args) ==
  LET r == Bodyjclcod4f_4([s EXCEPT !.frame = <<Arg(args, 1), Arg(args, 2), Arg(args, 3)>>], f, ctx, args) IN [r EXCEPT !.s.frame = s.frame]
Codejclcod4f_5(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  Statementsjclcod4f_47(i.s, i.ctx)
Codejclcod4f_6(s, f, ctx, args) ==
  LET r == Bodyjclcod4f_6([s EXCEPT !.frame = <<Arg(args, 1), Arg(args, 2), Arg(args, 3)>>], f, ctx, args) IN [r EXCEPT !.s.frame = s.frame]
Codejclcod4f_7(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  LET e == Logicaljclcod4f_52(i.s, i.ctx) IN IF IsAbrupt(e) THEN e ELSE Abrupt(e.s, Completion("return", Val(e), Empty))
VARIABLE heap
vars == <<heap>>
Step1(a) ==
  LET s == StepStart(a[1])
      converted == [s |-> s, args |-> <<>>]
  IN FaultActionOf(s, <<97, 99, 99, 101, 115, 115, 111, 114, 67, 111, 108, 117, 109, 110>>, converted, {}, a, "accessorColumn throws: ", ", at model.ts:7")
accessorColumn == heap' \in ApplyTo(Step1, <<heap>>)
Step2(a) ==
  LET s == StepStart(a[1])
      converted == [s |-> s, args |-> <<>>]
  IN FaultActionOf(s, <<112, 108, 97, 105, 110, 67, 111, 108, 117, 109, 110>>, converted, {}, a, "plainColumn throws: ", ", at model.ts:19")
plainColumn == heap' \in ApplyTo(Step2, <<heap>>)
Check3(a) ==
  LET converted == [s |-> StepStart(a[1]), args |-> <<>>]
  IN HoldsOf(converted.s, <<105, 110, 99, 108, 117, 100, 101, 115, 76, 97, 115, 116, 83, 97, 108, 101>>, converted.args)
includesLastSale == ApplyTo(Check3, <<heap>>)
InitialSet == ApplyTo(InitialStates, InitialState)
Init == heap \in InitialSet
Next == \/ accessorColumn
        \/ plainColumn
Spec == /\ Init
        /\ [][Next]_vars
====