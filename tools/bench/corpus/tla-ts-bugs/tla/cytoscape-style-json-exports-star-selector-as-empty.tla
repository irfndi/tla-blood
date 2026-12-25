---- MODULE ProgramCode ----
EXTENDS ESRuntime, ESCanonical
CodeBasejclcod4f == 0
Units34 == StringUnits("0")
Units32 == StringUnits("a")
Units40 == <<1>>
Units52 == StringUnits("edge")
Units3 == StringUnits("cy")
Units31 == StringUnits("id")
Units38 == StringUnits("node")
Units33 == StringUnits("data")
Units5 == StringUnits("selector")
Units36 == StringUnits("elements")
Units41 == StringUnits("style")
Units43 == StringUnits("cy.style")
Units39 == StringUnits("opacity")
Units12 == StringUnits("console")
Units2 == StringUnits("cytoscape")
Units4 == StringUnits("steps")
Declarejclcod4f_26(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units4, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, Num([k |-> "int", neg |-> FALSE, i |-> 0, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Units49 == StringUnits("*")
Units16 == StringUnits("text")
Units35 == StringUnits("headless")
Memberjclcod4f_37(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units3, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units41), TRUE, Empty))
Units45 == StringUnits("json")
Units1 == StringUnits("hostConsole")
Units6 == StringUnits("exported")
Units7 == StringUnits("restyle")
Units8 == StringUnits("styleAll")
Units9 == StringUnits("styleNodes")
Units10 == StringUnits("styleEdges")
Units11 == StringUnits("exportKeepsSelector")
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
  ELSE PropertyValue(r.s, Val(r), Str(Units74), pos)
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
Arrayjclcod4f_21(s, ctx) ==
  LET a == ArrayCreate(s, 0, Intrinsic(s, "ArrayPrototype")) IN
  ArrayLiteralThen(Val(a), LET e1 == ArrayElementResult(Val(a), Str(Units34), Objectjclcod4f_20(a.s, ctx)) IN IF IsAbrupt(e1) THEN e1 ELSE
  Ok(e1.s, 1))
Objectjclcod4f_22(s, ctx) ==
  LET o == OrdinaryObjectCreate(s, Intrinsic(s, "ObjectPrototype")) IN
  LET p1 == CreateDataThen(Val(o), Str(Units35), Ok(o.s, True)) IN IF IsAbrupt(p1) THEN p1 ELSE
  LET p2 == CreateDataThen(Val(o), Str(Units36), Arrayjclcod4f_21(p1.s, ctx)) IN IF IsAbrupt(p2) THEN p2 ELSE
  Ok(p2.s, Val(o))
Argumentsjclcod4f_23(s, ctx) ==
  LET a1 == Objectjclcod4f_22(s, ctx) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units37 == <<4588, 55407, 11, 12>>
Calljclcod4f_24(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units2, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units37, Val(c), Undefined, Argumentsjclcod4f_23(c.s, ctx), Units2)
Declarejclcod4f_25(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units3, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), GetValueThen(Calljclcod4f_24(l1.s, ctx))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Declarejclcod4f_27(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units5, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, Str(Units38))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Declarejclcod4f_28(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units6, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, Str(Units38))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Binaryjclcod4f_29(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units4, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE RelationalRightThen(Val(r), ">=", Ok(r.s, Num([k |-> "int", neg |-> FALSE, i |-> 2, m |-> <<>>, e |-> 0])))
Ifjclcod4f_30(s, ctx) ==
  LET r == Binaryjclcod4f_29(s, ctx) IN IF IsAbrupt(r) THEN r ELSE IF ToBooleanValue(Val(r)) THEN UpdateEmptyThen(Undefined, Abrupt(r.s, Completion("return", Undefined, Empty))) ELSE Ok(r.s, Undefined)
Assignjclcod4f_31(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units4, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE LET old == GetValue(t.s, Val(t)) IN IF IsAbrupt(old) THEN old ELSE CompoundThen(Val(t), Val(old), "+", Ok(old.s, Num([k |-> "int", neg |-> FALSE, i |-> 1, m |-> <<>>, e |-> 0])))
Assignjclcod4f_32(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units5, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), LocalValue(t.s, 1, Units16))
Objectjclcod4f_33(s, ctx) ==
  LET o == OrdinaryObjectCreate(s, Intrinsic(s, "ObjectPrototype")) IN
  LET p1 == CreateDataThen(Val(o), Str(Units39), Ok(o.s, Num([k |-> "fin", neg |-> FALSE, i |-> 0, m |-> Units40, e |-> -1]))) IN IF IsAbrupt(p1) THEN p1 ELSE
  Ok(p1.s, Val(o))
Objectjclcod4f_34(s, ctx) ==
  LET o == OrdinaryObjectCreate(s, Intrinsic(s, "ObjectPrototype")) IN
  LET p1 == CreateDataThen(Val(o), Str(Units5), LocalValue(o.s, 1, Units16)) IN IF IsAbrupt(p1) THEN p1 ELSE
  LET p2 == CreateDataThen(Val(o), Str(Units41), Objectjclcod4f_33(p1.s, ctx)) IN IF IsAbrupt(p2) THEN p2 ELSE
  Ok(p2.s, Val(o))
Arrayjclcod4f_35(s, ctx) ==
  LET a == ArrayCreate(s, 0, Intrinsic(s, "ArrayPrototype")) IN
  ArrayLiteralThen(Val(a), LET e1 == ArrayElementResult(Val(a), Str(Units34), Objectjclcod4f_34(a.s, ctx)) IN IF IsAbrupt(e1) THEN e1 ELSE
  Ok(e1.s, 1))
Argumentsjclcod4f_36(s, ctx) ==
  LET a1 == Arrayjclcod4f_35(s, ctx) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units42 == <<4588, 55407, 23, 6>>
Calljclcod4f_38(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_37(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units42, Val(c).f, Val(c).this, Argumentsjclcod4f_36(c.s, ctx), Units43)
Units44 == <<4588, 55407, 24, 17>>
Calljclcod4f_40(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_37(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units44, Val(c).f, Val(c).this, Ok(c.s, <<>>), Units43)
Memberjclcod4f_41(s, ctx) ==
  LET r == GetValueThen(Calljclcod4f_40(s, ctx)) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units45), TRUE, Empty))
Units46 == <<4588, 55407, 24, 25>>
Calljclcod4f_42(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_41(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallArgumentsAt(Units46, Val(c).f, Val(c).this, Ok(c.s, <<>>))
Memberjclcod4f_43(s, ctx) ==
  LET r == GetValueThen(Calljclcod4f_42(s, ctx)) IN IF IsAbrupt(r) THEN r ELSE MemberKeyThen(Val(r), TRUE, Ok(r.s, Num([k |-> "int", neg |-> FALSE, i |-> 0, m |-> <<>>, e |-> 0])))
MemberValuejclcod4f_44(s, ctx, pos) ==
  LET r == GetValueThen(Memberjclcod4f_43(s, ctx)) IN IF IsAbrupt(r) THEN r ELSE PropertyValue(r.s, Val(r), Str(Units5), pos)
Units47 == <<4588, 55407, 24, 35>>
Assignjclcod4f_45(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units6, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), MemberValuejclcod4f_44(t.s, ctx, Units47))
Statementsjclcod4f_46(s, ctx) ==
  LET q1 == StatementResult(Ifjclcod4f_30(s, ctx), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  LET q2 == StatementResult(Assignjclcod4f_31(q1.s, ctx), Val(q1)) IN IF IsAbrupt(q2) THEN q2 ELSE
  LET q3 == StatementResult(Assignjclcod4f_32(q2.s, ctx), Val(q2)) IN IF IsAbrupt(q3) THEN q3 ELSE
  LET q4 == StatementResult(GetValueThen(Calljclcod4f_38(q3.s, ctx)), Val(q3)) IN IF IsAbrupt(q4) THEN q4 ELSE
  StatementResult(Assignjclcod4f_45(q4.s, ctx), Val(q4))
Bodyjclcod4f_5(s, f, ctx, args) ==
  LET bodyCtx == [ctx EXCEPT !.var = ctx.lex] IN
  Statementsjclcod4f_46(s, bodyCtx)
CodeRecordjclcod4f_5 == [id |-> CodeBasejclcod4f + 5, strict |-> TRUE, kind |-> "normal", length |-> 1, sourceText |-> <<300734575, 64, 246>>, naming |-> [naming |-> "static", sfi |-> Units7, inferred |-> Empty], bare |-> TRUE]
Arrowjclcod4f_47(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_5, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_48(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units7, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_47(l1.s, ctx, Str(Units7))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Units48 == <<4588, 55407, 28, 3>>
Calljclcod4f_49(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units7, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units48, Val(c), Undefined, Ok(c.s, <<Str(Units49)>>), Units7)
Statementsjclcod4f_50(s, ctx) ==
  StatementResult(GetValueThen(Calljclcod4f_49(s, ctx)), Empty)
CodeRecordjclcod4f_6 == [id |-> CodeBasejclcod4f + 6, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 247, 271>>, naming |-> [naming |-> "static", sfi |-> Units8, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_51(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_6, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_52(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units8, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_51(l1.s, ctx, Str(Units8))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Units50 == <<4588, 55407, 32, 3>>
Calljclcod4f_53(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units7, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units50, Val(c), Undefined, Ok(c.s, <<Str(Units38)>>), Units7)
Statementsjclcod4f_54(s, ctx) ==
  StatementResult(GetValueThen(Calljclcod4f_53(s, ctx)), Empty)
CodeRecordjclcod4f_7 == [id |-> CodeBasejclcod4f + 7, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 272, 299>>, naming |-> [naming |-> "static", sfi |-> Units9, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_55(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_7, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_56(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units9, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_55(l1.s, ctx, Str(Units9))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Units51 == <<4588, 55407, 36, 3>>
Calljclcod4f_57(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units7, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units51, Val(c), Undefined, Ok(c.s, <<Str(Units52)>>), Units7)
Statementsjclcod4f_58(s, ctx) ==
  StatementResult(GetValueThen(Calljclcod4f_57(s, ctx)), Empty)
CodeRecordjclcod4f_8 == [id |-> CodeBasejclcod4f + 8, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 300, 327>>, naming |-> [naming |-> "static", sfi |-> Units10, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_59(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_8, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_60(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units10, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_59(l1.s, ctx, Str(Units10))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Binaryjclcod4f_61(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units6, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE EqualityRightThen(Val(r), "===", IdentifierValue(r.s, ctx.lex, Units5, TRUE, <<>>))
CodeRecordjclcod4f_9 == [id |-> CodeBasejclcod4f + 9, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 328, 354>>, naming |-> [naming |-> "static", sfi |-> Units11, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_62(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_9, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_63(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units11, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_62(l1.s, ctx, Str(Units11))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Codejclcod4f_5(s, f, ctx, args) ==
  LET r == Bodyjclcod4f_5([s EXCEPT !.frame = <<Arg(args, 1)>>], f, ctx, args) IN [r EXCEPT !.s.frame = s.frame]
Codejclcod4f_6(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  Statementsjclcod4f_50(i.s, i.ctx)
Codejclcod4f_7(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  Statementsjclcod4f_54(i.s, i.ctx)
Codejclcod4f_8(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  Statementsjclcod4f_58(i.s, i.ctx)
Codejclcod4f_9(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  LET e == Binaryjclcod4f_61(i.s, i.ctx) IN IF IsAbrupt(e) THEN e ELSE Abrupt(e.s, Completion("return", Val(e), Empty))
VARIABLE heap
vars == <<heap>>
Step1(a) ==
  LET s == StepStart(a[1])
      converted == [s |-> s, args |-> <<>>]
  IN FaultActionOf(s, <<115, 116, 121, 108, 101, 65, 108, 108>>, converted, {})
styleAll == heap' \in ApplyTo(Step1, <<heap>>)
Step2(a) ==
  LET s == StepStart(a[1])
      converted == [s |-> s, args |-> <<>>]
  IN FaultActionOf(s, <<115, 116, 121, 108, 101, 78, 111, 100, 101, 115>>, converted, {})
styleNodes == heap' \in ApplyTo(Step2, <<heap>>)
Step3(a) ==
  LET s == StepStart(a[1])
      converted == [s |-> s, args |-> <<>>]
  IN FaultActionOf(s, <<115, 116, 121, 108, 101, 69, 100, 103, 101, 115>>, converted, {})
styleEdges == heap' \in ApplyTo(Step3, <<heap>>)
Check4(a) ==
  LET converted == [s |-> StepStart(a[1]), args |-> <<>>]
  IN HoldsOf(converted.s, <<101, 120, 112, 111, 114, 116, 75, 101, 101, 112, 115, 83, 101, 108, 101, 99, 116, 111, 114>>, converted.args)
exportKeepsSelector == ApplyTo(Check4, <<heap>>)
InitialSet == ApplyTo(InitialStates, InitialState)
Init == heap \in InitialSet
Next == \/ styleAll
        \/ styleNodes
        \/ styleEdges
Spec == /\ Init
        /\ [][Next]_vars
====