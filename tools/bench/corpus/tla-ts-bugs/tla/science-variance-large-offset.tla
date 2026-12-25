---- MODULE ProgramCode ----
EXTENDS ESRuntime, ESCanonical
CodeBasejclcod4f == 6
Units10 == StringUnits("x")
Units49 == StringUnits("variance")
Units66 == StringUnits("0")
Units68 == StringUnits("1")
Units70 == StringUnits("2")
Units72 == StringUnits("3")
Units76 == StringUnits("tested")
Units77 == StringUnits("result")
Units78 == StringUnits("expected")
Units79 == StringUnits("laterFirst")
Units80 == StringUnits("earlierFirst")
Units81 == StringUnits("relativeTimes")
Units82 == StringUnits("largeOutlier")
Units83 == StringUnits("tinySpread")
Units84 == StringUnits("threeReadings")
Units85 == StringUnits("varianceMatchesSpread")
Declarejclcod4f_2(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units76, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, False)) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Declarejclcod4f_3(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units77, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, Str(<<>>))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Declarejclcod4f_4(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units78, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, Str(<<>>))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Units86 == StringUnits("t")
Declarejclcod4f_5(s, ctx) ==
  LET l1 == Ok(s, LocalReference(1, TRUE, Units86, TRUE)) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, Num([k |-> "fin", neg |-> FALSE, i |-> 0, m |-> <<24697, 20768, 96>>, e |-> 14]))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Assignjclcod4f_6(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units76, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Ok(t.s, True))
Units87 == <<1>>
Binaryjclcod4f_7(s, ctx) ==
  LET r == LocalValue(s, 1, Units86) IN IF IsAbrupt(r) THEN r ELSE BinaryRightThen(Val(r), "+", Ok(r.s, Num([k |-> "fin", neg |-> FALSE, i |-> 0, m |-> Units87, e |-> -2])))
Arrayjclcod4f_8(s, ctx) ==
  LET a == ArrayCreate(s, 0, Intrinsic(s, "ArrayPrototype")) IN
  ArrayLiteralThen(Val(a), LET e1 == ArrayElementResult(Val(a), Str(Units66), Binaryjclcod4f_7(a.s, ctx)) IN IF IsAbrupt(e1) THEN e1 ELSE
  LET e2 == ArrayElementResult(Val(a), Str(Units68), LocalValue(e1.s, 1, Units86)) IN IF IsAbrupt(e2) THEN e2 ELSE
  Ok(e2.s, 2))
Argumentsjclcod4f_9(s, ctx) ==
  LET a1 == Arrayjclcod4f_8(s, ctx) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units88 == <<4588, 55407, 10, 19>>
Calljclcod4f_10(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units49, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units88, Val(c), Undefined, Argumentsjclcod4f_9(c.s, ctx), Units49)
Argumentsjclcod4f_11(s, ctx) ==
  LET a1 == GetValueThen(Calljclcod4f_10(s, ctx)) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units89 == StringUnits("String")
Units90 == <<4588, 55407, 10, 12>>
Calljclcod4f_12(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units89, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units90, Val(c), Undefined, Argumentsjclcod4f_11(c.s, ctx), Units89)
Assignjclcod4f_13(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units77, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), GetValueThen(Calljclcod4f_12(t.s, ctx)))
Units91 == StringUnits("0.03125")
Assignjclcod4f_14(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units78, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Ok(t.s, Str(Units91)))
Statementsjclcod4f_15(s, ctx) ==
  LET q1 == StatementResult(Declarejclcod4f_5(s, ctx), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  LET q2 == StatementResult(Assignjclcod4f_6(q1.s, ctx), Val(q1)) IN IF IsAbrupt(q2) THEN q2 ELSE
  LET q3 == StatementResult(Assignjclcod4f_13(q2.s, ctx), Val(q2)) IN IF IsAbrupt(q3) THEN q3 ELSE
  StatementResult(Assignjclcod4f_14(q3.s, ctx), Val(q3))
Bodyjclcod4f_1(s, f, ctx, args) ==
  LET bodyCtx == [ctx EXCEPT !.var = ctx.lex] IN
  Statementsjclcod4f_15(s, bodyCtx)
CodeRecordjclcod4f_1 == [id |-> CodeBasejclcod4f + 1, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 1, 124>>, naming |-> [naming |-> "static", sfi |-> Units79, inferred |-> Empty], bare |-> TRUE]
Arrowjclcod4f_16(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_1, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_17(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units79, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_16(l1.s, ctx, Str(Units79))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Arrayjclcod4f_21(s, ctx) ==
  LET a == ArrayCreate(s, 0, Intrinsic(s, "ArrayPrototype")) IN
  ArrayLiteralThen(Val(a), LET e1 == ArrayElementResult(Val(a), Str(Units66), LocalValue(a.s, 1, Units86)) IN IF IsAbrupt(e1) THEN e1 ELSE
  LET e2 == ArrayElementResult(Val(a), Str(Units68), Binaryjclcod4f_7(e1.s, ctx)) IN IF IsAbrupt(e2) THEN e2 ELSE
  Ok(e2.s, 2))
Argumentsjclcod4f_22(s, ctx) ==
  LET a1 == Arrayjclcod4f_21(s, ctx) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units92 == <<4588, 55407, 17, 19>>
Calljclcod4f_23(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units49, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units92, Val(c), Undefined, Argumentsjclcod4f_22(c.s, ctx), Units49)
Argumentsjclcod4f_24(s, ctx) ==
  LET a1 == GetValueThen(Calljclcod4f_23(s, ctx)) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units93 == <<4588, 55407, 17, 12>>
Calljclcod4f_25(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units89, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units93, Val(c), Undefined, Argumentsjclcod4f_24(c.s, ctx), Units89)
Assignjclcod4f_26(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units77, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), GetValueThen(Calljclcod4f_25(t.s, ctx)))
Statementsjclcod4f_28(s, ctx) ==
  LET q1 == StatementResult(Declarejclcod4f_5(s, ctx), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  LET q2 == StatementResult(Assignjclcod4f_6(q1.s, ctx), Val(q1)) IN IF IsAbrupt(q2) THEN q2 ELSE
  LET q3 == StatementResult(Assignjclcod4f_26(q2.s, ctx), Val(q2)) IN IF IsAbrupt(q3) THEN q3 ELSE
  StatementResult(Assignjclcod4f_14(q3.s, ctx), Val(q3))
Bodyjclcod4f_2(s, f, ctx, args) ==
  LET bodyCtx == [ctx EXCEPT !.var = ctx.lex] IN
  Statementsjclcod4f_28(s, bodyCtx)
CodeRecordjclcod4f_2 == [id |-> CodeBasejclcod4f + 2, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 125, 248>>, naming |-> [naming |-> "static", sfi |-> Units80, inferred |-> Empty], bare |-> TRUE]
Arrowjclcod4f_29(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_2, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_30(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units80, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_29(l1.s, ctx, Str(Units80))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Arrayjclcod4f_32(s, ctx) ==
  LET a == ArrayCreate(s, 0, Intrinsic(s, "ArrayPrototype")) IN
  ArrayLiteralThen(Val(a), LET e1 == ArrayElementResult(Val(a), Str(Units66), Ok(a.s, Num([k |-> "fin", neg |-> FALSE, i |-> 0, m |-> Units87, e |-> -2]))) IN IF IsAbrupt(e1) THEN e1 ELSE
  LET e2 == ArrayElementResult(Val(a), Str(Units68), Ok(e1.s, Num([k |-> "int", neg |-> FALSE, i |-> 0, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(e2) THEN e2 ELSE
  Ok(e2.s, 2))
Argumentsjclcod4f_33(s, ctx) ==
  LET a1 == Arrayjclcod4f_32(s, ctx) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units94 == <<4588, 55407, 23, 19>>
Calljclcod4f_34(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units49, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units94, Val(c), Undefined, Argumentsjclcod4f_33(c.s, ctx), Units49)
Argumentsjclcod4f_35(s, ctx) ==
  LET a1 == GetValueThen(Calljclcod4f_34(s, ctx)) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units95 == <<4588, 55407, 23, 12>>
Calljclcod4f_36(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units89, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units95, Val(c), Undefined, Argumentsjclcod4f_35(c.s, ctx), Units89)
Assignjclcod4f_37(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units77, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), GetValueThen(Calljclcod4f_36(t.s, ctx)))
Statementsjclcod4f_39(s, ctx) ==
  LET q1 == StatementResult(Assignjclcod4f_6(s, ctx), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  LET q2 == StatementResult(Assignjclcod4f_37(q1.s, ctx), Val(q1)) IN IF IsAbrupt(q2) THEN q2 ELSE
  StatementResult(Assignjclcod4f_14(q2.s, ctx), Val(q2))
CodeRecordjclcod4f_3 == [id |-> CodeBasejclcod4f + 3, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 249, 338>>, naming |-> [naming |-> "static", sfi |-> Units81, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_40(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_3, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_41(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units81, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_40(l1.s, ctx, Str(Units81))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Units96 == <<9813, 26712, 27893, 110>>
Arrayjclcod4f_43(s, ctx) ==
  LET a == ArrayCreate(s, 0, Intrinsic(s, "ArrayPrototype")) IN
  ArrayLiteralThen(Val(a), LET e1 == ArrayElementResult(Val(a), Str(Units66), Ok(a.s, Num([k |-> "fin", neg |-> FALSE, i |-> 0, m |-> Units96, e |-> 462]))) IN IF IsAbrupt(e1) THEN e1 ELSE
  LET e2 == ArrayElementResult(Val(a), Str(Units68), Ok(e1.s, Num([k |-> "int", neg |-> FALSE, i |-> 0, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(e2) THEN e2 ELSE
  LET e3 == ArrayElementResult(Val(a), Str(Units70), Ok(e2.s, Num([k |-> "int", neg |-> FALSE, i |-> 0, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(e3) THEN e3 ELSE
  LET e4 == ArrayElementResult(Val(a), Str(Units72), Ok(e3.s, Num([k |-> "int", neg |-> FALSE, i |-> 0, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(e4) THEN e4 ELSE
  LET e5 == ArrayElementResult(Val(a), Str(<<52>>), Ok(e4.s, Num([k |-> "int", neg |-> FALSE, i |-> 0, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(e5) THEN e5 ELSE
  LET e6 == ArrayElementResult(Val(a), Str(<<53>>), Ok(e5.s, Num([k |-> "int", neg |-> FALSE, i |-> 0, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(e6) THEN e6 ELSE
  LET e7 == ArrayElementResult(Val(a), Str(<<54>>), Ok(e6.s, Num([k |-> "int", neg |-> FALSE, i |-> 0, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(e7) THEN e7 ELSE
  LET e8 == ArrayElementResult(Val(a), Str(<<55>>), Ok(e7.s, Num([k |-> "int", neg |-> FALSE, i |-> 0, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(e8) THEN e8 ELSE
  LET e9 == ArrayElementResult(Val(a), Str(<<56>>), Ok(e8.s, Num([k |-> "int", neg |-> FALSE, i |-> 0, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(e9) THEN e9 ELSE
  LET e10 == ArrayElementResult(Val(a), Str(<<57>>), Ok(e9.s, Num([k |-> "int", neg |-> FALSE, i |-> 0, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(e10) THEN e10 ELSE
  LET e11 == ArrayElementResult(Val(a), Str(<<49, 48>>), Ok(e10.s, Num([k |-> "int", neg |-> FALSE, i |-> 0, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(e11) THEN e11 ELSE
  LET e12 == ArrayElementResult(Val(a), Str(<<49, 49>>), Ok(e11.s, Num([k |-> "int", neg |-> FALSE, i |-> 0, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(e12) THEN e12 ELSE
  Ok(e12.s, 12))
Argumentsjclcod4f_44(s, ctx) ==
  LET a1 == Arrayjclcod4f_43(s, ctx) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units97 == <<4588, 55407, 29, 19>>
Calljclcod4f_45(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units49, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units97, Val(c), Undefined, Argumentsjclcod4f_44(c.s, ctx), Units49)
Argumentsjclcod4f_46(s, ctx) ==
  LET a1 == GetValueThen(Calljclcod4f_45(s, ctx)) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units98 == <<4588, 55407, 29, 12>>
Calljclcod4f_47(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units89, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units98, Val(c), Undefined, Argumentsjclcod4f_46(c.s, ctx), Units89)
Assignjclcod4f_48(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units77, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), GetValueThen(Calljclcod4f_47(t.s, ctx)))
Units99 == StringUnits("1.7976931348623157e+308")
Assignjclcod4f_49(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units78, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Ok(t.s, Str(Units99)))
Statementsjclcod4f_50(s, ctx) ==
  LET q1 == StatementResult(Assignjclcod4f_6(s, ctx), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  LET q2 == StatementResult(Assignjclcod4f_48(q1.s, ctx), Val(q1)) IN IF IsAbrupt(q2) THEN q2 ELSE
  StatementResult(Assignjclcod4f_49(q2.s, ctx), Val(q2))
CodeRecordjclcod4f_4 == [id |-> CodeBasejclcod4f + 4, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 339, 491>>, naming |-> [naming |-> "static", sfi |-> Units82, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_51(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_4, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_52(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units82, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_51(l1.s, ctx, Str(Units82))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Unaryjclcod4f_53(s, ctx) ==
  UnaryThen("-", Ok(s, Num([k |-> "int", neg |-> FALSE, i |-> 486, m |-> <<>>, e |-> 0])))
Binaryjclcod4f_54(s, ctx) ==
  LET r == Ok(s, Num([k |-> "int", neg |-> FALSE, i |-> 2, m |-> <<>>, e |-> 0])) IN IF IsAbrupt(r) THEN r ELSE BinaryRightThen(Val(r), "**", Unaryjclcod4f_53(r.s, ctx))
Declarejclcod4f_55(s, ctx) ==
  LET l1 == Ok(s, LocalReference(1, TRUE, Units10, TRUE)) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Binaryjclcod4f_54(l1.s, ctx)) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Unaryjclcod4f_56(s, ctx) ==
  UnaryThen("-", Ok(s, Num([k |-> "int", neg |-> FALSE, i |-> 538, m |-> <<>>, e |-> 0])))
Binaryjclcod4f_57(s, ctx) ==
  LET r == Ok(s, Num([k |-> "int", neg |-> FALSE, i |-> 2, m |-> <<>>, e |-> 0])) IN IF IsAbrupt(r) THEN r ELSE BinaryRightThen(Val(r), "**", Unaryjclcod4f_56(r.s, ctx))
Binaryjclcod4f_58(s, ctx) ==
  LET r == Ok(s, Num([k |-> "int", neg |-> FALSE, i |-> 3, m |-> <<>>, e |-> 0])) IN IF IsAbrupt(r) THEN r ELSE BinaryRightThen(Val(r), "*", Binaryjclcod4f_57(r.s, ctx))
Binaryjclcod4f_59(s, ctx) ==
  LET r == LocalValue(s, 1, Units10) IN IF IsAbrupt(r) THEN r ELSE BinaryRightThen(Val(r), "+", Binaryjclcod4f_58(r.s, ctx))
Units100 == StringUnits("y")
Declarejclcod4f_60(s, ctx) ==
  LET l1 == Ok(s, LocalReference(2, TRUE, Units100, TRUE)) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Binaryjclcod4f_59(l1.s, ctx)) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Arrayjclcod4f_62(s, ctx) ==
  LET a == ArrayCreate(s, 0, Intrinsic(s, "ArrayPrototype")) IN
  ArrayLiteralThen(Val(a), LET e1 == ArrayElementResult(Val(a), Str(Units66), LocalValue(a.s, 2, Units100)) IN IF IsAbrupt(e1) THEN e1 ELSE
  LET e2 == ArrayElementResult(Val(a), Str(Units68), LocalValue(e1.s, 1, Units10)) IN IF IsAbrupt(e2) THEN e2 ELSE
  LET e3 == ArrayElementResult(Val(a), Str(Units70), LocalValue(e2.s, 2, Units100)) IN IF IsAbrupt(e3) THEN e3 ELSE
  Ok(e3.s, 3))
Argumentsjclcod4f_63(s, ctx) ==
  LET a1 == Arrayjclcod4f_62(s, ctx) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units101 == <<4588, 55407, 37, 19>>
Calljclcod4f_64(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units49, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units101, Val(c), Undefined, Argumentsjclcod4f_63(c.s, ctx), Units49)
Argumentsjclcod4f_65(s, ctx) ==
  LET a1 == GetValueThen(Calljclcod4f_64(s, ctx)) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units102 == <<4588, 55407, 37, 12>>
Calljclcod4f_66(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units89, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units102, Val(c), Undefined, Argumentsjclcod4f_65(c.s, ctx), Units89)
Assignjclcod4f_67(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units77, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), GetValueThen(Calljclcod4f_66(t.s, ctx)))
Units103 == StringUnits("5e-324")
Assignjclcod4f_68(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units78, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Ok(t.s, Str(Units103)))
Statementsjclcod4f_69(s, ctx) ==
  LET q1 == StatementResult(Declarejclcod4f_55(s, ctx), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  LET q2 == StatementResult(Declarejclcod4f_60(q1.s, ctx), Val(q1)) IN IF IsAbrupt(q2) THEN q2 ELSE
  LET q3 == StatementResult(Assignjclcod4f_6(q2.s, ctx), Val(q2)) IN IF IsAbrupt(q3) THEN q3 ELSE
  LET q4 == StatementResult(Assignjclcod4f_67(q3.s, ctx), Val(q3)) IN IF IsAbrupt(q4) THEN q4 ELSE
  StatementResult(Assignjclcod4f_68(q4.s, ctx), Val(q4))
Bodyjclcod4f_5(s, f, ctx, args) ==
  LET bodyCtx == [ctx EXCEPT !.var = ctx.lex] IN
  Statementsjclcod4f_69(s, bodyCtx)
CodeRecordjclcod4f_5 == [id |-> CodeBasejclcod4f + 5, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 492, 634>>, naming |-> [naming |-> "static", sfi |-> Units83, inferred |-> Empty], bare |-> TRUE]
Arrowjclcod4f_70(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_5, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_71(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units83, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_70(l1.s, ctx, Str(Units83))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Arrayjclcod4f_73(s, ctx) ==
  LET a == ArrayCreate(s, 0, Intrinsic(s, "ArrayPrototype")) IN
  ArrayLiteralThen(Val(a), LET e1 == ArrayElementResult(Val(a), Str(Units66), Ok(a.s, Num([k |-> "int", neg |-> FALSE, i |-> 1, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(e1) THEN e1 ELSE
  LET e2 == ArrayElementResult(Val(a), Str(Units68), Ok(e1.s, Num([k |-> "int", neg |-> FALSE, i |-> 2, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(e2) THEN e2 ELSE
  LET e3 == ArrayElementResult(Val(a), Str(Units70), Ok(e2.s, Num([k |-> "int", neg |-> FALSE, i |-> 3, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(e3) THEN e3 ELSE
  Ok(e3.s, 3))
Argumentsjclcod4f_74(s, ctx) ==
  LET a1 == Arrayjclcod4f_73(s, ctx) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units104 == <<4588, 55407, 43, 19>>
Calljclcod4f_75(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units49, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units104, Val(c), Undefined, Argumentsjclcod4f_74(c.s, ctx), Units49)
Argumentsjclcod4f_76(s, ctx) ==
  LET a1 == GetValueThen(Calljclcod4f_75(s, ctx)) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units105 == <<4588, 55407, 43, 12>>
Calljclcod4f_77(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units89, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units105, Val(c), Undefined, Argumentsjclcod4f_76(c.s, ctx), Units89)
Assignjclcod4f_78(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units77, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), GetValueThen(Calljclcod4f_77(t.s, ctx)))
Assignjclcod4f_79(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units78, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Ok(t.s, Str(Units68)))
Statementsjclcod4f_80(s, ctx) ==
  LET q1 == StatementResult(Assignjclcod4f_6(s, ctx), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  LET q2 == StatementResult(Assignjclcod4f_78(q1.s, ctx), Val(q1)) IN IF IsAbrupt(q2) THEN q2 ELSE
  StatementResult(Assignjclcod4f_79(q2.s, ctx), Val(q2))
CodeRecordjclcod4f_6 == [id |-> CodeBasejclcod4f + 6, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 635, 718>>, naming |-> [naming |-> "static", sfi |-> Units84, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_81(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_6, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_82(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units84, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_81(l1.s, ctx, Str(Units84))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Unaryjclcod4f_83(s, ctx) ==
  UnaryThen("!", IdentifierValue(s, ctx.lex, Units76, TRUE, <<>>))
Binaryjclcod4f_84(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units77, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE EqualityRightThen(Val(r), "===", IdentifierValue(r.s, ctx.lex, Units78, TRUE, <<>>))
Logicaljclcod4f_85(s, ctx) ==
  LET r == Unaryjclcod4f_83(s, ctx) IN IF IsAbrupt(r) THEN r ELSE IF ToBooleanValue(Val(r)) THEN r ELSE Binaryjclcod4f_84(r.s, ctx)
CodeRecordjclcod4f_7 == [id |-> CodeBasejclcod4f + 7, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 719, 754>>, naming |-> [naming |-> "static", sfi |-> Units85, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_86(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_7, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_87(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units85, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_86(l1.s, ctx, Str(Units85))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Codejclcod4f_1(s, f, ctx, args) ==
  LET r == Bodyjclcod4f_1([s EXCEPT !.frame = <<Empty>>], f, ctx, args) IN [r EXCEPT !.s.frame = s.frame]
Codejclcod4f_2(s, f, ctx, args) ==
  LET r == Bodyjclcod4f_2([s EXCEPT !.frame = <<Empty>>], f, ctx, args) IN [r EXCEPT !.s.frame = s.frame]
Codejclcod4f_3(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  Statementsjclcod4f_39(i.s, i.ctx)
Codejclcod4f_4(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  Statementsjclcod4f_50(i.s, i.ctx)
Codejclcod4f_5(s, f, ctx, args) ==
  LET r == Bodyjclcod4f_5([s EXCEPT !.frame = <<Empty, Empty>>], f, ctx, args) IN [r EXCEPT !.s.frame = s.frame]
Codejclcod4f_6(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  Statementsjclcod4f_80(i.s, i.ctx)
Codejclcod4f_7(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  LET e == Logicaljclcod4f_85(i.s, i.ctx) IN IF IsAbrupt(e) THEN e ELSE Abrupt(e.s, Completion("return", Val(e), Empty))
VARIABLE heap
vars == <<heap>>
Step1(a) ==
  LET s == StepStart(a[1])
      converted == [s |-> s, args |-> <<>>]
  IN FaultActionOf(s, <<108, 97, 116, 101, 114, 70, 105, 114, 115, 116>>, converted, {}, a, "laterFirst throws: ", ", at model.ts:7")
laterFirst == heap' \in ApplyTo(Step1, <<heap>>)
Step2(a) ==
  LET s == StepStart(a[1])
      converted == [s |-> s, args |-> <<>>]
  IN FaultActionOf(s, <<101, 97, 114, 108, 105, 101, 114, 70, 105, 114, 115, 116>>, converted, {}, a, "earlierFirst throws: ", ", at model.ts:14")
earlierFirst == heap' \in ApplyTo(Step2, <<heap>>)
Step3(a) ==
  LET s == StepStart(a[1])
      converted == [s |-> s, args |-> <<>>]
  IN FaultActionOf(s, <<114, 101, 108, 97, 116, 105, 118, 101, 84, 105, 109, 101, 115>>, converted, {}, a, "relativeTimes throws: ", ", at model.ts:21")
relativeTimes == heap' \in ApplyTo(Step3, <<heap>>)
Step4(a) ==
  LET s == StepStart(a[1])
      converted == [s |-> s, args |-> <<>>]
  IN FaultActionOf(s, <<108, 97, 114, 103, 101, 79, 117, 116, 108, 105, 101, 114>>, converted, {}, a, "largeOutlier throws: ", ", at model.ts:27")
largeOutlier == heap' \in ApplyTo(Step4, <<heap>>)
Step5(a) ==
  LET s == StepStart(a[1])
      converted == [s |-> s, args |-> <<>>]
  IN FaultActionOf(s, <<116, 105, 110, 121, 83, 112, 114, 101, 97, 100>>, converted, {}, a, "tinySpread throws: ", ", at model.ts:33")
tinySpread == heap' \in ApplyTo(Step5, <<heap>>)
Step6(a) ==
  LET s == StepStart(a[1])
      converted == [s |-> s, args |-> <<>>]
  IN FaultActionOf(s, <<116, 104, 114, 101, 101, 82, 101, 97, 100, 105, 110, 103, 115>>, converted, {}, a, "threeReadings throws: ", ", at model.ts:41")
threeReadings == heap' \in ApplyTo(Step6, <<heap>>)
Check7(a) ==
  LET converted == [s |-> StepStart(a[1]), args |-> <<>>]
  IN HoldsOf(converted.s, <<118, 97, 114, 105, 97, 110, 99, 101, 77, 97, 116, 99, 104, 101, 115, 83, 112, 114, 101, 97, 100>>, converted.args)
varianceMatchesSpread == ApplyTo(Check7, <<heap>>)
InitialSet == ApplyTo(InitialStates, InitialState)
Init == heap \in InitialSet
Next == \/ laterFirst
        \/ earlierFirst
        \/ relativeTimes
        \/ largeOutlier
        \/ tinySpread
        \/ threeReadings
Spec == /\ Init
        /\ [][Next]_vars
====