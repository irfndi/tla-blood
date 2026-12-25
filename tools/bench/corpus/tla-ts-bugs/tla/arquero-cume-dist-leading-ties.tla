---- MODULE ProgramCode ----
EXTENDS ESRuntime, ESCanonical
CodeBasejclcod4f == 0
LoopBasejclcod4f == 0
Units1 == StringUnits("0")
Units2 == StringUnits("1")
Units32 == StringUnits("length")
Units22 == StringUnits("i")
Units29 == StringUnits("push")
Units26 == StringUnits("value")
Units13 == StringUnits("cume_dist")
Units12 == StringUnits("windowFunctions")
Units9 == StringUnits("init")
Units15 == StringUnits("create")
Arrayjclcod4f_3(s, ctx) ==
  LET a == ArrayCreate(s, 0, Intrinsic(s, "ArrayPrototype")) IN
  ArrayLiteralThen(Val(a), Ok(a.s, 0))
Units36 == StringUnits("result")
Units6 == StringUnits("2")
Units8 == StringUnits("peers")
Declarejclcod4f_34(s, ctx) ==
  LET l1 == Ok(s, LocalReference(5, FALSE, Units22, TRUE)) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, Num([k |-> "int", neg |-> FALSE, i |-> 0, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Units23 == StringUnits("step")
Units3 == StringUnits("windowState")
Objectjclcod4f_1(s, ctx) ==
  LET o == OrdinaryObjectCreate(s, Intrinsic(s, "ObjectPrototype")) IN
  Ok(o.s, Val(o))
Arrayjclcod4f_2(s, ctx) ==
  LET a == ArrayCreate(s, 0, Intrinsic(s, "ArrayPrototype")) IN
  ArrayLiteralThen(Val(a), LET e1 == ArrayElementResult(Val(a), Str(Units1), Ok(a.s, Null)) IN IF IsAbrupt(e1) THEN e1 ELSE
  LET e2 == ArrayElementResult(Val(a), Str(Units2), Ok(e1.s, Null)) IN IF IsAbrupt(e2) THEN e2 ELSE
  Ok(e2.s, 2))
Argumentsjclcod4f_5(s, ctx) ==
  LET a1 == Objectjclcod4f_1(s, ctx) IN IF IsAbrupt(a1) THEN a1 ELSE
  LET a2 == Arrayjclcod4f_2(a1.s, ctx) IN IF IsAbrupt(a2) THEN a2 ELSE
  LET a4 == Arrayjclcod4f_3(a2.s, ctx) IN IF IsAbrupt(a4) THEN a4 ELSE
  LET a5 == Arrayjclcod4f_3(a4.s, ctx) IN IF IsAbrupt(a5) THEN a5 ELSE
  Ok(a5.s, <<Val(a1), Val(a2), False, Val(a4), Val(a5)>>)
Units4 == <<4588, 55407, 9, 17>>
Calljclcod4f_6(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units3, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units4, Val(c), Undefined, Argumentsjclcod4f_5(c.s, ctx), Units3)
Units5 == StringUnits("state")
Declarejclcod4f_7(s, ctx) ==
  LET l1 == Ok(s, LocalReference(2, TRUE, Units5, TRUE)) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), GetValueThen(Calljclcod4f_6(l1.s, ctx))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Units7 == StringUnits("3")
Arrayjclcod4f_8(s, ctx) ==
  LET a == ArrayCreate(s, 0, Intrinsic(s, "ArrayPrototype")) IN
  ArrayLiteralThen(Val(a), LET e1 == ArrayElementResult(Val(a), Str(Units1), Ok(a.s, Num([k |-> "int", neg |-> FALSE, i |-> 0, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(e1) THEN e1 ELSE
  LET e2 == ArrayElementResult(Val(a), Str(Units2), Ok(e1.s, Num([k |-> "int", neg |-> FALSE, i |-> 1, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(e2) THEN e2 ELSE
  LET e3 == ArrayElementResult(Val(a), Str(Units6), Ok(e2.s, Num([k |-> "int", neg |-> FALSE, i |-> 2, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(e3) THEN e3 ELSE
  LET e4 == ArrayElementResult(Val(a), Str(Units7), Ok(e3.s, Num([k |-> "int", neg |-> FALSE, i |-> 3, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(e4) THEN e4 ELSE
  Ok(e4.s, 4))
Argumentsjclcod4f_10(s, ctx) ==
  LET a1 == Arrayjclcod4f_8(s, ctx) IN IF IsAbrupt(a1) THEN a1 ELSE
  LET a2 == LocalValue(a1.s, 1, Units8) IN IF IsAbrupt(a2) THEN a2 ELSE
  LET a3 == Objectjclcod4f_1(a2.s, ctx) IN IF IsAbrupt(a3) THEN a3 ELSE
  Ok(a3.s, <<Val(a1), Val(a2), Val(a3), Num([k |-> "int", neg |-> FALSE, i |-> 0, m |-> <<>>, e |-> 0])>>)
Memberjclcod4f_11(s, ctx) ==
  LET r == LocalValue(s, 2, Units5) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units9), TRUE, Empty))
Units10 == <<4588, 55407, 10, 9>>
Units11 == StringUnits("state.init")
Calljclcod4f_12(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_11(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units10, Val(c).f, Val(c).this, Argumentsjclcod4f_10(c.s, ctx), Units11)
MemberValuejclcod4f_13(s, ctx, pos) ==
  LET r == IdentifierValue(s, ctx.lex, Units12, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE PropertyValue(r.s, Val(r), Str(Units13), pos)
Units14 == <<4588, 55407, 11, 32>>
Memberjclcod4f_14(s, ctx) ==
  LET r == MemberValuejclcod4f_13(s, ctx, Units14) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units15), TRUE, Empty))
Units16 == <<4588, 55407, 11, 42>>
Units17 == StringUnits("windowFunctions.cume_dist.create")
Calljclcod4f_15(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_14(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units16, Val(c).f, Val(c).this, Ok(c.s, <<>>), Units17)
Units18 == StringUnits("dist")
Declarejclcod4f_16(s, ctx) ==
  LET l1 == Ok(s, LocalReference(3, TRUE, Units18, TRUE)) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), GetValueThen(Calljclcod4f_15(l1.s, ctx))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Memberjclcod4f_17(s, ctx) ==
  LET r == LocalValue(s, 3, Units18) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units9), TRUE, Empty))
Units19 == <<4588, 55407, 12, 8>>
Units20 == StringUnits("dist.init")
Calljclcod4f_18(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_17(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units19, Val(c).f, Val(c).this, Ok(c.s, <<>>), Units20)
Units21 == StringUnits("values")
Declarejclcod4f_20(s, ctx) ==
  LET l1 == Ok(s, LocalReference(4, TRUE, Units21, TRUE)) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrayjclcod4f_3(l1.s, ctx)) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
LoopIdjclcod4f_1 == LoopBasejclcod4f + 1
Argumentsjclcod4f_21(s, ctx) ==
  LET a1 == LocalValue(s, 5, Units22) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Memberjclcod4f_22(s, ctx) ==
  LET r == LocalValue(s, 2, Units5) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units23), TRUE, Empty))
Units24 == <<4588, 55407, 15, 11>>
Units25 == StringUnits("state.step")
Calljclcod4f_23(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_22(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units24, Val(c).f, Val(c).this, Argumentsjclcod4f_21(c.s, ctx), Units25)
Argumentsjclcod4f_24(s, ctx) ==
  LET a1 == LocalValue(s, 2, Units5) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Memberjclcod4f_25(s, ctx) ==
  LET r == LocalValue(s, 3, Units18) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units26), TRUE, Empty))
Units27 == <<4588, 55407, 16, 22>>
Units28 == StringUnits("dist.value")
Calljclcod4f_26(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_25(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units27, Val(c).f, Val(c).this, Argumentsjclcod4f_24(c.s, ctx), Units28)
Argumentsjclcod4f_27(s, ctx) ==
  LET a1 == GetValueThen(Calljclcod4f_26(s, ctx)) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Memberjclcod4f_28(s, ctx) ==
  LET r == LocalValue(s, 4, Units21) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units29), TRUE, Empty))
Units30 == <<4588, 55407, 16, 12>>
Units31 == StringUnits("values.push")
Calljclcod4f_29(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_28(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units30, Val(c).f, Val(c).this, Argumentsjclcod4f_27(c.s, ctx), Units31)
Statementsjclcod4f_30(s, ctx) ==
  LET q1 == StatementResult(GetValueThen(Calljclcod4f_23(s, ctx)), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  StatementResult(GetValueThen(Calljclcod4f_29(q1.s, ctx)), Val(q1))
MemberValuejclcod4f_31(s, ctx, pos) ==
  LET r == LocalValue(s, 1, Units8) IN IF IsAbrupt(r) THEN r ELSE PropertyValue(r.s, Val(r), Str(Units32), pos)
Units33 == <<4588, 55407, 14, 29>>
Binaryjclcod4f_32(s, ctx) ==
  LET r == LocalValue(s, 5, Units22) IN IF IsAbrupt(r) THEN r ELSE RelationalRightThen(Val(r), "<", MemberValuejclcod4f_31(r.s, ctx, Units33))
Updatejclcod4f_33(s, ctx) ==
  UpdateValueThen(TRUE, TRUE, Ok(s, LocalReference(5, FALSE, Units22, TRUE)))
Forjclcod4f_35(s, ctx) ==
  BreakTargetThen(ForDeclarationThen(ctx, [id |-> LoopIdjclcod4f_1, labels |-> {}, lets |-> <<>>], Declarejclcod4f_34([s EXCEPT !.frame[5] = Empty], ctx)))
Statementsjclcod4f_36(s, ctx) ==
  LET q1 == StatementResult(Declarejclcod4f_7(s, ctx), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  LET q2 == StatementResult(GetValueThen(Calljclcod4f_12(q1.s, ctx)), Val(q1)) IN IF IsAbrupt(q2) THEN q2 ELSE
  LET q3 == StatementResult(Declarejclcod4f_16(q2.s, ctx), Val(q2)) IN IF IsAbrupt(q3) THEN q3 ELSE
  LET q4 == StatementResult(GetValueThen(Calljclcod4f_18(q3.s, ctx)), Val(q3)) IN IF IsAbrupt(q4) THEN q4 ELSE
  LET q5 == StatementResult(Declarejclcod4f_20(q4.s, ctx), Val(q4)) IN IF IsAbrupt(q5) THEN q5 ELSE
  LET q6 == StatementResult(Forjclcod4f_35(q5.s, ctx), Val(q5)) IN IF IsAbrupt(q6) THEN q6 ELSE
  StatementResult(ReturnValueThen(LocalValue(q6.s, 4, Units21)), Val(q6))
Bodyjclcod4f_1(s, f, ctx, args) ==
  LET bodyCtx == [ctx EXCEPT !.var = ctx.lex] IN
  Statementsjclcod4f_36(s, bodyCtx)
Units34 == StringUnits("shares")
CodeRecordjclcod4f_1 == [id |-> CodeBasejclcod4f + 1, strict |-> TRUE, kind |-> "normal", length |-> 1, sourceText |-> <<300734575, 1, 346>>, naming |-> [naming |-> "static", sfi |-> Units34, inferred |-> Empty], bare |-> TRUE]
Instantiatejclcod4f_37(s, ctx) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_1, FALSE, ctx.lex, ctx.priv) IN Ok(GiveFunctionPrototype(SetFunctionName(f.s, f.v, Str(Units34), <<>>), "FunctionDeclaration", f.v), f.v)
Units35 == StringUnits("tested")
Units37 == StringUnits("expected")
Units38 == StringUnits("leadingTie")
Units39 == StringUnits("interiorTie")
Units40 == StringUnits("cumulativeShares")
Declarejclcod4f_39(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units35, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, False)) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Declarejclcod4f_40(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units36, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, Str(<<>>))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Declarejclcod4f_41(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units37, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, Str(<<>>))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Assignjclcod4f_42(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units35, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Ok(t.s, True))
Arrayjclcod4f_43(s, ctx) ==
  LET a == ArrayCreate(s, 0, Intrinsic(s, "ArrayPrototype")) IN
  ArrayLiteralThen(Val(a), LET e1 == ArrayElementResult(Val(a), Str(Units1), Ok(a.s, Num([k |-> "int", neg |-> FALSE, i |-> 0, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(e1) THEN e1 ELSE
  LET e2 == ArrayElementResult(Val(a), Str(Units2), Ok(e1.s, Num([k |-> "int", neg |-> FALSE, i |-> 0, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(e2) THEN e2 ELSE
  LET e3 == ArrayElementResult(Val(a), Str(Units6), Ok(e2.s, Num([k |-> "int", neg |-> FALSE, i |-> 1, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(e3) THEN e3 ELSE
  LET e4 == ArrayElementResult(Val(a), Str(Units7), Ok(e3.s, Num([k |-> "int", neg |-> FALSE, i |-> 2, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(e4) THEN e4 ELSE
  Ok(e4.s, 4))
Argumentsjclcod4f_44(s, ctx) ==
  LET a1 == Arrayjclcod4f_43(s, ctx) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units41 == <<4588, 55407, 23, 19>>
Calljclcod4f_45(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units34, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units41, Val(c), Undefined, Argumentsjclcod4f_44(c.s, ctx), Units34)
Argumentsjclcod4f_46(s, ctx) ==
  LET a1 == GetValueThen(Calljclcod4f_45(s, ctx)) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units42 == StringUnits("String")
Units43 == <<4588, 55407, 23, 12>>
Calljclcod4f_47(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units42, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units43, Val(c), Undefined, Argumentsjclcod4f_46(c.s, ctx), Units42)
Assignjclcod4f_48(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units36, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), GetValueThen(Calljclcod4f_47(t.s, ctx)))
Units44 == StringUnits("0.5,0.5,0.75,1")
Assignjclcod4f_49(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units37, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Ok(t.s, Str(Units44)))
Statementsjclcod4f_50(s, ctx) ==
  LET q1 == StatementResult(Assignjclcod4f_42(s, ctx), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  LET q2 == StatementResult(Assignjclcod4f_48(q1.s, ctx), Val(q1)) IN IF IsAbrupt(q2) THEN q2 ELSE
  StatementResult(Assignjclcod4f_49(q2.s, ctx), Val(q2))
CodeRecordjclcod4f_2 == [id |-> CodeBasejclcod4f + 2, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 347, 444>>, naming |-> [naming |-> "static", sfi |-> Units38, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_51(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_2, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_52(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units38, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_51(l1.s, ctx, Str(Units38))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Arrayjclcod4f_54(s, ctx) ==
  LET a == ArrayCreate(s, 0, Intrinsic(s, "ArrayPrototype")) IN
  ArrayLiteralThen(Val(a), LET e1 == ArrayElementResult(Val(a), Str(Units1), Ok(a.s, Num([k |-> "int", neg |-> FALSE, i |-> 0, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(e1) THEN e1 ELSE
  LET e2 == ArrayElementResult(Val(a), Str(Units2), Ok(e1.s, Num([k |-> "int", neg |-> FALSE, i |-> 1, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(e2) THEN e2 ELSE
  LET e3 == ArrayElementResult(Val(a), Str(Units6), Ok(e2.s, Num([k |-> "int", neg |-> FALSE, i |-> 1, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(e3) THEN e3 ELSE
  LET e4 == ArrayElementResult(Val(a), Str(Units7), Ok(e3.s, Num([k |-> "int", neg |-> FALSE, i |-> 2, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(e4) THEN e4 ELSE
  Ok(e4.s, 4))
Argumentsjclcod4f_55(s, ctx) ==
  LET a1 == Arrayjclcod4f_54(s, ctx) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units45 == <<4588, 55407, 29, 19>>
Calljclcod4f_56(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units34, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units45, Val(c), Undefined, Argumentsjclcod4f_55(c.s, ctx), Units34)
Argumentsjclcod4f_57(s, ctx) ==
  LET a1 == GetValueThen(Calljclcod4f_56(s, ctx)) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units46 == <<4588, 55407, 29, 12>>
Calljclcod4f_58(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units42, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units46, Val(c), Undefined, Argumentsjclcod4f_57(c.s, ctx), Units42)
Assignjclcod4f_59(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units36, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), GetValueThen(Calljclcod4f_58(t.s, ctx)))
Units47 == StringUnits("0.25,0.75,0.75,1")
Assignjclcod4f_60(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units37, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Ok(t.s, Str(Units47)))
Statementsjclcod4f_61(s, ctx) ==
  LET q1 == StatementResult(Assignjclcod4f_42(s, ctx), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  LET q2 == StatementResult(Assignjclcod4f_59(q1.s, ctx), Val(q1)) IN IF IsAbrupt(q2) THEN q2 ELSE
  StatementResult(Assignjclcod4f_60(q2.s, ctx), Val(q2))
CodeRecordjclcod4f_3 == [id |-> CodeBasejclcod4f + 3, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 445, 544>>, naming |-> [naming |-> "static", sfi |-> Units39, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_62(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_3, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_63(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units39, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_62(l1.s, ctx, Str(Units39))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Unaryjclcod4f_64(s, ctx) ==
  UnaryThen("!", IdentifierValue(s, ctx.lex, Units35, TRUE, <<>>))
Binaryjclcod4f_65(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units36, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE EqualityRightThen(Val(r), "===", IdentifierValue(r.s, ctx.lex, Units37, TRUE, <<>>))
Logicaljclcod4f_66(s, ctx) ==
  LET r == Unaryjclcod4f_64(s, ctx) IN IF IsAbrupt(r) THEN r ELSE IF ToBooleanValue(Val(r)) THEN r ELSE Binaryjclcod4f_65(r.s, ctx)
CodeRecordjclcod4f_4 == [id |-> CodeBasejclcod4f + 4, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 545, 580>>, naming |-> [naming |-> "static", sfi |-> Units40, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_67(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_4, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_68(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units40, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_67(l1.s, ctx, Str(Units40))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Codejclcod4f_1(s, f, ctx, args) ==
  LET r == Bodyjclcod4f_1([s EXCEPT !.frame = <<Arg(args, 1), Empty, Empty, Empty, Empty>>], f, ctx, args) IN [r EXCEPT !.s.frame = s.frame]
Codejclcod4f_2(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  Statementsjclcod4f_50(i.s, i.ctx)
Codejclcod4f_3(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  Statementsjclcod4f_61(i.s, i.ctx)
Codejclcod4f_4(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  LET e == Logicaljclcod4f_66(i.s, i.ctx) IN IF IsAbrupt(e) THEN e ELSE Abrupt(e.s, Completion("return", Val(e), Empty))
Loopjclcod4f_1(s, ctx, loop, v) ==
  LET r == Binaryjclcod4f_32(s, ctx) IN IF IsAbrupt(r) THEN r ELSE IF ~ToBooleanValue(Val(r)) THEN Ok(r.s, v) ELSE LET b == Statementsjclcod4f_30(r.s, ctx) IN IF IterationEnd(b, loop.labels, v) # Empty THEN IterationEnd(b, loop.labels, v) ELSE LET p == CreatePerIterationEnvironment(b.s, ctx, loop.lets) IN IF IsAbrupt(p) THEN p ELSE ForIncrementThen(Val(p), loop, NextIterationValue(b.c, v), Updatejclcod4f_33(p.s, Val(p)))
VARIABLE heap
vars == <<heap>>
Step1(a) ==
  LET s == StepStart(a[1])
      converted == [s |-> s, args |-> <<>>]
  IN FaultActionOf(s, <<108, 101, 97, 100, 105, 110, 103, 84, 105, 101>>, converted, {})
leadingTie == heap' \in ApplyTo(Step1, <<heap>>)
Step2(a) ==
  LET s == StepStart(a[1])
      converted == [s |-> s, args |-> <<>>]
  IN FaultActionOf(s, <<105, 110, 116, 101, 114, 105, 111, 114, 84, 105, 101>>, converted, {})
interiorTie == heap' \in ApplyTo(Step2, <<heap>>)
Check3(a) ==
  LET converted == [s |-> StepStart(a[1]), args |-> <<>>]
  IN HoldsOf(converted.s, <<99, 117, 109, 117, 108, 97, 116, 105, 118, 101, 83, 104, 97, 114, 101, 115>>, converted.args)
cumulativeShares == ApplyTo(Check3, <<heap>>)
InitialSet == ApplyTo(InitialStates, InitialState)
Init == heap \in InitialSet
Next == \/ leadingTie
        \/ interiorTie
Spec == /\ Init
        /\ [][Next]_vars
====