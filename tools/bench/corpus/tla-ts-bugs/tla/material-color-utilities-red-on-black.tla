---- MODULE ProgramCode ----
EXTENDS ESRuntime, ESCanonical
CodeBasejclcod4f == 989
Units183 == StringUnits("undefined")
Units435 == StringUnits("result")
Membernve86xys_1243(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units576, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units639), TRUE, Empty))
Units641 == StringUnits("ViewingConditions.make")
Units847 == StringUnits("toInt")
Units1569 == StringUnits("inViewingConditions")
Membernve86xys_3397(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units225, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units724), TRUE, Empty))
Units1572 == StringUnits("Hct.fromInt")
Units5660 == StringUnits("tested")
Units5661 == StringUnits("expected")
Units5662 == StringUnits("blackCanvas")
Units5663 == StringUnits("whiteCanvas")
Units5664 == StringUnits("redMatchesReference")
Declarejclcod4f_2(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units5660, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, False)) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Declarejclcod4f_3(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units435, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, Str(<<>>))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Declarejclcod4f_4(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units5661, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, Str(<<>>))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Assignjclcod4f_5(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units5660, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Ok(t.s, True))
Argumentsjclcod4f_6(s, ctx) ==
  LET a1 == IdentifierValue(s, ctx.lex, Units183, TRUE, <<>>) IN IF IsAbrupt(a1) THEN a1 ELSE
  LET a2 == IdentifierValue(a1.s, ctx.lex, Units183, TRUE, <<>>) IN IF IsAbrupt(a2) THEN a2 ELSE
  Ok(a2.s, <<Val(a1), Val(a2), Num([k |-> "int", neg |-> FALSE, i |-> 0, m |-> <<>>, e |-> 0])>>)
Units5665 == <<4588, 55407, 9, 81>>
Calljclcod4f_8(s, ctx) ==
  LET c == CalleeThen(Membernve86xys_1243(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units5665, Val(c).f, Val(c).this, Argumentsjclcod4f_6(c.s, ctx), Units641)
Argumentsjclcod4f_9(s, ctx) ==
  LET a1 == GetValueThen(Calljclcod4f_8(s, ctx)) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units5666 == <<4588, 55407, 9, 23>>
Units5667 == <<32767, 1>>
Calljclcod4f_11(s, ctx) ==
  LET c == CalleeThen(Membernve86xys_3397(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units5666, Val(c).f, Val(c).this, Ok(c.s, <<Num([k |-> "fin", neg |-> FALSE, i |-> 0, m |-> Units5667, e |-> 16])>>), Units1572)
Memberjclcod4f_12(s, ctx) ==
  LET r == GetValueThen(Calljclcod4f_11(s, ctx)) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units1569), TRUE, Empty))
Units5668 == <<4588, 55407, 9, 43>>
Calljclcod4f_13(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_12(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallArgumentsAt(Units5668, Val(c).f, Val(c).this, Argumentsjclcod4f_9(c.s, ctx))
Memberjclcod4f_14(s, ctx) ==
  LET r == GetValueThen(Calljclcod4f_13(s, ctx)) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units847), TRUE, Empty))
Units5669 == <<4588, 55407, 9, 112>>
Calljclcod4f_15(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_14(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallArgumentsAt(Units5669, Val(c).f, Val(c).this, Ok(c.s, <<>>))
Argumentsjclcod4f_16(s, ctx) ==
  LET a1 == GetValueThen(Calljclcod4f_15(s, ctx)) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units5670 == StringUnits("String")
Units5671 == <<4588, 55407, 9, 12>>
Calljclcod4f_17(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units5670, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units5671, Val(c), Undefined, Argumentsjclcod4f_16(c.s, ctx), Units5670)
Assignjclcod4f_18(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units435, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), GetValueThen(Calljclcod4f_17(t.s, ctx)))
Units5672 == StringUnits("4288633937")
Assignjclcod4f_19(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units5661, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Ok(t.s, Str(Units5672)))
Statementsjclcod4f_20(s, ctx) ==
  LET q1 == StatementResult(Assignjclcod4f_5(s, ctx), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  LET q2 == StatementResult(Assignjclcod4f_18(q1.s, ctx), Val(q1)) IN IF IsAbrupt(q2) THEN q2 ELSE
  StatementResult(Assignjclcod4f_19(q2.s, ctx), Val(q2))
CodeRecordjclcod4f_1 == [id |-> CodeBasejclcod4f + 1, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 1, 174>>, naming |-> [naming |-> "static", sfi |-> Units5662, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_21(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_1, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_22(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units5662, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_21(l1.s, ctx, Str(Units5662))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Argumentsjclcod4f_24(s, ctx) ==
  LET a1 == IdentifierValue(s, ctx.lex, Units183, TRUE, <<>>) IN IF IsAbrupt(a1) THEN a1 ELSE
  LET a2 == IdentifierValue(a1.s, ctx.lex, Units183, TRUE, <<>>) IN IF IsAbrupt(a2) THEN a2 ELSE
  Ok(a2.s, <<Val(a1), Val(a2), Num([k |-> "int", neg |-> FALSE, i |-> 100, m |-> <<>>, e |-> 0])>>)
Units5673 == <<4588, 55407, 15, 81>>
Calljclcod4f_26(s, ctx) ==
  LET c == CalleeThen(Membernve86xys_1243(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units5673, Val(c).f, Val(c).this, Argumentsjclcod4f_24(c.s, ctx), Units641)
Argumentsjclcod4f_27(s, ctx) ==
  LET a1 == GetValueThen(Calljclcod4f_26(s, ctx)) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units5674 == <<4588, 55407, 15, 23>>
Calljclcod4f_29(s, ctx) ==
  LET c == CalleeThen(Membernve86xys_3397(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units5674, Val(c).f, Val(c).this, Ok(c.s, <<Num([k |-> "fin", neg |-> FALSE, i |-> 0, m |-> Units5667, e |-> 16])>>), Units1572)
Memberjclcod4f_30(s, ctx) ==
  LET r == GetValueThen(Calljclcod4f_29(s, ctx)) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units1569), TRUE, Empty))
Units5675 == <<4588, 55407, 15, 43>>
Calljclcod4f_31(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_30(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallArgumentsAt(Units5675, Val(c).f, Val(c).this, Argumentsjclcod4f_27(c.s, ctx))
Memberjclcod4f_32(s, ctx) ==
  LET r == GetValueThen(Calljclcod4f_31(s, ctx)) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units847), TRUE, Empty))
Units5676 == <<4588, 55407, 15, 114>>
Calljclcod4f_33(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_32(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallArgumentsAt(Units5676, Val(c).f, Val(c).this, Ok(c.s, <<>>))
Argumentsjclcod4f_34(s, ctx) ==
  LET a1 == GetValueThen(Calljclcod4f_33(s, ctx)) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units5677 == <<4588, 55407, 15, 12>>
Calljclcod4f_35(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units5670, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units5677, Val(c), Undefined, Argumentsjclcod4f_34(c.s, ctx), Units5670)
Assignjclcod4f_36(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units435, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), GetValueThen(Calljclcod4f_35(t.s, ctx)))
Units5678 == StringUnits("4294925640")
Assignjclcod4f_37(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units5661, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Ok(t.s, Str(Units5678)))
Statementsjclcod4f_38(s, ctx) ==
  LET q1 == StatementResult(Assignjclcod4f_5(s, ctx), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  LET q2 == StatementResult(Assignjclcod4f_36(q1.s, ctx), Val(q1)) IN IF IsAbrupt(q2) THEN q2 ELSE
  StatementResult(Assignjclcod4f_37(q2.s, ctx), Val(q2))
CodeRecordjclcod4f_2 == [id |-> CodeBasejclcod4f + 2, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 175, 350>>, naming |-> [naming |-> "static", sfi |-> Units5663, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_39(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_2, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_40(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units5663, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_39(l1.s, ctx, Str(Units5663))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Unaryjclcod4f_41(s, ctx) ==
  UnaryThen("!", IdentifierValue(s, ctx.lex, Units5660, TRUE, <<>>))
Binaryjclcod4f_42(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units435, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE EqualityRightThen(Val(r), "===", IdentifierValue(r.s, ctx.lex, Units5661, TRUE, <<>>))
Logicaljclcod4f_43(s, ctx) ==
  LET r == Unaryjclcod4f_41(s, ctx) IN IF IsAbrupt(r) THEN r ELSE IF ToBooleanValue(Val(r)) THEN r ELSE Binaryjclcod4f_42(r.s, ctx)
CodeRecordjclcod4f_3 == [id |-> CodeBasejclcod4f + 3, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 351, 386>>, naming |-> [naming |-> "static", sfi |-> Units5664, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_44(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_3, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_45(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units5664, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_44(l1.s, ctx, Str(Units5664))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Codejclcod4f_1(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  Statementsjclcod4f_20(i.s, i.ctx)
Codejclcod4f_2(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  Statementsjclcod4f_38(i.s, i.ctx)
Codejclcod4f_3(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  LET e == Logicaljclcod4f_43(i.s, i.ctx) IN IF IsAbrupt(e) THEN e ELSE Abrupt(e.s, Completion("return", Val(e), Empty))
VARIABLE heap
vars == <<heap>>
Step1(a) ==
  LET s == StepStart(a[1])
      converted == [s |-> s, args |-> <<>>]
  IN FaultActionOf(s, <<98, 108, 97, 99, 107, 67, 97, 110, 118, 97, 115>>, converted, {})
blackCanvas == heap' \in ApplyTo(Step1, <<heap>>)
Step2(a) ==
  LET s == StepStart(a[1])
      converted == [s |-> s, args |-> <<>>]
  IN FaultActionOf(s, <<119, 104, 105, 116, 101, 67, 97, 110, 118, 97, 115>>, converted, {})
whiteCanvas == heap' \in ApplyTo(Step2, <<heap>>)
Check3(a) ==
  LET converted == [s |-> StepStart(a[1]), args |-> <<>>]
  IN HoldsOf(converted.s, <<114, 101, 100, 77, 97, 116, 99, 104, 101, 115, 82, 101, 102, 101, 114, 101, 110, 99, 101>>, converted.args)
redMatchesReference == ApplyTo(Check3, <<heap>>)
InitialSet == ApplyTo(InitialStates, InitialState)
Init == heap \in InitialSet
Next == \/ blackCanvas
        \/ whiteCanvas
Spec == /\ Init
        /\ [][Next]_vars
====