---- MODULE ProgramCode ----
EXTENDS ESRuntime, ESCanonical
CodeBasejclcod4f == 8
Units17 == StringUnits("a")
Units19 == StringUnits("b")
Units59 == StringUnits("l")
Units61 == StringUnits("s")
Units175 == StringUnits("h")
Units184 == StringUnits("mode")
Units200 == StringUnits("convertOkhslToOklab")
Units222 == StringUnits("tested")
Units223 == StringUnits("result")
Units224 == StringUnits("expected")
Units225 == StringUnits("saturatedBlack")
Units226 == StringUnits("neutralBlack")
Units227 == StringUnits("blackCoordinates")
Declarejclcod4f_2(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units222, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, False)) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Declarejclcod4f_3(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units223, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, Str(<<>>))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Declarejclcod4f_4(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units224, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, Str(<<>>))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Assignjclcod4f_5(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units222, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Ok(t.s, True))
Units228 == StringUnits("okhsl")
Objectjclcod4f_6(s, ctx) ==
  LET o == OrdinaryObjectCreate(s, Intrinsic(s, "ObjectPrototype")) IN
  LET p1 == CreateDataThen(Val(o), Str(Units184), Ok(o.s, Str(Units228))) IN IF IsAbrupt(p1) THEN p1 ELSE
  LET p2 == CreateDataThen(Val(o), Str(Units175), Ok(p1.s, Num([k |-> "int", neg |-> FALSE, i |-> 0, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(p2) THEN p2 ELSE
  LET p3 == CreateDataThen(Val(o), Str(Units61), Ok(p2.s, Num([k |-> "int", neg |-> FALSE, i |-> 1, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(p3) THEN p3 ELSE
  LET p4 == CreateDataThen(Val(o), Str(Units59), Ok(p3.s, Num([k |-> "int", neg |-> FALSE, i |-> 0, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(p4) THEN p4 ELSE
  Ok(p4.s, Val(o))
Argumentsjclcod4f_7(s, ctx) ==
  LET a1 == Objectjclcod4f_6(s, ctx) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units229 == <<4588, 55407, 9, 13>>
Calljclcod4f_8(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units200, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units229, Val(c), Undefined, Argumentsjclcod4f_7(c.s, ctx), Units200)
Units230 == StringUnits("c")
Declarejclcod4f_9(s, ctx) ==
  LET l1 == Ok(s, LocalReference(1, TRUE, Units230, TRUE)) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), GetValueThen(Calljclcod4f_8(l1.s, ctx))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
MemberValuejclcod4f_10(s, ctx, pos) ==
  LET r == LocalValue(s, 1, Units230) IN IF IsAbrupt(r) THEN r ELSE PropertyValue(r.s, Val(r), Str(Units17), pos)
Units231 == <<4588, 55407, 10, 21>>
Argumentsjclcod4f_11(s, ctx) ==
  LET a1 == MemberValuejclcod4f_10(s, ctx, Units231) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units232 == StringUnits("String")
Units233 == <<4588, 55407, 10, 12>>
Calljclcod4f_12(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units232, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units233, Val(c), Undefined, Argumentsjclcod4f_11(c.s, ctx), Units232)
Units234 == StringUnits(",")
Binaryjclcod4f_13(s, ctx) ==
  LET r == GetValueThen(Calljclcod4f_12(s, ctx)) IN IF IsAbrupt(r) THEN r ELSE BinaryRightThen(Val(r), "+", Ok(r.s, Str(Units234)))
MemberValuejclcod4f_14(s, ctx, pos) ==
  LET r == LocalValue(s, 1, Units230) IN IF IsAbrupt(r) THEN r ELSE PropertyValue(r.s, Val(r), Str(Units19), pos)
Units235 == <<4588, 55407, 10, 41>>
Argumentsjclcod4f_15(s, ctx) ==
  LET a1 == MemberValuejclcod4f_14(s, ctx, Units235) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units236 == <<4588, 55407, 10, 32>>
Calljclcod4f_16(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units232, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units236, Val(c), Undefined, Argumentsjclcod4f_15(c.s, ctx), Units232)
Binaryjclcod4f_17(s, ctx) ==
  LET r == Binaryjclcod4f_13(s, ctx) IN IF IsAbrupt(r) THEN r ELSE BinaryRightThen(Val(r), "+", GetValueThen(Calljclcod4f_16(r.s, ctx)))
Assignjclcod4f_18(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units223, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Binaryjclcod4f_17(t.s, ctx))
Assignjclcod4f_19(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units224, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Ok(t.s, Str(<<48, 44, 48>>)))
Statementsjclcod4f_20(s, ctx) ==
  LET q1 == StatementResult(Assignjclcod4f_5(s, ctx), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  LET q2 == StatementResult(Declarejclcod4f_9(q1.s, ctx), Val(q1)) IN IF IsAbrupt(q2) THEN q2 ELSE
  LET q3 == StatementResult(Assignjclcod4f_18(q2.s, ctx), Val(q2)) IN IF IsAbrupt(q3) THEN q3 ELSE
  StatementResult(Assignjclcod4f_19(q3.s, ctx), Val(q3))
Bodyjclcod4f_1(s, f, ctx, args) ==
  LET bodyCtx == [ctx EXCEPT !.var = ctx.lex] IN
  Statementsjclcod4f_20(s, bodyCtx)
CodeRecordjclcod4f_1 == [id |-> CodeBasejclcod4f + 1, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 1, 160>>, naming |-> [naming |-> "static", sfi |-> Units225, inferred |-> Empty], bare |-> TRUE]
Arrowjclcod4f_21(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_1, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_22(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units225, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_21(l1.s, ctx, Str(Units225))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Objectjclcod4f_24(s, ctx) ==
  LET o == OrdinaryObjectCreate(s, Intrinsic(s, "ObjectPrototype")) IN
  LET p1 == CreateDataThen(Val(o), Str(Units184), Ok(o.s, Str(Units228))) IN IF IsAbrupt(p1) THEN p1 ELSE
  LET p2 == CreateDataThen(Val(o), Str(Units175), Ok(p1.s, Num([k |-> "int", neg |-> FALSE, i |-> 0, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(p2) THEN p2 ELSE
  LET p3 == CreateDataThen(Val(o), Str(Units61), Ok(p2.s, Num([k |-> "int", neg |-> FALSE, i |-> 0, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(p3) THEN p3 ELSE
  LET p4 == CreateDataThen(Val(o), Str(Units59), Ok(p3.s, Num([k |-> "int", neg |-> FALSE, i |-> 0, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(p4) THEN p4 ELSE
  Ok(p4.s, Val(o))
Argumentsjclcod4f_25(s, ctx) ==
  LET a1 == Objectjclcod4f_24(s, ctx) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units237 == <<4588, 55407, 16, 13>>
Calljclcod4f_26(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units200, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units237, Val(c), Undefined, Argumentsjclcod4f_25(c.s, ctx), Units200)
Declarejclcod4f_27(s, ctx) ==
  LET l1 == Ok(s, LocalReference(1, TRUE, Units230, TRUE)) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), GetValueThen(Calljclcod4f_26(l1.s, ctx))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Units238 == <<4588, 55407, 17, 21>>
Argumentsjclcod4f_29(s, ctx) ==
  LET a1 == MemberValuejclcod4f_10(s, ctx, Units238) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units239 == <<4588, 55407, 17, 12>>
Calljclcod4f_30(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units232, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units239, Val(c), Undefined, Argumentsjclcod4f_29(c.s, ctx), Units232)
Binaryjclcod4f_31(s, ctx) ==
  LET r == GetValueThen(Calljclcod4f_30(s, ctx)) IN IF IsAbrupt(r) THEN r ELSE BinaryRightThen(Val(r), "+", Ok(r.s, Str(Units234)))
Units240 == <<4588, 55407, 17, 41>>
Argumentsjclcod4f_33(s, ctx) ==
  LET a1 == MemberValuejclcod4f_14(s, ctx, Units240) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units241 == <<4588, 55407, 17, 32>>
Calljclcod4f_34(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units232, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units241, Val(c), Undefined, Argumentsjclcod4f_33(c.s, ctx), Units232)
Binaryjclcod4f_35(s, ctx) ==
  LET r == Binaryjclcod4f_31(s, ctx) IN IF IsAbrupt(r) THEN r ELSE BinaryRightThen(Val(r), "+", GetValueThen(Calljclcod4f_34(r.s, ctx)))
Assignjclcod4f_36(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units223, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Binaryjclcod4f_35(t.s, ctx))
Statementsjclcod4f_38(s, ctx) ==
  LET q1 == StatementResult(Assignjclcod4f_5(s, ctx), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  LET q2 == StatementResult(Declarejclcod4f_27(q1.s, ctx), Val(q1)) IN IF IsAbrupt(q2) THEN q2 ELSE
  LET q3 == StatementResult(Assignjclcod4f_36(q2.s, ctx), Val(q2)) IN IF IsAbrupt(q3) THEN q3 ELSE
  StatementResult(Assignjclcod4f_19(q3.s, ctx), Val(q3))
Bodyjclcod4f_2(s, f, ctx, args) ==
  LET bodyCtx == [ctx EXCEPT !.var = ctx.lex] IN
  Statementsjclcod4f_38(s, bodyCtx)
CodeRecordjclcod4f_2 == [id |-> CodeBasejclcod4f + 2, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 161, 320>>, naming |-> [naming |-> "static", sfi |-> Units226, inferred |-> Empty], bare |-> TRUE]
Arrowjclcod4f_39(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_2, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_40(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units226, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_39(l1.s, ctx, Str(Units226))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Unaryjclcod4f_41(s, ctx) ==
  UnaryThen("!", IdentifierValue(s, ctx.lex, Units222, TRUE, <<>>))
Binaryjclcod4f_42(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units223, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE EqualityRightThen(Val(r), "===", IdentifierValue(r.s, ctx.lex, Units224, TRUE, <<>>))
Logicaljclcod4f_43(s, ctx) ==
  LET r == Unaryjclcod4f_41(s, ctx) IN IF IsAbrupt(r) THEN r ELSE IF ToBooleanValue(Val(r)) THEN r ELSE Binaryjclcod4f_42(r.s, ctx)
CodeRecordjclcod4f_3 == [id |-> CodeBasejclcod4f + 3, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 321, 356>>, naming |-> [naming |-> "static", sfi |-> Units227, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_44(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_3, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_45(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units227, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_44(l1.s, ctx, Str(Units227))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Codejclcod4f_1(s, f, ctx, args) ==
  LET r == Bodyjclcod4f_1([s EXCEPT !.frame = <<Empty>>], f, ctx, args) IN [r EXCEPT !.s.frame = s.frame]
Codejclcod4f_2(s, f, ctx, args) ==
  LET r == Bodyjclcod4f_2([s EXCEPT !.frame = <<Empty>>], f, ctx, args) IN [r EXCEPT !.s.frame = s.frame]
Codejclcod4f_3(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  LET e == Logicaljclcod4f_43(i.s, i.ctx) IN IF IsAbrupt(e) THEN e ELSE Abrupt(e.s, Completion("return", Val(e), Empty))
VARIABLE heap
vars == <<heap>>
Step1(a) ==
  LET s == StepStart(a[1])
      converted == [s |-> s, args |-> <<>>]
  IN FaultActionOf(s, <<115, 97, 116, 117, 114, 97, 116, 101, 100, 66, 108, 97, 99, 107>>, converted, {})
saturatedBlack == heap' \in ApplyTo(Step1, <<heap>>)
Step2(a) ==
  LET s == StepStart(a[1])
      converted == [s |-> s, args |-> <<>>]
  IN FaultActionOf(s, <<110, 101, 117, 116, 114, 97, 108, 66, 108, 97, 99, 107>>, converted, {})
neutralBlack == heap' \in ApplyTo(Step2, <<heap>>)
Check3(a) ==
  LET converted == [s |-> StepStart(a[1]), args |-> <<>>]
  IN HoldsOf(converted.s, <<98, 108, 97, 99, 107, 67, 111, 111, 114, 100, 105, 110, 97, 116, 101, 115>>, converted.args)
blackCoordinates == ApplyTo(Check3, <<heap>>)
InitialSet == ApplyTo(InitialStates, InitialState)
Init == heap \in InitialSet
Next == \/ saturatedBlack
        \/ neutralBlack
Spec == /\ Init
        /\ [][Next]_vars
====