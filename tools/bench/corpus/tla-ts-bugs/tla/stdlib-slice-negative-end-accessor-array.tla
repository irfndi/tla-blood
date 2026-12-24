---- MODULE ProgramCode ----
EXTENDS ESRuntime, ESCanonical
CodeBasejclcod4f == 1155
Units5 == StringUnits("0")
Units35 == StringUnits("x")
Units330 == StringUnits("1")
Units340 == StringUnits("slice")
Units614 == StringUnits("2")
Units615 == StringUnits("3")
Unarywl41hvfx_260(s, ctx) ==
  UnaryThen("-", Ok(s, Num([k |-> "int", neg |-> FALSE, i |-> 1, m |-> <<>>, e |-> 0])))
MemberValuebxyr6vpn_6(s, ctx, pos) ==
  LET r == LocalValue(s, 1, Units35) IN IF IsAbrupt(r) THEN r ELSE PropertyValue(r.s, Val(r), Str(Units10), pos)
Units3991 == StringUnits("toAccessorArray")
Units7370 == StringUnits("tested")
Units7371 == StringUnits("result")
Units7372 == StringUnits("expected")
Units7373 == StringUnits("relativeEnd")
Units7374 == StringUnits("absoluteEnd")
Units7375 == StringUnits("keepsInterior")
Declarejclcod4f_2(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units7370, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, False)) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Declarejclcod4f_3(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units7371, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, Str(<<>>))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Declarejclcod4f_4(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units7372, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, Str(<<>>))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Arrayjclcod4f_5(s, ctx) ==
  LET a == ArrayCreate(s, 0, Intrinsic(s, "ArrayPrototype")) IN
  ArrayLiteralThen(Val(a), LET e1 == ArrayElementResult(Val(a), Str(Units5), Ok(a.s, Num([k |-> "int", neg |-> FALSE, i |-> 1, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(e1) THEN e1 ELSE
  LET e2 == ArrayElementResult(Val(a), Str(Units330), Ok(e1.s, Num([k |-> "int", neg |-> FALSE, i |-> 2, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(e2) THEN e2 ELSE
  LET e3 == ArrayElementResult(Val(a), Str(Units614), Ok(e2.s, Num([k |-> "int", neg |-> FALSE, i |-> 3, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(e3) THEN e3 ELSE
  LET e4 == ArrayElementResult(Val(a), Str(Units615), Ok(e3.s, Num([k |-> "int", neg |-> FALSE, i |-> 4, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(e4) THEN e4 ELSE
  Ok(e4.s, 4))
Argumentsjclcod4f_6(s, ctx) ==
  LET a1 == Arrayjclcod4f_5(s, ctx) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units7376 == <<4588, 55407, 9, 13>>
Calljclcod4f_7(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units3991, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units7376, Val(c), Undefined, Argumentsjclcod4f_6(c.s, ctx), Units3991)
Declarejclcod4f_8(s, ctx) ==
  LET l1 == Ok(s, LocalReference(1, TRUE, Units35, TRUE)) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), GetValueThen(Calljclcod4f_7(l1.s, ctx))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Assignjclcod4f_9(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units7370, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Ok(t.s, True))
Argumentsjclcod4f_11(s, ctx) ==
  LET a1 == LocalValue(s, 1, Units35) IN IF IsAbrupt(a1) THEN a1 ELSE
  LET a3 == Unarywl41hvfx_260(a1.s, ctx) IN IF IsAbrupt(a3) THEN a3 ELSE
  Ok(a3.s, <<Val(a1), Num([k |-> "int", neg |-> FALSE, i |-> 1, m |-> <<>>, e |-> 0]), Val(a3)>>)
Units7377 == <<4588, 55407, 11, 27>>
Calljclcod4f_12(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units340, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units7377, Val(c), Undefined, Argumentsjclcod4f_11(c.s, ctx), Units340)
Argumentsjclcod4f_13(s, ctx) ==
  LET a1 == GetValueThen(Calljclcod4f_12(s, ctx)) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units7378 == StringUnits("JSON")
Units7379 == StringUnits("stringify")
Memberjclcod4f_14(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units7378, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units7379), TRUE, Empty))
Units7380 == <<4588, 55407, 11, 17>>
Units7381 == StringUnits("JSON.stringify")
Calljclcod4f_15(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_14(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units7380, Val(c).f, Val(c).this, Argumentsjclcod4f_13(c.s, ctx), Units7381)
Assignjclcod4f_16(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units7371, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), GetValueThen(Calljclcod4f_15(t.s, ctx)))
Units7382 == StringUnits("[2,3]")
Assignjclcod4f_17(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units7372, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Ok(t.s, Str(Units7382)))
Statementsjclcod4f_18(s, ctx) ==
  LET q1 == StatementResult(Declarejclcod4f_8(s, ctx), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  LET q2 == StatementResult(Assignjclcod4f_9(q1.s, ctx), Val(q1)) IN IF IsAbrupt(q2) THEN q2 ELSE
  LET q3 == StatementResult(Assignjclcod4f_16(q2.s, ctx), Val(q2)) IN IF IsAbrupt(q3) THEN q3 ELSE
  StatementResult(Assignjclcod4f_17(q3.s, ctx), Val(q3))
Bodyjclcod4f_1(s, f, ctx, args) ==
  LET bodyCtx == [ctx EXCEPT !.var = ctx.lex] IN
  Statementsjclcod4f_18(s, bodyCtx)
CodeRecordjclcod4f_1 == [id |-> CodeBasejclcod4f + 1, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 1, 135>>, naming |-> [naming |-> "static", sfi |-> Units7373, inferred |-> Empty], bare |-> TRUE]
Arrowjclcod4f_19(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_1, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_20(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units7373, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_19(l1.s, ctx, Str(Units7373))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Units7383 == <<4588, 55407, 16, 13>>
Calljclcod4f_23(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units3991, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units7383, Val(c), Undefined, Argumentsjclcod4f_6(c.s, ctx), Units3991)
Declarejclcod4f_24(s, ctx) ==
  LET l1 == Ok(s, LocalReference(1, TRUE, Units35, TRUE)) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), GetValueThen(Calljclcod4f_23(l1.s, ctx))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Units7384 == <<4588, 55407, 18, 41>>
Binaryjclcod4f_27(s, ctx) ==
  LET r == MemberValuebxyr6vpn_6(s, ctx, Units7384) IN IF IsAbrupt(r) THEN r ELSE BinaryRightThen(Val(r), "-", Ok(r.s, Num([k |-> "int", neg |-> FALSE, i |-> 1, m |-> <<>>, e |-> 0])))
Argumentsjclcod4f_28(s, ctx) ==
  LET a1 == LocalValue(s, 1, Units35) IN IF IsAbrupt(a1) THEN a1 ELSE
  LET a3 == Binaryjclcod4f_27(a1.s, ctx) IN IF IsAbrupt(a3) THEN a3 ELSE
  Ok(a3.s, <<Val(a1), Num([k |-> "int", neg |-> FALSE, i |-> 1, m |-> <<>>, e |-> 0]), Val(a3)>>)
Units7385 == <<4588, 55407, 18, 27>>
Calljclcod4f_29(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units340, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units7385, Val(c), Undefined, Argumentsjclcod4f_28(c.s, ctx), Units340)
Argumentsjclcod4f_30(s, ctx) ==
  LET a1 == GetValueThen(Calljclcod4f_29(s, ctx)) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units7386 == <<4588, 55407, 18, 17>>
Calljclcod4f_32(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_14(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units7386, Val(c).f, Val(c).this, Argumentsjclcod4f_30(c.s, ctx), Units7381)
Assignjclcod4f_33(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units7371, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), GetValueThen(Calljclcod4f_32(t.s, ctx)))
Statementsjclcod4f_35(s, ctx) ==
  LET q1 == StatementResult(Declarejclcod4f_24(s, ctx), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  LET q2 == StatementResult(Assignjclcod4f_9(q1.s, ctx), Val(q1)) IN IF IsAbrupt(q2) THEN q2 ELSE
  LET q3 == StatementResult(Assignjclcod4f_33(q2.s, ctx), Val(q2)) IN IF IsAbrupt(q3) THEN q3 ELSE
  StatementResult(Assignjclcod4f_17(q3.s, ctx), Val(q3))
Bodyjclcod4f_2(s, f, ctx, args) ==
  LET bodyCtx == [ctx EXCEPT !.var = ctx.lex] IN
  Statementsjclcod4f_35(s, bodyCtx)
CodeRecordjclcod4f_2 == [id |-> CodeBasejclcod4f + 2, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 136, 280>>, naming |-> [naming |-> "static", sfi |-> Units7374, inferred |-> Empty], bare |-> TRUE]
Arrowjclcod4f_36(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_2, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_37(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units7374, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_36(l1.s, ctx, Str(Units7374))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Unaryjclcod4f_38(s, ctx) ==
  UnaryThen("!", IdentifierValue(s, ctx.lex, Units7370, TRUE, <<>>))
Binaryjclcod4f_39(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units7371, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE EqualityRightThen(Val(r), "===", IdentifierValue(r.s, ctx.lex, Units7372, TRUE, <<>>))
Logicaljclcod4f_40(s, ctx) ==
  LET r == Unaryjclcod4f_38(s, ctx) IN IF IsAbrupt(r) THEN r ELSE IF ToBooleanValue(Val(r)) THEN r ELSE Binaryjclcod4f_39(r.s, ctx)
CodeRecordjclcod4f_3 == [id |-> CodeBasejclcod4f + 3, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 281, 316>>, naming |-> [naming |-> "static", sfi |-> Units7375, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_41(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_3, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_42(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units7375, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_41(l1.s, ctx, Str(Units7375))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Codejclcod4f_1(s, f, ctx, args) ==
  LET r == Bodyjclcod4f_1([s EXCEPT !.frame = <<Empty>>], f, ctx, args) IN [r EXCEPT !.s.frame = s.frame]
Codejclcod4f_2(s, f, ctx, args) ==
  LET r == Bodyjclcod4f_2([s EXCEPT !.frame = <<Empty>>], f, ctx, args) IN [r EXCEPT !.s.frame = s.frame]
Codejclcod4f_3(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  LET e == Logicaljclcod4f_40(i.s, i.ctx) IN IF IsAbrupt(e) THEN e ELSE Abrupt(e.s, Completion("return", Val(e), Empty))
VARIABLE heap
vars == <<heap>>
Step1(a) ==
  LET s == StepStart(a[1])
      converted == [s |-> s, args |-> <<>>]
  IN FaultActionOf(s, <<114, 101, 108, 97, 116, 105, 118, 101, 69, 110, 100>>, converted, {})
relativeEnd == heap' \in ApplyTo(Step1, <<heap>>)
Step2(a) ==
  LET s == StepStart(a[1])
      converted == [s |-> s, args |-> <<>>]
  IN FaultActionOf(s, <<97, 98, 115, 111, 108, 117, 116, 101, 69, 110, 100>>, converted, {})
absoluteEnd == heap' \in ApplyTo(Step2, <<heap>>)
Check3(a) ==
  LET converted == [s |-> StepStart(a[1]), args |-> <<>>]
  IN HoldsOf(converted.s, <<107, 101, 101, 112, 115, 73, 110, 116, 101, 114, 105, 111, 114>>, converted.args)
keepsInterior == ApplyTo(Check3, <<heap>>)
InitialSet == ApplyTo(InitialStates, InitialState)
Init == heap \in InitialSet
Next == \/ relativeEnd
        \/ absoluteEnd
Spec == /\ Init
        /\ [][Next]_vars
====