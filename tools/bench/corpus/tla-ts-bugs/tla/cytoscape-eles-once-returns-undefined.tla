---- MODULE ProgramCode ----
EXTENDS ESRuntime, ESCanonical
CodeBasejclcod4f == 0
Units55 == StringUnits("emit")
Units35 == StringUnits("0")
Units36 == StringUnits("1")
Units7 == StringUnits("handler")
Units44 == StringUnits("once")
Units47 == StringUnits("result")
Units32 == StringUnits("a")
Units34 == StringUnits("b")
Units3 == StringUnits("cy")
Units31 == StringUnits("id")
Units41 == StringUnits("nodes")
Units33 == StringUnits("data")
Units38 == StringUnits("elements")
Units40 == StringUnits("collection")
Units12 == StringUnits("console")
Units49 == StringUnits("one")
Units2 == StringUnits("cytoscape")
Units4 == StringUnits("steps")
Declarejclcod4f_28(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units4, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, Num([k |-> "int", neg |-> FALSE, i |-> 0, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Units52 == StringUnits("getElementById")
Memberjclcod4f_72(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units3, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units52), TRUE, Empty))
Units54 == StringUnits("cy.getElementById")
Units37 == StringUnits("headless")
Units10 == StringUnits("tap")
Units1 == StringUnits("hostConsole")
Units5 == StringUnits("handled")
Units6 == StringUnits("returned")
Units8 == StringUnits("listenOnce")
Units9 == StringUnits("listenOne")
Units11 == StringUnits("listenReturnsCollection")
Declarejclcod4f_2(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units1, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), IdentifierValue(l1.s, ctx.lex, Units12, TRUE, <<>>)) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Units28 == StringUnits("./module.js")
ImportCalljclcod4f_15(s, ctx) ==
  LET r == Ok(s, Str(Units28)) IN IF IsAbrupt(r) THEN r ELSE LET o == Ok(r.s, Undefined) IN IF IsAbrupt(o) THEN o ELSE HostImportCall(o.s, 300734575, Val(r), Val(o))
Awaitjclcod4f_16(s, ctx) == AwaitThen(GetValueThen(ImportCalljclcod4f_15(s, ctx)))
Resume1(pos, r) ==
  IF IsAbrupt(r)
  THEN r
  ELSE PropertyValue(r.s, Val(r), Str(Units78), pos)
MemberValuejclcod4f_17(s, ctx, pos) ==
  LET r == Awaitjclcod4f_16(s, ctx)
  IN  IF IsSuspended(r) THEN Pass(r, "Code", <<1, pos>>) ELSE Resume1(pos, r)
Units29 == <<4588, 55407, 9, 49>>
Resume3(l1, susp3) == InitializeReferencedThen(Val(l1), susp3)
Units30 == <<2>>
Resume2(d1) == IF IsAbrupt(d1) THEN d1 ELSE Ok(d1.s, Empty)
Declarejclcod4f_18(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units2, TRUE)
  IN
  IF IsAbrupt(l1)
  THEN l1
  ELSE
  LET d1 ==
        LET susp3 == MemberValuejclcod4f_17(l1.s, ctx, Units29)
        IN
        IF IsSuspended(susp3)
        THEN Pass(susp3, "Code", <<3, l1>>)
        ELSE Resume3(l1, susp3)
  IN  IF IsSuspended(d1) THEN Pass(d1, "Code", Units30) ELSE Resume2(d1)
Objectjclcod4f_19(s, ctx) ==
  LET o == OrdinaryObjectCreate(s, Intrinsic(s, "ObjectPrototype")) IN
  LET p1 == CreateDataThen(Val(o), Str(Units31), Ok(o.s, Str(Units32))) IN IF IsAbrupt(p1) THEN p1 ELSE
  Ok(p1.s, Val(o))
Objectjclcod4f_20(s, ctx) ==
  LET o == OrdinaryObjectCreate(s, Intrinsic(s, "ObjectPrototype")) IN
  LET p1 == CreateDataThen(Val(o), Str(Units33), Objectjclcod4f_19(o.s, ctx)) IN IF IsAbrupt(p1) THEN p1 ELSE
  Ok(p1.s, Val(o))
Objectjclcod4f_21(s, ctx) ==
  LET o == OrdinaryObjectCreate(s, Intrinsic(s, "ObjectPrototype")) IN
  LET p1 == CreateDataThen(Val(o), Str(Units31), Ok(o.s, Str(Units34))) IN IF IsAbrupt(p1) THEN p1 ELSE
  Ok(p1.s, Val(o))
Objectjclcod4f_22(s, ctx) ==
  LET o == OrdinaryObjectCreate(s, Intrinsic(s, "ObjectPrototype")) IN
  LET p1 == CreateDataThen(Val(o), Str(Units33), Objectjclcod4f_21(o.s, ctx)) IN IF IsAbrupt(p1) THEN p1 ELSE
  Ok(p1.s, Val(o))
Arrayjclcod4f_23(s, ctx) ==
  LET a == ArrayCreate(s, 0, Intrinsic(s, "ArrayPrototype")) IN
  ArrayLiteralThen(Val(a), LET e1 == ArrayElementResult(Val(a), Str(Units35), Objectjclcod4f_20(a.s, ctx)) IN IF IsAbrupt(e1) THEN e1 ELSE
  LET e2 == ArrayElementResult(Val(a), Str(Units36), Objectjclcod4f_22(e1.s, ctx)) IN IF IsAbrupt(e2) THEN e2 ELSE
  Ok(e2.s, 2))
Objectjclcod4f_24(s, ctx) ==
  LET o == OrdinaryObjectCreate(s, Intrinsic(s, "ObjectPrototype")) IN
  LET p1 == CreateDataThen(Val(o), Str(Units37), Ok(o.s, True)) IN IF IsAbrupt(p1) THEN p1 ELSE
  LET p2 == CreateDataThen(Val(o), Str(Units38), Arrayjclcod4f_23(p1.s, ctx)) IN IF IsAbrupt(p2) THEN p2 ELSE
  Ok(p2.s, Val(o))
Argumentsjclcod4f_25(s, ctx) ==
  LET a1 == Objectjclcod4f_24(s, ctx) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units39 == <<4588, 55407, 11, 12>>
Calljclcod4f_26(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units2, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units39, Val(c), Undefined, Argumentsjclcod4f_25(c.s, ctx), Units2)
Declarejclcod4f_27(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units3, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), GetValueThen(Calljclcod4f_26(l1.s, ctx))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Declarejclcod4f_29(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units5, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, Num([k |-> "int", neg |-> FALSE, i |-> 0, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Declarejclcod4f_30(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units6, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, Str(Units40))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Assignjclcod4f_31(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units5, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE LET old == GetValue(t.s, Val(t)) IN IF IsAbrupt(old) THEN old ELSE CompoundThen(Val(t), Val(old), "+", Ok(old.s, Num([k |-> "int", neg |-> FALSE, i |-> 1, m |-> <<>>, e |-> 0])))
Statementsjclcod4f_32(s, ctx) ==
  StatementResult(Assignjclcod4f_31(s, ctx), Empty)
CodeRecordjclcod4f_5 == [id |-> CodeBasejclcod4f + 5, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 64, 88>>, naming |-> [naming |-> "static", sfi |-> Units7, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_33(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_5, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_34(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units7, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_33(l1.s, ctx, Str(Units7))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Binaryjclcod4f_35(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units4, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE RelationalRightThen(Val(r), ">=", Ok(r.s, Num([k |-> "int", neg |-> FALSE, i |-> 3, m |-> <<>>, e |-> 0])))
Ifjclcod4f_36(s, ctx) ==
  LET r == Binaryjclcod4f_35(s, ctx) IN IF IsAbrupt(r) THEN r ELSE IF ToBooleanValue(Val(r)) THEN UpdateEmptyThen(Undefined, Abrupt(r.s, Completion("return", Undefined, Empty))) ELSE Ok(r.s, Undefined)
Assignjclcod4f_37(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units4, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE LET old == GetValue(t.s, Val(t)) IN IF IsAbrupt(old) THEN old ELSE CompoundThen(Val(t), Val(old), "+", Ok(old.s, Num([k |-> "int", neg |-> FALSE, i |-> 1, m |-> <<>>, e |-> 0])))
Memberjclcod4f_38(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units3, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units41), TRUE, Empty))
Units42 == <<4588, 55407, 26, 20>>
Units43 == StringUnits("cy.nodes")
Calljclcod4f_39(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_38(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units42, Val(c).f, Val(c).this, Ok(c.s, <<>>), Units43)
Declarejclcod4f_40(s, ctx) ==
  LET l1 == Ok(s, LocalReference(1, TRUE, Units41, TRUE)) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), GetValueThen(Calljclcod4f_39(l1.s, ctx))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Argumentsjclcod4f_41(s, ctx) ==
  LET a2 == IdentifierValue(s, ctx.lex, Units7, TRUE, <<>>) IN IF IsAbrupt(a2) THEN a2 ELSE
  Ok(a2.s, <<Str(Units10), Val(a2)>>)
Memberjclcod4f_42(s, ctx) ==
  LET r == LocalValue(s, 1, Units41) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units44), TRUE, Empty))
Units45 == <<4588, 55407, 27, 24>>
Units46 == StringUnits("nodes.once")
Calljclcod4f_43(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_42(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units45, Val(c).f, Val(c).this, Argumentsjclcod4f_41(c.s, ctx), Units46)
Declarejclcod4f_44(s, ctx) ==
  LET l1 == Ok(s, LocalReference(2, TRUE, Units47, TRUE)) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), GetValueThen(Calljclcod4f_43(l1.s, ctx))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Binaryjclcod4f_45(s, ctx) ==
  LET r == LocalValue(s, 2, Units47) IN IF IsAbrupt(r) THEN r ELSE EqualityRightThen(Val(r), "===", LocalValue(r.s, 1, Units41))
Typeofjclcod4f_46(s, ctx) ==
  TypeofThen(Ok(s, LocalReference(2, TRUE, Units47, TRUE)))
Conditionaljclcod4f_47(s, ctx) ==
  LET r == Binaryjclcod4f_45(s, ctx) IN IF IsAbrupt(r) THEN r ELSE IF ToBooleanValue(Val(r)) THEN Ok(r.s, Str(Units40)) ELSE Typeofjclcod4f_46(r.s, ctx)
Assignjclcod4f_48(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units6, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Conditionaljclcod4f_47(t.s, ctx))
Statementsjclcod4f_49(s, ctx) ==
  LET q1 == StatementResult(Ifjclcod4f_36(s, ctx), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  LET q2 == StatementResult(Assignjclcod4f_37(q1.s, ctx), Val(q1)) IN IF IsAbrupt(q2) THEN q2 ELSE
  LET q3 == StatementResult(Declarejclcod4f_40(q2.s, ctx), Val(q2)) IN IF IsAbrupt(q3) THEN q3 ELSE
  LET q4 == StatementResult(Declarejclcod4f_44(q3.s, ctx), Val(q3)) IN IF IsAbrupt(q4) THEN q4 ELSE
  StatementResult(Assignjclcod4f_48(q4.s, ctx), Val(q4))
Bodyjclcod4f_6(s, f, ctx, args) ==
  LET bodyCtx == [ctx EXCEPT !.var = ctx.lex] IN
  Statementsjclcod4f_49(s, bodyCtx)
CodeRecordjclcod4f_6 == [id |-> CodeBasejclcod4f + 6, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 89, 272>>, naming |-> [naming |-> "static", sfi |-> Units8, inferred |-> Empty], bare |-> TRUE]
Arrowjclcod4f_50(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_6, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_51(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units8, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_50(l1.s, ctx, Str(Units8))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Units48 == <<4588, 55407, 34, 20>>
Calljclcod4f_56(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_38(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units48, Val(c).f, Val(c).this, Ok(c.s, <<>>), Units43)
Declarejclcod4f_57(s, ctx) ==
  LET l1 == Ok(s, LocalReference(1, TRUE, Units41, TRUE)) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), GetValueThen(Calljclcod4f_56(l1.s, ctx))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Memberjclcod4f_59(s, ctx) ==
  LET r == LocalValue(s, 1, Units41) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units49), TRUE, Empty))
Units50 == <<4588, 55407, 35, 24>>
Units51 == StringUnits("nodes.one")
Calljclcod4f_60(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_59(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units50, Val(c).f, Val(c).this, Argumentsjclcod4f_41(c.s, ctx), Units51)
Declarejclcod4f_61(s, ctx) ==
  LET l1 == Ok(s, LocalReference(2, TRUE, Units47, TRUE)) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), GetValueThen(Calljclcod4f_60(l1.s, ctx))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Statementsjclcod4f_66(s, ctx) ==
  LET q1 == StatementResult(Ifjclcod4f_36(s, ctx), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  LET q2 == StatementResult(Assignjclcod4f_37(q1.s, ctx), Val(q1)) IN IF IsAbrupt(q2) THEN q2 ELSE
  LET q3 == StatementResult(Declarejclcod4f_57(q2.s, ctx), Val(q2)) IN IF IsAbrupt(q3) THEN q3 ELSE
  LET q4 == StatementResult(Declarejclcod4f_61(q3.s, ctx), Val(q3)) IN IF IsAbrupt(q4) THEN q4 ELSE
  StatementResult(Assignjclcod4f_48(q4.s, ctx), Val(q4))
Bodyjclcod4f_7(s, f, ctx, args) ==
  LET bodyCtx == [ctx EXCEPT !.var = ctx.lex] IN
  Statementsjclcod4f_66(s, bodyCtx)
CodeRecordjclcod4f_7 == [id |-> CodeBasejclcod4f + 7, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 273, 455>>, naming |-> [naming |-> "static", sfi |-> Units9, inferred |-> Empty], bare |-> TRUE]
Arrowjclcod4f_67(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_7, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_68(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units9, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_67(l1.s, ctx, Str(Units9))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Units53 == <<4588, 55407, 42, 6>>
Calljclcod4f_73(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_72(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units53, Val(c).f, Val(c).this, Ok(c.s, <<Str(Units32)>>), Units54)
Memberjclcod4f_74(s, ctx) ==
  LET r == GetValueThen(Calljclcod4f_73(s, ctx)) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units55), TRUE, Empty))
Units56 == <<4588, 55407, 42, 26>>
Calljclcod4f_75(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_74(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallArgumentsAt(Units56, Val(c).f, Val(c).this, Ok(c.s, <<Str(Units10)>>))
Statementsjclcod4f_76(s, ctx) ==
  LET q1 == StatementResult(Ifjclcod4f_36(s, ctx), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  LET q2 == StatementResult(Assignjclcod4f_37(q1.s, ctx), Val(q1)) IN IF IsAbrupt(q2) THEN q2 ELSE
  StatementResult(GetValueThen(Calljclcod4f_75(q2.s, ctx)), Val(q2))
CodeRecordjclcod4f_8 == [id |-> CodeBasejclcod4f + 8, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 456, 542>>, naming |-> [naming |-> "static", sfi |-> Units10, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_77(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_8, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_78(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units10, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_77(l1.s, ctx, Str(Units10))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Binaryjclcod4f_79(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units6, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE EqualityRightThen(Val(r), "===", Ok(r.s, Str(Units40)))
CodeRecordjclcod4f_9 == [id |-> CodeBasejclcod4f + 9, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 543, 573>>, naming |-> [naming |-> "static", sfi |-> Units11, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_80(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_9, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_81(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units11, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_80(l1.s, ctx, Str(Units11))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Codejclcod4f_5(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  Statementsjclcod4f_32(i.s, i.ctx)
Codejclcod4f_6(s, f, ctx, args) ==
  LET r == Bodyjclcod4f_6([s EXCEPT !.frame = <<Empty, Empty>>], f, ctx, args) IN [r EXCEPT !.s.frame = s.frame]
Codejclcod4f_7(s, f, ctx, args) ==
  LET r == Bodyjclcod4f_7([s EXCEPT !.frame = <<Empty, Empty>>], f, ctx, args) IN [r EXCEPT !.s.frame = s.frame]
Codejclcod4f_8(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  Statementsjclcod4f_76(i.s, i.ctx)
Codejclcod4f_9(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  LET e == Binaryjclcod4f_79(i.s, i.ctx) IN IF IsAbrupt(e) THEN e ELSE Abrupt(e.s, Completion("return", Val(e), Empty))
VARIABLE heap
vars == <<heap>>
Step1(a) ==
  LET s == StepStart(a[1])
      converted == [s |-> s, args |-> <<>>]
  IN FaultActionOf(s, <<108, 105, 115, 116, 101, 110, 79, 110, 99, 101>>, converted, {})
listenOnce == heap' \in ApplyTo(Step1, <<heap>>)
Step2(a) ==
  LET s == StepStart(a[1])
      converted == [s |-> s, args |-> <<>>]
  IN FaultActionOf(s, <<108, 105, 115, 116, 101, 110, 79, 110, 101>>, converted, {})
listenOne == heap' \in ApplyTo(Step2, <<heap>>)
Step3(a) ==
  LET s == StepStart(a[1])
      converted == [s |-> s, args |-> <<>>]
  IN FaultActionOf(s, <<116, 97, 112>>, converted, {})
tap == heap' \in ApplyTo(Step3, <<heap>>)
Check4(a) ==
  LET converted == [s |-> StepStart(a[1]), args |-> <<>>]
  IN HoldsOf(converted.s, <<108, 105, 115, 116, 101, 110, 82, 101, 116, 117, 114, 110, 115, 67, 111, 108, 108, 101, 99, 116, 105, 111, 110>>, converted.args)
listenReturnsCollection == ApplyTo(Check4, <<heap>>)
InitialSet == ApplyTo(InitialStates, InitialState)
Init == heap \in InitialSet
Next == \/ listenOnce
        \/ listenOne
        \/ tap
Spec == /\ Init
        /\ [][Next]_vars
====