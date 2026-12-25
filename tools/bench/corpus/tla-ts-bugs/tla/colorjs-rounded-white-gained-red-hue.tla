---- MODULE ProgramCode ----
EXTENDS ESRuntime, ESCanonical
CodeBasejclcod4f == 489
Units84 == StringUnits("precision")
Units278 == StringUnits("String")
Units301 == StringUnits("space")
Units675 == StringUnits("getAll")
Units1209 == StringUnits("result")
Units1402 == StringUnits("white")
Units1721 == StringUnits("Color")
Units2184 == StringUnits("hsl")
Units4639 == StringUnits("tested")
Units4640 == StringUnits("expected")
Units4641 == StringUnits("roundedWhite")
Units4642 == StringUnits("unroundedWhite")
Units4643 == StringUnits("whiteHasNoHue")
Declarejclcod4f_2(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units4639, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, False)) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Declarejclcod4f_3(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units1209, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, Str(<<>>))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Declarejclcod4f_4(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units4640, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, Str(<<>>))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Assignjclcod4f_5(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units4639, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Ok(t.s, True))
Objectjclcod4f_6(s, ctx) ==
  LET o == OrdinaryObjectCreate(s, Intrinsic(s, "ObjectPrototype")) IN
  LET p1 == CreateDataThen(Val(o), Str(Units301), Ok(o.s, Str(Units2184))) IN IF IsAbrupt(p1) THEN p1 ELSE
  LET p2 == CreateDataThen(Val(o), Str(Units84), Ok(p1.s, Num([k |-> "int", neg |-> FALSE, i |-> 3, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(p2) THEN p2 ELSE
  Ok(p2.s, Val(o))
Argumentsjclcod4f_7(s, ctx) ==
  LET a1 == Objectjclcod4f_6(s, ctx) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units4644 == <<4588, 55407, 9, 19>>
Newjclcod4f_8(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units1721, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE NewNamedAt(Units4644, Val(r), Ok(r.s, <<Str(Units1402)>>), Units1721)
Memberjclcod4f_9(s, ctx) ==
  LET r == Newjclcod4f_8(s, ctx) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units675), TRUE, Empty))
Units4645 == <<4588, 55407, 9, 38>>
Calljclcod4f_10(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_9(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallArgumentsAt(Units4645, Val(c).f, Val(c).this, Argumentsjclcod4f_7(c.s, ctx))
Memberjclcod4f_11(s, ctx) ==
  LET r == GetValueThen(Calljclcod4f_10(s, ctx)) IN IF IsAbrupt(r) THEN r ELSE MemberKeyThen(Val(r), TRUE, Ok(r.s, Num([k |-> "int", neg |-> FALSE, i |-> 0, m |-> <<>>, e |-> 0])))
Argumentsjclcod4f_12(s, ctx) ==
  LET a1 == GetValueThen(Memberjclcod4f_11(s, ctx)) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units4646 == <<4588, 55407, 9, 12>>
Calljclcod4f_13(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units278, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units4646, Val(c), Undefined, Argumentsjclcod4f_12(c.s, ctx), Units278)
Assignjclcod4f_14(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units1209, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), GetValueThen(Calljclcod4f_13(t.s, ctx)))
Units4647 == StringUnits("null")
Assignjclcod4f_15(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units4640, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Ok(t.s, Str(Units4647)))
Statementsjclcod4f_16(s, ctx) ==
  LET q1 == StatementResult(Assignjclcod4f_5(s, ctx), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  LET q2 == StatementResult(Assignjclcod4f_14(q1.s, ctx), Val(q1)) IN IF IsAbrupt(q2) THEN q2 ELSE
  StatementResult(Assignjclcod4f_15(q2.s, ctx), Val(q2))
CodeRecordjclcod4f_1 == [id |-> CodeBasejclcod4f + 1, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 1, 128>>, naming |-> [naming |-> "static", sfi |-> Units4641, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_17(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_1, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_18(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units4641, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_17(l1.s, ctx, Str(Units4641))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Units4648 == <<4588, 55407, 15, 19>>
Newjclcod4f_20(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units1721, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE NewNamedAt(Units4648, Val(r), Ok(r.s, <<Str(Units1402)>>), Units1721)
Memberjclcod4f_21(s, ctx) ==
  LET r == Newjclcod4f_20(s, ctx) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units675), TRUE, Empty))
Units4649 == <<4588, 55407, 15, 38>>
Calljclcod4f_22(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_21(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallArgumentsAt(Units4649, Val(c).f, Val(c).this, Ok(c.s, <<Str(Units2184)>>))
Memberjclcod4f_23(s, ctx) ==
  LET r == GetValueThen(Calljclcod4f_22(s, ctx)) IN IF IsAbrupt(r) THEN r ELSE MemberKeyThen(Val(r), TRUE, Ok(r.s, Num([k |-> "int", neg |-> FALSE, i |-> 0, m |-> <<>>, e |-> 0])))
Argumentsjclcod4f_24(s, ctx) ==
  LET a1 == GetValueThen(Memberjclcod4f_23(s, ctx)) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units4650 == <<4588, 55407, 15, 12>>
Calljclcod4f_25(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units278, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units4650, Val(c), Undefined, Argumentsjclcod4f_24(c.s, ctx), Units278)
Assignjclcod4f_26(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units1209, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), GetValueThen(Calljclcod4f_25(t.s, ctx)))
Statementsjclcod4f_28(s, ctx) ==
  LET q1 == StatementResult(Assignjclcod4f_5(s, ctx), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  LET q2 == StatementResult(Assignjclcod4f_26(q1.s, ctx), Val(q1)) IN IF IsAbrupt(q2) THEN q2 ELSE
  StatementResult(Assignjclcod4f_15(q2.s, ctx), Val(q2))
CodeRecordjclcod4f_2 == [id |-> CodeBasejclcod4f + 2, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 129, 231>>, naming |-> [naming |-> "static", sfi |-> Units4642, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_29(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_2, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_30(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units4642, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_29(l1.s, ctx, Str(Units4642))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Unaryjclcod4f_31(s, ctx) ==
  UnaryThen("!", IdentifierValue(s, ctx.lex, Units4639, TRUE, <<>>))
Binaryjclcod4f_32(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units1209, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE EqualityRightThen(Val(r), "===", IdentifierValue(r.s, ctx.lex, Units4640, TRUE, <<>>))
Logicaljclcod4f_33(s, ctx) ==
  LET r == Unaryjclcod4f_31(s, ctx) IN IF IsAbrupt(r) THEN r ELSE IF ToBooleanValue(Val(r)) THEN r ELSE Binaryjclcod4f_32(r.s, ctx)
CodeRecordjclcod4f_3 == [id |-> CodeBasejclcod4f + 3, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 232, 267>>, naming |-> [naming |-> "static", sfi |-> Units4643, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_34(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_3, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_35(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units4643, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_34(l1.s, ctx, Str(Units4643))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Codejclcod4f_1(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  Statementsjclcod4f_16(i.s, i.ctx)
Codejclcod4f_2(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  Statementsjclcod4f_28(i.s, i.ctx)
Codejclcod4f_3(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  LET e == Logicaljclcod4f_33(i.s, i.ctx) IN IF IsAbrupt(e) THEN e ELSE Abrupt(e.s, Completion("return", Val(e), Empty))
VARIABLE heap
vars == <<heap>>
Step1(a) ==
  LET s == StepStart(a[1])
      converted == [s |-> s, args |-> <<>>]
  IN FaultActionOf(s, <<114, 111, 117, 110, 100, 101, 100, 87, 104, 105, 116, 101>>, converted, {}, a, "roundedWhite throws: ", ", at model.ts:7")
roundedWhite == heap' \in ApplyTo(Step1, <<heap>>)
Step2(a) ==
  LET s == StepStart(a[1])
      converted == [s |-> s, args |-> <<>>]
  IN FaultActionOf(s, <<117, 110, 114, 111, 117, 110, 100, 101, 100, 87, 104, 105, 116, 101>>, converted, {}, a, "unroundedWhite throws: ", ", at model.ts:13")
unroundedWhite == heap' \in ApplyTo(Step2, <<heap>>)
Check3(a) ==
  LET converted == [s |-> StepStart(a[1]), args |-> <<>>]
  IN HoldsOf(converted.s, <<119, 104, 105, 116, 101, 72, 97, 115, 78, 111, 72, 117, 101>>, converted.args)
whiteHasNoHue == ApplyTo(Check3, <<heap>>)
InitialSet == ApplyTo(InitialStates, InitialState)
Init == heap \in InitialSet
Next == \/ roundedWhite
        \/ unroundedWhite
Spec == /\ Init
        /\ [][Next]_vars
====