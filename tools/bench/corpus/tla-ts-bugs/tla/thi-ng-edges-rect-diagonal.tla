---- MODULE ProgramCode ----
EXTENDS ESRuntime, ESCanonical
CodeBasejclcod4f == 1693
Units136 == StringUnits("0")
Units138 == StringUnits("1")
Membernve86xys_590(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units294, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units295), TRUE, Empty))
Units297 == StringUnits("JSON.stringify")
Units407 == StringUnits("rect")
Units1281 == StringUnits("edges")
Units1659 == StringUnits("__samples")
Units1918 == StringUnits("expected")
Units3027 == StringUnits("result")
Units8203 == StringUnits("tested")
Units8204 == StringUnits("preview")
Units8205 == StringUnits("plain")
Units8206 == StringUnits("rightEdge")
Declarejclcod4f_2(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units8203, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, False)) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Declarejclcod4f_3(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units3027, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, Str(<<>>))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Declarejclcod4f_4(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units1918, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, Str(<<>>))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Assignjclcod4f_5(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units8203, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Ok(t.s, True))
Arrayjclcod4f_6(s, ctx) ==
  LET a == ArrayCreate(s, 0, Intrinsic(s, "ArrayPrototype")) IN
  ArrayLiteralThen(Val(a), LET e1 == ArrayElementResult(Val(a), Str(Units136), Ok(a.s, Num([k |-> "int", neg |-> FALSE, i |-> 6, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(e1) THEN e1 ELSE
  LET e2 == ArrayElementResult(Val(a), Str(Units138), Ok(e1.s, Num([k |-> "int", neg |-> FALSE, i |-> 2, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(e2) THEN e2 ELSE
  Ok(e2.s, 2))
Objectjclcod4f_7(s, ctx) ==
  LET o == OrdinaryObjectCreate(s, Intrinsic(s, "ObjectPrototype")) IN
  LET p1 == CreateDataThen(Val(o), Str(Units1659), Ok(o.s, Num([k |-> "int", neg |-> FALSE, i |-> 4, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(p1) THEN p1 ELSE
  Ok(p1.s, Val(o))
Argumentsjclcod4f_8(s, ctx) ==
  LET a1 == Arrayjclcod4f_6(s, ctx) IN IF IsAbrupt(a1) THEN a1 ELSE
  LET a2 == Objectjclcod4f_7(a1.s, ctx) IN IF IsAbrupt(a2) THEN a2 ELSE
  Ok(a2.s, <<Val(a1), Val(a2)>>)
Units8207 == <<4588, 55407, 9, 37>>
Calljclcod4f_9(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units407, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units8207, Val(c), Undefined, Argumentsjclcod4f_8(c.s, ctx), Units407)
Argumentsjclcod4f_10(s, ctx) ==
  LET a1 == GetValueThen(Calljclcod4f_9(s, ctx)) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units8208 == <<4588, 55407, 9, 31>>
Calljclcod4f_11(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units1281, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units8208, Val(c), Undefined, Argumentsjclcod4f_10(c.s, ctx), Units1281)
Arrayjclcod4f_12(s, ctx) ==
  LET a == ArrayCreate(s, 0, Intrinsic(s, "ArrayPrototype")) IN
  ArrayLiteralThen(Val(a), LET e1 == GetValueThen(Calljclcod4f_11(a.s, ctx)) IN IF IsAbrupt(e1) THEN e1 ELSE
  LET e1i == GetIterator(e1.s, Val(e1), "sync") IN IF IsAbrupt(e1i) THEN e1i ELSE
  LET e1p == SpreadIntoArray(e1i.s, Val(a), Val(e1i), 0) IN IF IsAbrupt(e1p) THEN e1p ELSE
  Ok(e1p.s, Val(e1p)))
Memberjclcod4f_13(s, ctx) ==
  LET r == Arrayjclcod4f_12(s, ctx) IN IF IsAbrupt(r) THEN r ELSE MemberKeyThen(Val(r), TRUE, Ok(r.s, Num([k |-> "int", neg |-> FALSE, i |-> 1, m |-> <<>>, e |-> 0])))
Argumentsjclcod4f_14(s, ctx) ==
  LET a1 == GetValueThen(Memberjclcod4f_13(s, ctx)) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units8209 == <<4588, 55407, 9, 17>>
Calljclcod4f_16(s, ctx) ==
  LET c == CalleeThen(Membernve86xys_590(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units8209, Val(c).f, Val(c).this, Argumentsjclcod4f_14(c.s, ctx), Units297)
Assignjclcod4f_17(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units3027, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), GetValueThen(Calljclcod4f_16(t.s, ctx)))
Units8210 == StringUnits("[[6,0],[6,2]]")
Assignjclcod4f_18(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units1918, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Ok(t.s, Str(Units8210)))
Statementsjclcod4f_19(s, ctx) ==
  LET q1 == StatementResult(Assignjclcod4f_5(s, ctx), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  LET q2 == StatementResult(Assignjclcod4f_17(q1.s, ctx), Val(q1)) IN IF IsAbrupt(q2) THEN q2 ELSE
  StatementResult(Assignjclcod4f_18(q2.s, ctx), Val(q2))
CodeRecordjclcod4f_1 == [id |-> CodeBasejclcod4f + 1, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 1, 130>>, naming |-> [naming |-> "static", sfi |-> Units8204, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_20(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_1, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_21(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units8204, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_20(l1.s, ctx, Str(Units8204))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Argumentsjclcod4f_24(s, ctx) ==
  LET a1 == Arrayjclcod4f_6(s, ctx) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units8211 == <<4588, 55407, 15, 37>>
Calljclcod4f_25(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units407, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units8211, Val(c), Undefined, Argumentsjclcod4f_24(c.s, ctx), Units407)
Argumentsjclcod4f_26(s, ctx) ==
  LET a1 == GetValueThen(Calljclcod4f_25(s, ctx)) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units8212 == <<4588, 55407, 15, 31>>
Calljclcod4f_27(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units1281, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units8212, Val(c), Undefined, Argumentsjclcod4f_26(c.s, ctx), Units1281)
Arrayjclcod4f_28(s, ctx) ==
  LET a == ArrayCreate(s, 0, Intrinsic(s, "ArrayPrototype")) IN
  ArrayLiteralThen(Val(a), LET e1 == GetValueThen(Calljclcod4f_27(a.s, ctx)) IN IF IsAbrupt(e1) THEN e1 ELSE
  LET e1i == GetIterator(e1.s, Val(e1), "sync") IN IF IsAbrupt(e1i) THEN e1i ELSE
  LET e1p == SpreadIntoArray(e1i.s, Val(a), Val(e1i), 0) IN IF IsAbrupt(e1p) THEN e1p ELSE
  Ok(e1p.s, Val(e1p)))
Memberjclcod4f_29(s, ctx) ==
  LET r == Arrayjclcod4f_28(s, ctx) IN IF IsAbrupt(r) THEN r ELSE MemberKeyThen(Val(r), TRUE, Ok(r.s, Num([k |-> "int", neg |-> FALSE, i |-> 1, m |-> <<>>, e |-> 0])))
Argumentsjclcod4f_30(s, ctx) ==
  LET a1 == GetValueThen(Memberjclcod4f_29(s, ctx)) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units8213 == <<4588, 55407, 15, 17>>
Calljclcod4f_32(s, ctx) ==
  LET c == CalleeThen(Membernve86xys_590(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units8213, Val(c).f, Val(c).this, Argumentsjclcod4f_30(c.s, ctx), Units297)
Assignjclcod4f_33(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units3027, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), GetValueThen(Calljclcod4f_32(t.s, ctx)))
Statementsjclcod4f_35(s, ctx) ==
  LET q1 == StatementResult(Assignjclcod4f_5(s, ctx), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  LET q2 == StatementResult(Assignjclcod4f_33(q1.s, ctx), Val(q1)) IN IF IsAbrupt(q2) THEN q2 ELSE
  StatementResult(Assignjclcod4f_18(q2.s, ctx), Val(q2))
CodeRecordjclcod4f_2 == [id |-> CodeBasejclcod4f + 2, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 131, 242>>, naming |-> [naming |-> "static", sfi |-> Units8205, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_36(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_2, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_37(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units8205, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_36(l1.s, ctx, Str(Units8205))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Unaryjclcod4f_38(s, ctx) ==
  UnaryThen("!", IdentifierValue(s, ctx.lex, Units8203, TRUE, <<>>))
Binaryjclcod4f_39(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units3027, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE EqualityRightThen(Val(r), "===", IdentifierValue(r.s, ctx.lex, Units1918, TRUE, <<>>))
Logicaljclcod4f_40(s, ctx) ==
  LET r == Unaryjclcod4f_38(s, ctx) IN IF IsAbrupt(r) THEN r ELSE IF ToBooleanValue(Val(r)) THEN r ELSE Binaryjclcod4f_39(r.s, ctx)
CodeRecordjclcod4f_3 == [id |-> CodeBasejclcod4f + 3, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 243, 278>>, naming |-> [naming |-> "static", sfi |-> Units8206, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_41(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_3, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_42(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units8206, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_41(l1.s, ctx, Str(Units8206))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Codejclcod4f_1(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  Statementsjclcod4f_19(i.s, i.ctx)
Codejclcod4f_2(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  Statementsjclcod4f_35(i.s, i.ctx)
Codejclcod4f_3(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  LET e == Logicaljclcod4f_40(i.s, i.ctx) IN IF IsAbrupt(e) THEN e ELSE Abrupt(e.s, Completion("return", Val(e), Empty))
VARIABLE heap
vars == <<heap>>
Step1(a) ==
  LET s == StepStart(a[1])
      converted == [s |-> s, args |-> <<>>]
  IN FaultActionOf(s, <<112, 114, 101, 118, 105, 101, 119>>, converted, {})
preview == heap' \in ApplyTo(Step1, <<heap>>)
Step2(a) ==
  LET s == StepStart(a[1])
      converted == [s |-> s, args |-> <<>>]
  IN FaultActionOf(s, <<112, 108, 97, 105, 110>>, converted, {})
plain == heap' \in ApplyTo(Step2, <<heap>>)
Check3(a) ==
  LET converted == [s |-> StepStart(a[1]), args |-> <<>>]
  IN HoldsOf(converted.s, <<114, 105, 103, 104, 116, 69, 100, 103, 101>>, converted.args)
rightEdge == ApplyTo(Check3, <<heap>>)
InitialSet == ApplyTo(InitialStates, InitialState)
Init == heap \in InitialSet
Next == \/ preview
        \/ plain
Spec == /\ Init
        /\ [][Next]_vars
====