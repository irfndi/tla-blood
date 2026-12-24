---- MODULE ProgramCode ----
EXTENDS ESRuntime, ESCanonical
CodeBasejclcod4f == 7
Units8 == StringUnits("map")
Units13 == StringUnits("key")
Units16 == StringUnits("length")
Units47 == StringUnits("groupBy")
Units58 == StringUnits("tested")
Units59 == StringUnits("result")
Units60 == StringUnits("expected")
Units61 == StringUnits("countImmediately")
Units62 == StringUnits("collectFirst")
Units63 == StringUnits("everyDepotCounted")
Declarejclcod4f_2(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units58, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, False)) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Declarejclcod4f_3(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units59, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, Str(<<>>))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Declarejclcod4f_4(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units60, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, Str(<<>>))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Assignjclcod4f_5(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units58, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Ok(t.s, True))
Units64 == StringUnits("A")
Arrayjclcod4f_6(s, ctx) ==
  LET a == ArrayCreate(s, 0, Intrinsic(s, "ArrayPrototype")) IN
  ArrayLiteralThen(Val(a), LET e1 == ArrayElementResult(Val(a), Str(<<48>>), Ok(a.s, Str(Units64))) IN IF IsAbrupt(e1) THEN e1 ELSE
  LET e2 == ArrayElementResult(Val(a), Str(<<49>>), Ok(e1.s, Str(<<66>>))) IN IF IsAbrupt(e2) THEN e2 ELSE
  LET e3 == ArrayElementResult(Val(a), Str(<<50>>), Ok(e2.s, Str(Units64))) IN IF IsAbrupt(e3) THEN e3 ELSE
  Ok(e3.s, 3))
Argumentsjclcod4f_7(s, ctx) ==
  LET a1 == Arrayjclcod4f_6(s, ctx) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Bodyjclcod4f_2(s, f, ctx, args) ==
  LET bodyCtx == [ctx EXCEPT !.var = ctx.lex] IN
  LET e == LocalValue(s, 1, <<120>>) IN IF IsAbrupt(e) THEN e ELSE Abrupt(e.s, Completion("return", Val(e), Empty))
CodeRecordjclcod4f_2 == [id |-> CodeBasejclcod4f + 2, strict |-> TRUE, kind |-> "normal", length |-> 1, sourceText |-> <<300734575, 51, 56>>, naming |-> [naming |-> "anonymous", sfi |-> <<>>, inferred |-> <<>>], bare |-> TRUE]
Arrowjclcod4f_8(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_2, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Argumentsjclcod4f_9(s, ctx) ==
  LET a1 == Arrowjclcod4f_8(s, ctx, EmptyStr) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units65 == <<4588, 55407, 9, 18>>
Calljclcod4f_10(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units47, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units65, Val(c), Undefined, Argumentsjclcod4f_9(c.s, ctx), Units47)
Units66 == <<4588, 55407, 9, 33>>
Calljclcod4f_11(s, ctx) ==
  LET c == CalleeThen(Calljclcod4f_10(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallArgumentsAt(Units66, Val(c).f, Val(c).this, Argumentsjclcod4f_7(c.s, ctx))
Units67 == StringUnits("groups")
Declarejclcod4f_12(s, ctx) ==
  LET l1 == Ok(s, LocalReference(1, TRUE, Units67, TRUE)) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), GetValueThen(Calljclcod4f_11(l1.s, ctx))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Units68 == StringUnits("g")
MemberValuejclcod4f_13(s, ctx, pos) ==
  LET r == LocalValue(s, 1, Units68) IN IF IsAbrupt(r) THEN r ELSE PropertyValue(r.s, Val(r), Str(Units13), pos)
Argumentsjclcod4f_14(s, ctx) ==
  LET a1 == LocalValue(s, 1, Units68) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units69 == StringUnits("Array")
Units70 == StringUnits("from")
Memberjclcod4f_15(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units69, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units70), TRUE, Empty))
Units71 == <<4588, 55407, 10, 50>>
Units72 == StringUnits("Array.from")
Calljclcod4f_16(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_15(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units71, Val(c).f, Val(c).this, Argumentsjclcod4f_14(c.s, ctx), Units72)
MemberValuejclcod4f_17(s, ctx, pos) ==
  LET r == GetValueThen(Calljclcod4f_16(s, ctx)) IN IF IsAbrupt(r) THEN r ELSE PropertyValue(r.s, Val(r), Str(Units16), pos)
Units73 == <<4588, 55407, 10, 38>>
Units74 == <<4588, 55407, 10, 58>>
Binaryjclcod4f_18(s, ctx) ==
  LET r == MemberValuejclcod4f_13(s, ctx, Units73) IN IF IsAbrupt(r) THEN r ELSE BinaryRightThen(Val(r), "+", MemberValuejclcod4f_17(r.s, ctx, Units74))
Bodyjclcod4f_3(s, f, ctx, args) ==
  LET bodyCtx == [ctx EXCEPT !.var = ctx.lex] IN
  LET e == Binaryjclcod4f_18(s, bodyCtx) IN IF IsAbrupt(e) THEN e ELSE Abrupt(e.s, Completion("return", Val(e), Empty))
CodeRecordjclcod4f_3 == [id |-> CodeBasejclcod4f + 3, strict |-> TRUE, kind |-> "normal", length |-> 1, sourceText |-> <<300734575, 107, 139>>, naming |-> [naming |-> "anonymous", sfi |-> <<>>, inferred |-> <<>>], bare |-> TRUE]
Arrowjclcod4f_19(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_3, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Argumentsjclcod4f_20(s, ctx) ==
  LET a1 == LocalValue(s, 1, Units67) IN IF IsAbrupt(a1) THEN a1 ELSE
  LET a2 == Arrowjclcod4f_19(a1.s, ctx, EmptyStr) IN IF IsAbrupt(a2) THEN a2 ELSE
  Ok(a2.s, <<Val(a1), Val(a2)>>)
Units75 == <<4588, 55407, 10, 18>>
Calljclcod4f_22(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_15(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units75, Val(c).f, Val(c).this, Argumentsjclcod4f_20(c.s, ctx), Units72)
Units76 == StringUnits("join")
Memberjclcod4f_23(s, ctx) ==
  LET r == GetValueThen(Calljclcod4f_22(s, ctx)) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units76), TRUE, Empty))
Units77 == <<4588, 55407, 10, 66>>
Units78 == StringUnits(",")
Calljclcod4f_24(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_23(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallArgumentsAt(Units77, Val(c).f, Val(c).this, Ok(c.s, <<Str(Units78)>>))
Assignjclcod4f_25(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units59, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), GetValueThen(Calljclcod4f_24(t.s, ctx)))
Units79 == StringUnits("A2,B1")
Assignjclcod4f_26(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units60, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Ok(t.s, Str(Units79)))
Statementsjclcod4f_27(s, ctx) ==
  LET q1 == StatementResult(Assignjclcod4f_5(s, ctx), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  LET q2 == StatementResult(Declarejclcod4f_12(q1.s, ctx), Val(q1)) IN IF IsAbrupt(q2) THEN q2 ELSE
  LET q3 == StatementResult(Assignjclcod4f_25(q2.s, ctx), Val(q2)) IN IF IsAbrupt(q3) THEN q3 ELSE
  StatementResult(Assignjclcod4f_26(q3.s, ctx), Val(q3))
Bodyjclcod4f_1(s, f, ctx, args) ==
  LET bodyCtx == [ctx EXCEPT !.var = ctx.lex] IN
  Statementsjclcod4f_27(s, bodyCtx)
CodeRecordjclcod4f_1 == [id |-> CodeBasejclcod4f + 1, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 1, 175>>, naming |-> [naming |-> "static", sfi |-> Units61, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_28(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_1, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_29(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units61, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_28(l1.s, ctx, Str(Units61))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
CodeRecordjclcod4f_5 == [id |-> CodeBasejclcod4f + 5, strict |-> TRUE, kind |-> "normal", length |-> 1, sourceText |-> <<300734575, 226, 231>>, naming |-> [naming |-> "anonymous", sfi |-> <<>>, inferred |-> <<>>], bare |-> TRUE]
Arrowjclcod4f_33(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_5, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Argumentsjclcod4f_34(s, ctx) ==
  LET a1 == Arrowjclcod4f_33(s, ctx, EmptyStr) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units80 == <<4588, 55407, 16, 18>>
Calljclcod4f_35(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units47, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units80, Val(c), Undefined, Argumentsjclcod4f_34(c.s, ctx), Units47)
Units81 == <<4588, 55407, 16, 33>>
Calljclcod4f_36(s, ctx) ==
  LET c == CalleeThen(Calljclcod4f_35(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallArgumentsAt(Units81, Val(c).f, Val(c).this, Argumentsjclcod4f_7(c.s, ctx))
Declarejclcod4f_37(s, ctx) ==
  LET l1 == Ok(s, LocalReference(1, TRUE, Units67, TRUE)) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), GetValueThen(Calljclcod4f_36(l1.s, ctx))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Units82 == <<4588, 55407, 17, 54>>
Calljclcod4f_41(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_15(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units82, Val(c).f, Val(c).this, Argumentsjclcod4f_14(c.s, ctx), Units72)
MemberValuejclcod4f_42(s, ctx, pos) ==
  LET r == GetValueThen(Calljclcod4f_41(s, ctx)) IN IF IsAbrupt(r) THEN r ELSE PropertyValue(r.s, Val(r), Str(Units16), pos)
Units83 == <<4588, 55407, 17, 42>>
Units84 == <<4588, 55407, 17, 62>>
Binaryjclcod4f_43(s, ctx) ==
  LET r == MemberValuejclcod4f_13(s, ctx, Units83) IN IF IsAbrupt(r) THEN r ELSE BinaryRightThen(Val(r), "+", MemberValuejclcod4f_42(r.s, ctx, Units84))
Bodyjclcod4f_6(s, f, ctx, args) ==
  LET bodyCtx == [ctx EXCEPT !.var = ctx.lex] IN
  LET e == Binaryjclcod4f_43(s, bodyCtx) IN IF IsAbrupt(e) THEN e ELSE Abrupt(e.s, Completion("return", Val(e), Empty))
CodeRecordjclcod4f_6 == [id |-> CodeBasejclcod4f + 6, strict |-> TRUE, kind |-> "normal", length |-> 1, sourceText |-> <<300734575, 286, 318>>, naming |-> [naming |-> "anonymous", sfi |-> <<>>, inferred |-> <<>>], bare |-> TRUE]
Arrowjclcod4f_44(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_6, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Argumentsjclcod4f_45(s, ctx) ==
  LET a1 == Arrowjclcod4f_44(s, ctx, EmptyStr) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Argumentsjclcod4f_46(s, ctx) ==
  LET a1 == LocalValue(s, 1, Units67) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units85 == <<4588, 55407, 17, 18>>
Calljclcod4f_48(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_15(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units85, Val(c).f, Val(c).this, Argumentsjclcod4f_46(c.s, ctx), Units72)
Memberjclcod4f_49(s, ctx) ==
  LET r == GetValueThen(Calljclcod4f_48(s, ctx)) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units8), TRUE, Empty))
Units86 == <<4588, 55407, 17, 31>>
Calljclcod4f_50(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_49(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallArgumentsAt(Units86, Val(c).f, Val(c).this, Argumentsjclcod4f_45(c.s, ctx))
Memberjclcod4f_51(s, ctx) ==
  LET r == GetValueThen(Calljclcod4f_50(s, ctx)) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units76), TRUE, Empty))
Units87 == <<4588, 55407, 17, 70>>
Calljclcod4f_52(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_51(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallArgumentsAt(Units87, Val(c).f, Val(c).this, Ok(c.s, <<Str(Units78)>>))
Assignjclcod4f_53(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units59, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), GetValueThen(Calljclcod4f_52(t.s, ctx)))
Statementsjclcod4f_55(s, ctx) ==
  LET q1 == StatementResult(Assignjclcod4f_5(s, ctx), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  LET q2 == StatementResult(Declarejclcod4f_37(q1.s, ctx), Val(q1)) IN IF IsAbrupt(q2) THEN q2 ELSE
  LET q3 == StatementResult(Assignjclcod4f_53(q2.s, ctx), Val(q2)) IN IF IsAbrupt(q3) THEN q3 ELSE
  StatementResult(Assignjclcod4f_26(q3.s, ctx), Val(q3))
Bodyjclcod4f_4(s, f, ctx, args) ==
  LET bodyCtx == [ctx EXCEPT !.var = ctx.lex] IN
  Statementsjclcod4f_55(s, bodyCtx)
CodeRecordjclcod4f_4 == [id |-> CodeBasejclcod4f + 4, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 176, 354>>, naming |-> [naming |-> "static", sfi |-> Units62, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_56(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_4, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_57(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units62, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_56(l1.s, ctx, Str(Units62))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Unaryjclcod4f_58(s, ctx) ==
  UnaryThen("!", IdentifierValue(s, ctx.lex, Units58, TRUE, <<>>))
Binaryjclcod4f_59(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units59, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE EqualityRightThen(Val(r), "===", IdentifierValue(r.s, ctx.lex, Units60, TRUE, <<>>))
Logicaljclcod4f_60(s, ctx) ==
  LET r == Unaryjclcod4f_58(s, ctx) IN IF IsAbrupt(r) THEN r ELSE IF ToBooleanValue(Val(r)) THEN r ELSE Binaryjclcod4f_59(r.s, ctx)
CodeRecordjclcod4f_7 == [id |-> CodeBasejclcod4f + 7, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 355, 390>>, naming |-> [naming |-> "static", sfi |-> Units63, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_61(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_7, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_62(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units63, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_61(l1.s, ctx, Str(Units63))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Codejclcod4f_1(s, f, ctx, args) ==
  LET r == Bodyjclcod4f_1([s EXCEPT !.frame = <<Empty>>], f, ctx, args) IN [r EXCEPT !.s.frame = s.frame]
Codejclcod4f_2(s, f, ctx, args) ==
  LET r == Bodyjclcod4f_2([s EXCEPT !.frame = <<Arg(args, 1)>>], f, ctx, args) IN [r EXCEPT !.s.frame = s.frame]
Codejclcod4f_3(s, f, ctx, args) ==
  LET r == Bodyjclcod4f_3([s EXCEPT !.frame = <<Arg(args, 1)>>], f, ctx, args) IN [r EXCEPT !.s.frame = s.frame]
Codejclcod4f_4(s, f, ctx, args) ==
  LET r == Bodyjclcod4f_4([s EXCEPT !.frame = <<Empty>>], f, ctx, args) IN [r EXCEPT !.s.frame = s.frame]
Codejclcod4f_6(s, f, ctx, args) ==
  LET r == Bodyjclcod4f_6([s EXCEPT !.frame = <<Arg(args, 1)>>], f, ctx, args) IN [r EXCEPT !.s.frame = s.frame]
Codejclcod4f_7(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  LET e == Logicaljclcod4f_60(i.s, i.ctx) IN IF IsAbrupt(e) THEN e ELSE Abrupt(e.s, Completion("return", Val(e), Empty))
VARIABLE heap
vars == <<heap>>
Step1(a) ==
  LET s == StepStart(a[1])
      converted == [s |-> s, args |-> <<>>]
  IN FaultActionOf(s, <<99, 111, 117, 110, 116, 73, 109, 109, 101, 100, 105, 97, 116, 101, 108, 121>>, converted, {})
countImmediately == heap' \in ApplyTo(Step1, <<heap>>)
Step2(a) ==
  LET s == StepStart(a[1])
      converted == [s |-> s, args |-> <<>>]
  IN FaultActionOf(s, <<99, 111, 108, 108, 101, 99, 116, 70, 105, 114, 115, 116>>, converted, {})
collectFirst == heap' \in ApplyTo(Step2, <<heap>>)
Check3(a) ==
  LET converted == [s |-> StepStart(a[1]), args |-> <<>>]
  IN HoldsOf(converted.s, <<101, 118, 101, 114, 121, 68, 101, 112, 111, 116, 67, 111, 117, 110, 116, 101, 100>>, converted.args)
everyDepotCounted == ApplyTo(Check3, <<heap>>)
InitialSet == ApplyTo(InitialStates, InitialState)
Init == heap \in InitialSet
Next == \/ countImmediately
        \/ collectFirst
Spec == /\ Init
        /\ [][Next]_vars
====