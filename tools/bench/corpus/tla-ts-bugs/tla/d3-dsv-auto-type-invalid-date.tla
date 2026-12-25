---- MODULE ProgramCode ----
EXTENDS ESRuntime, ESCanonical
CodeBasejclcod4f == 1
Units5 == StringUnits("value")
Units10 == StringUnits("isNaN")
Units22 == StringUnits("Date")
Units24 == StringUnits("autoType")
Units33 == StringUnits("tested")
Units34 == StringUnits("season")
Units35 == StringUnits("expected")
Units36 == StringUnits("hasExpectedType")
Units37 == StringUnits("describe")
Units38 == StringUnits("readSeason")
Units39 == StringUnits("readMonth")
Units40 == StringUnits("seasonIsNotInvalidDate")
Declarejclcod4f_2(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units33, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, False)) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Declarejclcod4f_3(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units34, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, Str(<<>>))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Declarejclcod4f_4(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units35, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, Str(<<>>))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Declarejclcod4f_5(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units36, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, False)) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Binaryjclcod4f_6(s, ctx) ==
  LET r == LocalValue(s, 1, Units5) IN IF IsAbrupt(r) THEN r ELSE RelationalRightThen(Val(r), "instanceof", IdentifierValue(r.s, ctx.lex, Units22, TRUE, <<>>))
Units41 == StringUnits("getTime")
Memberjclcod4f_7(s, ctx) ==
  LET r == LocalValue(s, 1, Units5) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units41), TRUE, Empty))
Units42 == <<4588, 55407, 9, 47>>
Units43 == StringUnits("value.getTime")
Calljclcod4f_8(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_7(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units42, Val(c).f, Val(c).this, Ok(c.s, <<>>), Units43)
Argumentsjclcod4f_9(s, ctx) ==
  LET a1 == GetValueThen(Calljclcod4f_8(s, ctx)) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units44 == StringUnits("Number")
Memberjclcod4f_10(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units44, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units10), TRUE, Empty))
Units45 == <<4588, 55407, 9, 35>>
Units46 == StringUnits("Number.isNaN")
Calljclcod4f_11(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_10(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units45, Val(c).f, Val(c).this, Argumentsjclcod4f_9(c.s, ctx), Units46)
Units47 == StringUnits("toISOString")
Memberjclcod4f_12(s, ctx) ==
  LET r == LocalValue(s, 1, Units5) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units47), TRUE, Empty))
Units48 == <<4588, 55407, 9, 83>>
Units49 == StringUnits("value.toISOString")
Calljclcod4f_13(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_12(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units48, Val(c).f, Val(c).this, Ok(c.s, <<>>), Units49)
Units50 == StringUnits("Invalid Date")
Conditionaljclcod4f_14(s, ctx) ==
  LET r == GetValueThen(Calljclcod4f_11(s, ctx)) IN IF IsAbrupt(r) THEN r ELSE IF ToBooleanValue(Val(r)) THEN Ok(r.s, Str(Units50)) ELSE GetValueThen(Calljclcod4f_13(r.s, ctx))
Argumentsjclcod4f_15(s, ctx) ==
  LET a1 == LocalValue(s, 1, Units5) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units51 == StringUnits("String")
Units52 == <<4588, 55407, 9, 100>>
Calljclcod4f_16(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units51, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units52, Val(c), Undefined, Argumentsjclcod4f_15(c.s, ctx), Units51)
Conditionaljclcod4f_17(s, ctx) ==
  LET r == Binaryjclcod4f_6(s, ctx) IN IF IsAbrupt(r) THEN r ELSE IF ToBooleanValue(Val(r)) THEN Conditionaljclcod4f_14(r.s, ctx) ELSE GetValueThen(Calljclcod4f_16(r.s, ctx))
Bodyjclcod4f_1(s, f, ctx, args) ==
  LET bodyCtx == [ctx EXCEPT !.var = ctx.lex] IN
  LET e == Conditionaljclcod4f_17(s, bodyCtx) IN IF IsAbrupt(e) THEN e ELSE Abrupt(e.s, Completion("return", Val(e), Empty))
CodeRecordjclcod4f_1 == [id |-> CodeBasejclcod4f + 1, strict |-> TRUE, kind |-> "normal", length |-> 1, sourceText |-> <<300734575, 1, 132>>, naming |-> [naming |-> "static", sfi |-> Units37, inferred |-> Empty], bare |-> TRUE]
Arrowjclcod4f_18(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_1, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_19(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units37, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_18(l1.s, ctx, Str(Units37))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Units53 == StringUnits("2019-20")
Objectjclcod4f_20(s, ctx) ==
  LET o == OrdinaryObjectCreate(s, Intrinsic(s, "ObjectPrototype")) IN
  LET p1 == CreateDataThen(Val(o), Str(Units34), Ok(o.s, Str(Units53))) IN IF IsAbrupt(p1) THEN p1 ELSE
  Ok(p1.s, Val(o))
Argumentsjclcod4f_21(s, ctx) ==
  LET a1 == Objectjclcod4f_20(s, ctx) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units54 == <<4588, 55407, 12, 17>>
Calljclcod4f_22(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units24, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units54, Val(c), Undefined, Argumentsjclcod4f_21(c.s, ctx), Units24)
MemberValuejclcod4f_23(s, ctx, pos) ==
  LET r == GetValueThen(Calljclcod4f_22(s, ctx)) IN IF IsAbrupt(r) THEN r ELSE PropertyValue(r.s, Val(r), Str(Units34), pos)
Units55 == <<4588, 55407, 12, 49>>
Declarejclcod4f_24(s, ctx) ==
  LET l1 == Ok(s, LocalReference(1, TRUE, Units5, TRUE)) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), MemberValuejclcod4f_23(l1.s, ctx, Units55)) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Assignjclcod4f_25(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units33, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Ok(t.s, True))
Units56 == <<4588, 55407, 14, 12>>
Calljclcod4f_27(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units37, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units56, Val(c), Undefined, Argumentsjclcod4f_15(c.s, ctx), Units37)
Assignjclcod4f_28(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units34, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), GetValueThen(Calljclcod4f_27(t.s, ctx)))
Assignjclcod4f_29(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units35, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Ok(t.s, Str(Units53)))
Typeofjclcod4f_30(s, ctx) ==
  TypeofThen(Ok(s, LocalReference(1, TRUE, Units5, TRUE)))
Units57 == StringUnits("string")
Binaryjclcod4f_31(s, ctx) ==
  LET r == Typeofjclcod4f_30(s, ctx) IN IF IsAbrupt(r) THEN r ELSE EqualityRightThen(Val(r), "===", Ok(r.s, Str(Units57)))
Assignjclcod4f_32(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units36, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Binaryjclcod4f_31(t.s, ctx))
Statementsjclcod4f_33(s, ctx) ==
  LET q1 == StatementResult(Declarejclcod4f_24(s, ctx), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  LET q2 == StatementResult(Assignjclcod4f_25(q1.s, ctx), Val(q1)) IN IF IsAbrupt(q2) THEN q2 ELSE
  LET q3 == StatementResult(Assignjclcod4f_28(q2.s, ctx), Val(q2)) IN IF IsAbrupt(q3) THEN q3 ELSE
  LET q4 == StatementResult(Assignjclcod4f_29(q3.s, ctx), Val(q3)) IN IF IsAbrupt(q4) THEN q4 ELSE
  StatementResult(Assignjclcod4f_32(q4.s, ctx), Val(q4))
Bodyjclcod4f_2(s, f, ctx, args) ==
  LET bodyCtx == [ctx EXCEPT !.var = ctx.lex] IN
  Statementsjclcod4f_33(s, bodyCtx)
CodeRecordjclcod4f_2 == [id |-> CodeBasejclcod4f + 2, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 133, 313>>, naming |-> [naming |-> "static", sfi |-> Units38, inferred |-> Empty], bare |-> TRUE]
Arrowjclcod4f_34(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_2, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_35(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units38, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_34(l1.s, ctx, Str(Units38))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Units58 == StringUnits("2019-12")
Objectjclcod4f_36(s, ctx) ==
  LET o == OrdinaryObjectCreate(s, Intrinsic(s, "ObjectPrototype")) IN
  LET p1 == CreateDataThen(Val(o), Str(Units34), Ok(o.s, Str(Units58))) IN IF IsAbrupt(p1) THEN p1 ELSE
  Ok(p1.s, Val(o))
Argumentsjclcod4f_37(s, ctx) ==
  LET a1 == Objectjclcod4f_36(s, ctx) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units59 == <<4588, 55407, 20, 17>>
Calljclcod4f_38(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units24, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units59, Val(c), Undefined, Argumentsjclcod4f_37(c.s, ctx), Units24)
MemberValuejclcod4f_39(s, ctx, pos) ==
  LET r == GetValueThen(Calljclcod4f_38(s, ctx)) IN IF IsAbrupt(r) THEN r ELSE PropertyValue(r.s, Val(r), Str(Units34), pos)
Units60 == <<4588, 55407, 20, 49>>
Declarejclcod4f_40(s, ctx) ==
  LET l1 == Ok(s, LocalReference(1, TRUE, Units5, TRUE)) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), MemberValuejclcod4f_39(l1.s, ctx, Units60)) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Units61 == <<4588, 55407, 22, 12>>
Calljclcod4f_43(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units37, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units61, Val(c), Undefined, Argumentsjclcod4f_15(c.s, ctx), Units37)
Assignjclcod4f_44(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units34, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), GetValueThen(Calljclcod4f_43(t.s, ctx)))
Units62 == StringUnits("2019-12-01T00:00:00.000Z")
Assignjclcod4f_45(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units35, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Ok(t.s, Str(Units62)))
Assignjclcod4f_47(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units36, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Binaryjclcod4f_6(t.s, ctx))
Statementsjclcod4f_48(s, ctx) ==
  LET q1 == StatementResult(Declarejclcod4f_40(s, ctx), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  LET q2 == StatementResult(Assignjclcod4f_25(q1.s, ctx), Val(q1)) IN IF IsAbrupt(q2) THEN q2 ELSE
  LET q3 == StatementResult(Assignjclcod4f_44(q2.s, ctx), Val(q2)) IN IF IsAbrupt(q3) THEN q3 ELSE
  LET q4 == StatementResult(Assignjclcod4f_45(q3.s, ctx), Val(q3)) IN IF IsAbrupt(q4) THEN q4 ELSE
  StatementResult(Assignjclcod4f_47(q4.s, ctx), Val(q4))
Bodyjclcod4f_3(s, f, ctx, args) ==
  LET bodyCtx == [ctx EXCEPT !.var = ctx.lex] IN
  Statementsjclcod4f_48(s, bodyCtx)
CodeRecordjclcod4f_3 == [id |-> CodeBasejclcod4f + 3, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 314, 507>>, naming |-> [naming |-> "static", sfi |-> Units39, inferred |-> Empty], bare |-> TRUE]
Arrowjclcod4f_49(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_3, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_50(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units39, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_49(l1.s, ctx, Str(Units39))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Unaryjclcod4f_51(s, ctx) ==
  UnaryThen("!", IdentifierValue(s, ctx.lex, Units33, TRUE, <<>>))
Binaryjclcod4f_52(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units34, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE EqualityRightThen(Val(r), "===", IdentifierValue(r.s, ctx.lex, Units35, TRUE, <<>>))
Logicaljclcod4f_53(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units36, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE IF ~ToBooleanValue(Val(r)) THEN r ELSE Binaryjclcod4f_52(r.s, ctx)
Logicaljclcod4f_54(s, ctx) ==
  LET r == Unaryjclcod4f_51(s, ctx) IN IF IsAbrupt(r) THEN r ELSE IF ToBooleanValue(Val(r)) THEN r ELSE Logicaljclcod4f_53(r.s, ctx)
CodeRecordjclcod4f_4 == [id |-> CodeBasejclcod4f + 4, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 508, 564>>, naming |-> [naming |-> "static", sfi |-> Units40, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_55(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_4, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_56(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units40, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_55(l1.s, ctx, Str(Units40))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Codejclcod4f_1(s, f, ctx, args) ==
  LET r == Bodyjclcod4f_1([s EXCEPT !.frame = <<Arg(args, 1)>>], f, ctx, args) IN [r EXCEPT !.s.frame = s.frame]
Codejclcod4f_2(s, f, ctx, args) ==
  LET r == Bodyjclcod4f_2([s EXCEPT !.frame = <<Empty>>], f, ctx, args) IN [r EXCEPT !.s.frame = s.frame]
Codejclcod4f_3(s, f, ctx, args) ==
  LET r == Bodyjclcod4f_3([s EXCEPT !.frame = <<Empty>>], f, ctx, args) IN [r EXCEPT !.s.frame = s.frame]
Codejclcod4f_4(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  LET e == Logicaljclcod4f_54(i.s, i.ctx) IN IF IsAbrupt(e) THEN e ELSE Abrupt(e.s, Completion("return", Val(e), Empty))
VARIABLE heap
vars == <<heap>>
Step1(a) ==
  LET s == StepStart(a[1])
      converted == [s |-> s, args |-> <<>>]
  IN FaultActionOf(s, <<114, 101, 97, 100, 83, 101, 97, 115, 111, 110>>, converted, {}, a, "readSeason throws: ", ", at model.ts:11")
readSeason == heap' \in ApplyTo(Step1, <<heap>>)
Step2(a) ==
  LET s == StepStart(a[1])
      converted == [s |-> s, args |-> <<>>]
  IN FaultActionOf(s, <<114, 101, 97, 100, 77, 111, 110, 116, 104>>, converted, {}, a, "readMonth throws: ", ", at model.ts:19")
readMonth == heap' \in ApplyTo(Step2, <<heap>>)
Check3(a) ==
  LET converted == [s |-> StepStart(a[1]), args |-> <<>>]
  IN HoldsOf(converted.s, <<115, 101, 97, 115, 111, 110, 73, 115, 78, 111, 116, 73, 110, 118, 97, 108, 105, 100, 68, 97, 116, 101>>, converted.args)
seasonIsNotInvalidDate == ApplyTo(Check3, <<heap>>)
InitialSet == ApplyTo(InitialStates, InitialState)
Init == heap \in InitialSet
Next == \/ readSeason
        \/ readMonth
Spec == /\ Init
        /\ [][Next]_vars
====