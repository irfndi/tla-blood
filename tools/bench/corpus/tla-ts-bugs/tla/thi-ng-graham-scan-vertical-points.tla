---- MODULE ProgramCode ----
EXTENDS ESRuntime, ESCanonical
CodeBasejclcod4f == 4
Units19 == StringUnits("grahamScan2")
Units61 == StringUnits("0")
Units75 == StringUnits("tested")
Units76 == StringUnits("result")
Units77 == StringUnits("expected")
Units78 == StringUnits("unorderedMarks")
Units79 == StringUnits("orderedMarks")
Units80 == StringUnits("distinctDirections")
Units81 == StringUnits("repeatedMarks")
Units82 == StringUnits("nearbyMark")
Units83 == StringUnits("steepCorners")
Units84 == StringUnits("almostVertical")
Units85 == StringUnits("hullSpansMarks")
Declarejclcod4f_2(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units75, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, False)) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Declarejclcod4f_3(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units76, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, Str(<<>>))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Declarejclcod4f_4(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units77, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, Str(<<>>))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Assignjclcod4f_5(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units75, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Ok(t.s, True))
Units86 == StringUnits("1")
Arrayjclcod4f_6(s, ctx) ==
  LET a == ArrayCreate(s, 0, Intrinsic(s, "ArrayPrototype")) IN
  ArrayLiteralThen(Val(a), LET e1 == ArrayElementResult(Val(a), Str(Units61), Ok(a.s, Num([k |-> "int", neg |-> FALSE, i |-> 0, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(e1) THEN e1 ELSE
  LET e2 == ArrayElementResult(Val(a), Str(Units86), Ok(e1.s, Num([k |-> "int", neg |-> FALSE, i |-> 0, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(e2) THEN e2 ELSE
  Ok(e2.s, 2))
Arrayjclcod4f_7(s, ctx) ==
  LET a == ArrayCreate(s, 0, Intrinsic(s, "ArrayPrototype")) IN
  ArrayLiteralThen(Val(a), LET e1 == ArrayElementResult(Val(a), Str(Units61), Ok(a.s, Num([k |-> "int", neg |-> FALSE, i |-> 0, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(e1) THEN e1 ELSE
  LET e2 == ArrayElementResult(Val(a), Str(Units86), Ok(e1.s, Num([k |-> "int", neg |-> FALSE, i |-> 4, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(e2) THEN e2 ELSE
  Ok(e2.s, 2))
Arrayjclcod4f_8(s, ctx) ==
  LET a == ArrayCreate(s, 0, Intrinsic(s, "ArrayPrototype")) IN
  ArrayLiteralThen(Val(a), LET e1 == ArrayElementResult(Val(a), Str(Units61), Ok(a.s, Num([k |-> "int", neg |-> FALSE, i |-> 0, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(e1) THEN e1 ELSE
  LET e2 == ArrayElementResult(Val(a), Str(Units86), Ok(e1.s, Num([k |-> "int", neg |-> FALSE, i |-> 2, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(e2) THEN e2 ELSE
  Ok(e2.s, 2))
Arrayjclcod4f_9(s, ctx) ==
  LET a == ArrayCreate(s, 0, Intrinsic(s, "ArrayPrototype")) IN
  ArrayLiteralThen(Val(a), LET e1 == ArrayElementResult(Val(a), Str(Units61), Ok(a.s, Num([k |-> "int", neg |-> FALSE, i |-> 0, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(e1) THEN e1 ELSE
  LET e2 == ArrayElementResult(Val(a), Str(Units86), Ok(e1.s, Num([k |-> "int", neg |-> FALSE, i |-> 1, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(e2) THEN e2 ELSE
  Ok(e2.s, 2))
Units87 == StringUnits("2")
Units88 == StringUnits("3")
Arrayjclcod4f_10(s, ctx) ==
  LET a == ArrayCreate(s, 0, Intrinsic(s, "ArrayPrototype")) IN
  ArrayLiteralThen(Val(a), LET e1 == ArrayElementResult(Val(a), Str(Units61), Arrayjclcod4f_6(a.s, ctx)) IN IF IsAbrupt(e1) THEN e1 ELSE
  LET e2 == ArrayElementResult(Val(a), Str(Units86), Arrayjclcod4f_7(e1.s, ctx)) IN IF IsAbrupt(e2) THEN e2 ELSE
  LET e3 == ArrayElementResult(Val(a), Str(Units87), Arrayjclcod4f_8(e2.s, ctx)) IN IF IsAbrupt(e3) THEN e3 ELSE
  LET e4 == ArrayElementResult(Val(a), Str(Units88), Arrayjclcod4f_9(e3.s, ctx)) IN IF IsAbrupt(e4) THEN e4 ELSE
  Ok(e4.s, 4))
Argumentsjclcod4f_11(s, ctx) ==
  LET a1 == Arrayjclcod4f_10(s, ctx) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units89 == <<4588, 55407, 9, 19>>
Calljclcod4f_12(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units19, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units89, Val(c), Undefined, Argumentsjclcod4f_11(c.s, ctx), Units19)
Argumentsjclcod4f_13(s, ctx) ==
  LET a1 == GetValueThen(Calljclcod4f_12(s, ctx)) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units90 == StringUnits("String")
Units91 == <<4588, 55407, 9, 12>>
Calljclcod4f_14(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units90, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units91, Val(c), Undefined, Argumentsjclcod4f_13(c.s, ctx), Units90)
Assignjclcod4f_15(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units76, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), GetValueThen(Calljclcod4f_14(t.s, ctx)))
Units92 == StringUnits("0,0,0,4")
Assignjclcod4f_16(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units77, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Ok(t.s, Str(Units92)))
Statementsjclcod4f_17(s, ctx) ==
  LET q1 == StatementResult(Assignjclcod4f_5(s, ctx), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  LET q2 == StatementResult(Assignjclcod4f_15(q1.s, ctx), Val(q1)) IN IF IsAbrupt(q2) THEN q2 ELSE
  StatementResult(Assignjclcod4f_16(q2.s, ctx), Val(q2))
CodeRecordjclcod4f_1 == [id |-> CodeBasejclcod4f + 1, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 1, 109>>, naming |-> [naming |-> "static", sfi |-> Units78, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_18(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_1, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_19(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units78, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_18(l1.s, ctx, Str(Units78))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Arrayjclcod4f_25(s, ctx) ==
  LET a == ArrayCreate(s, 0, Intrinsic(s, "ArrayPrototype")) IN
  ArrayLiteralThen(Val(a), LET e1 == ArrayElementResult(Val(a), Str(Units61), Arrayjclcod4f_6(a.s, ctx)) IN IF IsAbrupt(e1) THEN e1 ELSE
  LET e2 == ArrayElementResult(Val(a), Str(Units86), Arrayjclcod4f_9(e1.s, ctx)) IN IF IsAbrupt(e2) THEN e2 ELSE
  LET e3 == ArrayElementResult(Val(a), Str(Units87), Arrayjclcod4f_8(e2.s, ctx)) IN IF IsAbrupt(e3) THEN e3 ELSE
  LET e4 == ArrayElementResult(Val(a), Str(Units88), Arrayjclcod4f_7(e3.s, ctx)) IN IF IsAbrupt(e4) THEN e4 ELSE
  Ok(e4.s, 4))
Argumentsjclcod4f_26(s, ctx) ==
  LET a1 == Arrayjclcod4f_25(s, ctx) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units93 == <<4588, 55407, 15, 19>>
Calljclcod4f_27(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units19, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units93, Val(c), Undefined, Argumentsjclcod4f_26(c.s, ctx), Units19)
Argumentsjclcod4f_28(s, ctx) ==
  LET a1 == GetValueThen(Calljclcod4f_27(s, ctx)) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units94 == <<4588, 55407, 15, 12>>
Calljclcod4f_29(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units90, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units94, Val(c), Undefined, Argumentsjclcod4f_28(c.s, ctx), Units90)
Assignjclcod4f_30(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units76, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), GetValueThen(Calljclcod4f_29(t.s, ctx)))
Statementsjclcod4f_32(s, ctx) ==
  LET q1 == StatementResult(Assignjclcod4f_5(s, ctx), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  LET q2 == StatementResult(Assignjclcod4f_30(q1.s, ctx), Val(q1)) IN IF IsAbrupt(q2) THEN q2 ELSE
  StatementResult(Assignjclcod4f_16(q2.s, ctx), Val(q2))
CodeRecordjclcod4f_2 == [id |-> CodeBasejclcod4f + 2, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 110, 218>>, naming |-> [naming |-> "static", sfi |-> Units79, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_33(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_2, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_34(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units79, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_33(l1.s, ctx, Str(Units79))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Arrayjclcod4f_37(s, ctx) ==
  LET a == ArrayCreate(s, 0, Intrinsic(s, "ArrayPrototype")) IN
  ArrayLiteralThen(Val(a), LET e1 == ArrayElementResult(Val(a), Str(Units61), Ok(a.s, Num([k |-> "int", neg |-> FALSE, i |-> 1, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(e1) THEN e1 ELSE
  LET e2 == ArrayElementResult(Val(a), Str(Units86), Ok(e1.s, Num([k |-> "int", neg |-> FALSE, i |-> 0, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(e2) THEN e2 ELSE
  Ok(e2.s, 2))
Unaryjclcod4f_38(s, ctx) ==
  UnaryThen("-", Ok(s, Num([k |-> "int", neg |-> FALSE, i |-> 50000001, m |-> <<>>, e |-> 0])))
Arrayjclcod4f_39(s, ctx) ==
  LET a == ArrayCreate(s, 0, Intrinsic(s, "ArrayPrototype")) IN
  ArrayLiteralThen(Val(a), LET e1 == ArrayElementResult(Val(a), Str(Units61), Unaryjclcod4f_38(a.s, ctx)) IN IF IsAbrupt(e1) THEN e1 ELSE
  LET e2 == ArrayElementResult(Val(a), Str(Units86), Ok(e1.s, Num([k |-> "int", neg |-> FALSE, i |-> 50000000, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(e2) THEN e2 ELSE
  Ok(e2.s, 2))
Unaryjclcod4f_40(s, ctx) ==
  UnaryThen("-", Ok(s, Num([k |-> "int", neg |-> FALSE, i |-> 50000000, m |-> <<>>, e |-> 0])))
Arrayjclcod4f_41(s, ctx) ==
  LET a == ArrayCreate(s, 0, Intrinsic(s, "ArrayPrototype")) IN
  ArrayLiteralThen(Val(a), LET e1 == ArrayElementResult(Val(a), Str(Units61), Unaryjclcod4f_40(a.s, ctx)) IN IF IsAbrupt(e1) THEN e1 ELSE
  LET e2 == ArrayElementResult(Val(a), Str(Units86), Ok(e1.s, Num([k |-> "int", neg |-> FALSE, i |-> 49999999, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(e2) THEN e2 ELSE
  Ok(e2.s, 2))
Arrayjclcod4f_42(s, ctx) ==
  LET a == ArrayCreate(s, 0, Intrinsic(s, "ArrayPrototype")) IN
  ArrayLiteralThen(Val(a), LET e1 == ArrayElementResult(Val(a), Str(Units61), Arrayjclcod4f_6(a.s, ctx)) IN IF IsAbrupt(e1) THEN e1 ELSE
  LET e2 == ArrayElementResult(Val(a), Str(Units86), Arrayjclcod4f_37(e1.s, ctx)) IN IF IsAbrupt(e2) THEN e2 ELSE
  LET e3 == ArrayElementResult(Val(a), Str(Units87), Arrayjclcod4f_39(e2.s, ctx)) IN IF IsAbrupt(e3) THEN e3 ELSE
  LET e4 == ArrayElementResult(Val(a), Str(Units88), Arrayjclcod4f_41(e3.s, ctx)) IN IF IsAbrupt(e4) THEN e4 ELSE
  Ok(e4.s, 4))
Argumentsjclcod4f_43(s, ctx) ==
  LET a1 == Arrayjclcod4f_42(s, ctx) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units95 == <<4588, 55407, 21, 19>>
Calljclcod4f_44(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units19, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units95, Val(c), Undefined, Argumentsjclcod4f_43(c.s, ctx), Units19)
Argumentsjclcod4f_45(s, ctx) ==
  LET a1 == GetValueThen(Calljclcod4f_44(s, ctx)) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units96 == <<4588, 55407, 21, 12>>
Calljclcod4f_46(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units90, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units96, Val(c), Undefined, Argumentsjclcod4f_45(c.s, ctx), Units90)
Assignjclcod4f_47(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units76, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), GetValueThen(Calljclcod4f_46(t.s, ctx)))
Units97 == StringUnits("0,0,1,0,-50000001,50000000,-50000000,49999999")
Assignjclcod4f_48(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units77, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Ok(t.s, Str(Units97)))
Statementsjclcod4f_49(s, ctx) ==
  LET q1 == StatementResult(Assignjclcod4f_5(s, ctx), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  LET q2 == StatementResult(Assignjclcod4f_47(q1.s, ctx), Val(q1)) IN IF IsAbrupt(q2) THEN q2 ELSE
  StatementResult(Assignjclcod4f_48(q2.s, ctx), Val(q2))
CodeRecordjclcod4f_3 == [id |-> CodeBasejclcod4f + 3, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 219, 395>>, naming |-> [naming |-> "static", sfi |-> Units80, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_50(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_3, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_51(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units80, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_50(l1.s, ctx, Str(Units80))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Arrayjclcod4f_53(s, ctx) ==
  LET a == ArrayCreate(s, 0, Intrinsic(s, "ArrayPrototype")) IN
  ArrayLiteralThen(Val(a), LET e1 == ArrayElementResult(Val(a), Str(Units61), Ok(a.s, Num([k |-> "int", neg |-> FALSE, i |-> 1, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(e1) THEN e1 ELSE
  LET e2 == ArrayElementResult(Val(a), Str(Units86), Ok(e1.s, Num([k |-> "int", neg |-> FALSE, i |-> 2, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(e2) THEN e2 ELSE
  Ok(e2.s, 2))
Arrayjclcod4f_54(s, ctx) ==
  LET a == ArrayCreate(s, 0, Intrinsic(s, "ArrayPrototype")) IN
  ArrayLiteralThen(Val(a), LET e1 == ArrayElementResult(Val(a), Str(Units61), Ok(a.s, Num([k |-> "int", neg |-> FALSE, i |-> 1, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(e1) THEN e1 ELSE
  LET e2 == ArrayElementResult(Val(a), Str(Units86), Ok(e1.s, Num([k |-> "int", neg |-> FALSE, i |-> 6, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(e2) THEN e2 ELSE
  Ok(e2.s, 2))
Arrayjclcod4f_56(s, ctx) ==
  LET a == ArrayCreate(s, 0, Intrinsic(s, "ArrayPrototype")) IN
  ArrayLiteralThen(Val(a), LET e1 == ArrayElementResult(Val(a), Str(Units61), Ok(a.s, Num([k |-> "int", neg |-> FALSE, i |-> 3, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(e1) THEN e1 ELSE
  LET e2 == ArrayElementResult(Val(a), Str(Units86), Ok(e1.s, Num([k |-> "int", neg |-> FALSE, i |-> 2, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(e2) THEN e2 ELSE
  Ok(e2.s, 2))
Arrayjclcod4f_57(s, ctx) ==
  LET a == ArrayCreate(s, 0, Intrinsic(s, "ArrayPrototype")) IN
  ArrayLiteralThen(Val(a), LET e1 == ArrayElementResult(Val(a), Str(Units61), Ok(a.s, Num([k |-> "int", neg |-> FALSE, i |-> 1, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(e1) THEN e1 ELSE
  LET e2 == ArrayElementResult(Val(a), Str(Units86), Ok(e1.s, Num([k |-> "int", neg |-> FALSE, i |-> 4, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(e2) THEN e2 ELSE
  Ok(e2.s, 2))
Units98 == StringUnits("4")
Units99 == StringUnits("5")
Arrayjclcod4f_59(s, ctx) ==
  LET a == ArrayCreate(s, 0, Intrinsic(s, "ArrayPrototype")) IN
  ArrayLiteralThen(Val(a), LET e1 == ArrayElementResult(Val(a), Str(Units61), Arrayjclcod4f_53(a.s, ctx)) IN IF IsAbrupt(e1) THEN e1 ELSE
  LET e2 == ArrayElementResult(Val(a), Str(Units86), Arrayjclcod4f_54(e1.s, ctx)) IN IF IsAbrupt(e2) THEN e2 ELSE
  LET e3 == ArrayElementResult(Val(a), Str(Units87), Arrayjclcod4f_53(e2.s, ctx)) IN IF IsAbrupt(e3) THEN e3 ELSE
  LET e4 == ArrayElementResult(Val(a), Str(Units88), Arrayjclcod4f_56(e3.s, ctx)) IN IF IsAbrupt(e4) THEN e4 ELSE
  LET e5 == ArrayElementResult(Val(a), Str(Units98), Arrayjclcod4f_57(e4.s, ctx)) IN IF IsAbrupt(e5) THEN e5 ELSE
  LET e6 == ArrayElementResult(Val(a), Str(Units99), Arrayjclcod4f_57(e5.s, ctx)) IN IF IsAbrupt(e6) THEN e6 ELSE
  Ok(e6.s, 6))
Argumentsjclcod4f_60(s, ctx) ==
  LET a1 == Arrayjclcod4f_59(s, ctx) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units100 == <<4588, 55407, 27, 19>>
Calljclcod4f_61(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units19, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units100, Val(c), Undefined, Argumentsjclcod4f_60(c.s, ctx), Units19)
Argumentsjclcod4f_62(s, ctx) ==
  LET a1 == GetValueThen(Calljclcod4f_61(s, ctx)) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units101 == <<4588, 55407, 27, 12>>
Calljclcod4f_63(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units90, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units101, Val(c), Undefined, Argumentsjclcod4f_62(c.s, ctx), Units90)
Assignjclcod4f_64(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units76, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), GetValueThen(Calljclcod4f_63(t.s, ctx)))
Units102 == StringUnits("1,2,3,2,1,6")
Assignjclcod4f_65(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units77, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Ok(t.s, Str(Units102)))
Statementsjclcod4f_66(s, ctx) ==
  LET q1 == StatementResult(Assignjclcod4f_5(s, ctx), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  LET q2 == StatementResult(Assignjclcod4f_64(q1.s, ctx), Val(q1)) IN IF IsAbrupt(q2) THEN q2 ELSE
  StatementResult(Assignjclcod4f_65(q2.s, ctx), Val(q2))
CodeRecordjclcod4f_4 == [id |-> CodeBasejclcod4f + 4, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 396, 520>>, naming |-> [naming |-> "static", sfi |-> Units81, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_67(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_4, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_68(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units81, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_67(l1.s, ctx, Str(Units81))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Units103 == <<17197, 22072, 23435, 209>>
Arrayjclcod4f_71(s, ctx) ==
  LET a == ArrayCreate(s, 0, Intrinsic(s, "ArrayPrototype")) IN
  ArrayLiteralThen(Val(a), LET e1 == ArrayElementResult(Val(a), Str(Units61), Ok(a.s, Num([k |-> "fin", neg |-> FALSE, i |-> 0, m |-> Units103, e |-> -66]))) IN IF IsAbrupt(e1) THEN e1 ELSE
  LET e2 == ArrayElementResult(Val(a), Str(Units86), Ok(e1.s, Num([k |-> "int", neg |-> FALSE, i |-> 0, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(e2) THEN e2 ELSE
  Ok(e2.s, 2))
Units104 == <<27263, 27000, 25165, 32>>
Arrayjclcod4f_73(s, ctx) ==
  LET a == ArrayCreate(s, 0, Intrinsic(s, "ArrayPrototype")) IN
  ArrayLiteralThen(Val(a), LET e1 == ArrayElementResult(Val(a), Str(Units61), Ok(a.s, Num([k |-> "int", neg |-> FALSE, i |-> 0, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(e1) THEN e1 ELSE
  LET e2 == ArrayElementResult(Val(a), Str(Units86), Ok(e1.s, Num([k |-> "fin", neg |-> FALSE, i |-> 0, m |-> Units104, e |-> -60]))) IN IF IsAbrupt(e2) THEN e2 ELSE
  Ok(e2.s, 2))
Unaryjclcod4f_74(s, ctx) ==
  UnaryThen("-", Ok(s, Num([k |-> "int", neg |-> FALSE, i |-> 1, m |-> <<>>, e |-> 0])))
Units105 == <<19661, 6553, 13107, 102>>
Arrayjclcod4f_75(s, ctx) ==
  LET a == ArrayCreate(s, 0, Intrinsic(s, "ArrayPrototype")) IN
  ArrayLiteralThen(Val(a), LET e1 == ArrayElementResult(Val(a), Str(Units61), Unaryjclcod4f_74(a.s, ctx)) IN IF IsAbrupt(e1) THEN e1 ELSE
  LET e2 == ArrayElementResult(Val(a), Str(Units86), Ok(e1.s, Num([k |-> "fin", neg |-> FALSE, i |-> 0, m |-> Units105, e |-> -55]))) IN IF IsAbrupt(e2) THEN e2 ELSE
  Ok(e2.s, 2))
Arrayjclcod4f_76(s, ctx) ==
  LET a == ArrayCreate(s, 0, Intrinsic(s, "ArrayPrototype")) IN
  ArrayLiteralThen(Val(a), LET e1 == ArrayElementResult(Val(a), Str(Units61), Arrayjclcod4f_6(a.s, ctx)) IN IF IsAbrupt(e1) THEN e1 ELSE
  LET e2 == ArrayElementResult(Val(a), Str(Units86), Arrayjclcod4f_71(e1.s, ctx)) IN IF IsAbrupt(e2) THEN e2 ELSE
  LET e3 == ArrayElementResult(Val(a), Str(Units87), Arrayjclcod4f_7(e2.s, ctx)) IN IF IsAbrupt(e3) THEN e3 ELSE
  LET e4 == ArrayElementResult(Val(a), Str(Units88), Arrayjclcod4f_73(e3.s, ctx)) IN IF IsAbrupt(e4) THEN e4 ELSE
  LET e5 == ArrayElementResult(Val(a), Str(Units98), Arrayjclcod4f_75(e4.s, ctx)) IN IF IsAbrupt(e5) THEN e5 ELSE
  Ok(e5.s, 5))
Argumentsjclcod4f_77(s, ctx) ==
  LET a1 == Arrayjclcod4f_76(s, ctx) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units106 == <<4588, 55407, 33, 19>>
Calljclcod4f_78(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units19, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units106, Val(c), Undefined, Argumentsjclcod4f_77(c.s, ctx), Units19)
Argumentsjclcod4f_79(s, ctx) ==
  LET a1 == GetValueThen(Calljclcod4f_78(s, ctx)) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units107 == <<4588, 55407, 33, 12>>
Calljclcod4f_80(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units90, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units107, Val(c), Undefined, Argumentsjclcod4f_79(c.s, ctx), Units90)
Assignjclcod4f_81(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units76, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), GetValueThen(Calljclcod4f_80(t.s, ctx)))
Units108 == StringUnits("0,0,0.0001,0,0,4,-1,0.1")
Assignjclcod4f_82(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units77, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Ok(t.s, Str(Units108)))
Statementsjclcod4f_83(s, ctx) ==
  LET q1 == StatementResult(Assignjclcod4f_5(s, ctx), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  LET q2 == StatementResult(Assignjclcod4f_81(q1.s, ctx), Val(q1)) IN IF IsAbrupt(q2) THEN q2 ELSE
  StatementResult(Assignjclcod4f_82(q2.s, ctx), Val(q2))
CodeRecordjclcod4f_5 == [id |-> CodeBasejclcod4f + 5, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 521, 663>>, naming |-> [naming |-> "static", sfi |-> Units82, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_84(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_5, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_85(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units82, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_84(l1.s, ctx, Str(Units82))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Units109 == StringUnits("step")
Declarejclcod4f_87(s, ctx) ==
  LET l1 == Ok(s, LocalReference(1, TRUE, Units109, TRUE)) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, Num([k |-> "fin", neg |-> FALSE, i |-> 0, m |-> <<16873, 22424, 5>>, e |-> 16]))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Binaryjclcod4f_89(s, ctx) ==
  LET r == Ok(s, Num([k |-> "int", neg |-> FALSE, i |-> 19, m |-> <<>>, e |-> 0])) IN IF IsAbrupt(r) THEN r ELSE BinaryRightThen(Val(r), "*", LocalValue(r.s, 1, Units109))
Arrayjclcod4f_90(s, ctx) ==
  LET a == ArrayCreate(s, 0, Intrinsic(s, "ArrayPrototype")) IN
  ArrayLiteralThen(Val(a), LET e1 == ArrayElementResult(Val(a), Str(Units61), Ok(a.s, Num([k |-> "int", neg |-> FALSE, i |-> 7, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(e1) THEN e1 ELSE
  LET e2 == ArrayElementResult(Val(a), Str(Units86), Binaryjclcod4f_89(e1.s, ctx)) IN IF IsAbrupt(e2) THEN e2 ELSE
  Ok(e2.s, 2))
Binaryjclcod4f_91(s, ctx) ==
  LET r == Ok(s, Num([k |-> "int", neg |-> FALSE, i |-> 4, m |-> <<>>, e |-> 0])) IN IF IsAbrupt(r) THEN r ELSE BinaryRightThen(Val(r), "*", LocalValue(r.s, 1, Units109))
Arrayjclcod4f_92(s, ctx) ==
  LET a == ArrayCreate(s, 0, Intrinsic(s, "ArrayPrototype")) IN
  ArrayLiteralThen(Val(a), LET e1 == ArrayElementResult(Val(a), Str(Units61), Ok(a.s, Num([k |-> "int", neg |-> FALSE, i |-> 1, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(e1) THEN e1 ELSE
  LET e2 == ArrayElementResult(Val(a), Str(Units86), Binaryjclcod4f_91(e1.s, ctx)) IN IF IsAbrupt(e2) THEN e2 ELSE
  Ok(e2.s, 2))
Binaryjclcod4f_93(s, ctx) ==
  LET r == Ok(s, Num([k |-> "int", neg |-> FALSE, i |-> 2, m |-> <<>>, e |-> 0])) IN IF IsAbrupt(r) THEN r ELSE BinaryRightThen(Val(r), "*", LocalValue(r.s, 1, Units109))
Arrayjclcod4f_94(s, ctx) ==
  LET a == ArrayCreate(s, 0, Intrinsic(s, "ArrayPrototype")) IN
  ArrayLiteralThen(Val(a), LET e1 == ArrayElementResult(Val(a), Str(Units61), Ok(a.s, Num([k |-> "int", neg |-> FALSE, i |-> 0, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(e1) THEN e1 ELSE
  LET e2 == ArrayElementResult(Val(a), Str(Units86), Binaryjclcod4f_93(e1.s, ctx)) IN IF IsAbrupt(e2) THEN e2 ELSE
  Ok(e2.s, 2))
Binaryjclcod4f_95(s, ctx) ==
  LET r == Ok(s, Num([k |-> "int", neg |-> FALSE, i |-> 6, m |-> <<>>, e |-> 0])) IN IF IsAbrupt(r) THEN r ELSE BinaryRightThen(Val(r), "*", LocalValue(r.s, 1, Units109))
Arrayjclcod4f_96(s, ctx) ==
  LET a == ArrayCreate(s, 0, Intrinsic(s, "ArrayPrototype")) IN
  ArrayLiteralThen(Val(a), LET e1 == ArrayElementResult(Val(a), Str(Units61), Ok(a.s, Num([k |-> "int", neg |-> FALSE, i |-> 2, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(e1) THEN e1 ELSE
  LET e2 == ArrayElementResult(Val(a), Str(Units86), Binaryjclcod4f_95(e1.s, ctx)) IN IF IsAbrupt(e2) THEN e2 ELSE
  Ok(e2.s, 2))
Binaryjclcod4f_97(s, ctx) ==
  LET r == Ok(s, Num([k |-> "int", neg |-> FALSE, i |-> 17, m |-> <<>>, e |-> 0])) IN IF IsAbrupt(r) THEN r ELSE BinaryRightThen(Val(r), "*", LocalValue(r.s, 1, Units109))
Arrayjclcod4f_98(s, ctx) ==
  LET a == ArrayCreate(s, 0, Intrinsic(s, "ArrayPrototype")) IN
  ArrayLiteralThen(Val(a), LET e1 == ArrayElementResult(Val(a), Str(Units61), Ok(a.s, Num([k |-> "int", neg |-> FALSE, i |-> 0, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(e1) THEN e1 ELSE
  LET e2 == ArrayElementResult(Val(a), Str(Units86), Binaryjclcod4f_97(e1.s, ctx)) IN IF IsAbrupt(e2) THEN e2 ELSE
  Ok(e2.s, 2))
Arrayjclcod4f_99(s, ctx) ==
  LET a == ArrayCreate(s, 0, Intrinsic(s, "ArrayPrototype")) IN
  ArrayLiteralThen(Val(a), LET e1 == ArrayElementResult(Val(a), Str(Units61), Arrayjclcod4f_6(a.s, ctx)) IN IF IsAbrupt(e1) THEN e1 ELSE
  LET e2 == ArrayElementResult(Val(a), Str(Units86), Arrayjclcod4f_90(e1.s, ctx)) IN IF IsAbrupt(e2) THEN e2 ELSE
  LET e3 == ArrayElementResult(Val(a), Str(Units87), Arrayjclcod4f_92(e2.s, ctx)) IN IF IsAbrupt(e3) THEN e3 ELSE
  LET e4 == ArrayElementResult(Val(a), Str(Units88), Arrayjclcod4f_94(e3.s, ctx)) IN IF IsAbrupt(e4) THEN e4 ELSE
  LET e5 == ArrayElementResult(Val(a), Str(Units98), Arrayjclcod4f_96(e4.s, ctx)) IN IF IsAbrupt(e5) THEN e5 ELSE
  LET e6 == ArrayElementResult(Val(a), Str(Units99), Arrayjclcod4f_98(e5.s, ctx)) IN IF IsAbrupt(e6) THEN e6 ELSE
  Ok(e6.s, 6))
Units110 == StringUnits("points")
Declarejclcod4f_100(s, ctx) ==
  LET l1 == Ok(s, LocalReference(2, TRUE, Units110, TRUE)) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrayjclcod4f_99(l1.s, ctx)) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Argumentsjclcod4f_101(s, ctx) ==
  LET a1 == LocalValue(s, 2, Units110) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units111 == <<4588, 55407, 41, 19>>
Calljclcod4f_102(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units19, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units111, Val(c), Undefined, Argumentsjclcod4f_101(c.s, ctx), Units19)
Argumentsjclcod4f_103(s, ctx) ==
  LET a1 == GetValueThen(Calljclcod4f_102(s, ctx)) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units112 == <<4588, 55407, 41, 12>>
Calljclcod4f_104(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units90, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units112, Val(c), Undefined, Argumentsjclcod4f_103(c.s, ctx), Units90)
Assignjclcod4f_105(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units76, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), GetValueThen(Calljclcod4f_104(t.s, ctx)))
Units113 == StringUnits("0,0,7,7600000000000000,0,6800000000000000")
Assignjclcod4f_106(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units77, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Ok(t.s, Str(Units113)))
Statementsjclcod4f_107(s, ctx) ==
  LET q1 == StatementResult(Assignjclcod4f_5(s, ctx), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  LET q2 == StatementResult(Declarejclcod4f_87(q1.s, ctx), Val(q1)) IN IF IsAbrupt(q2) THEN q2 ELSE
  LET q3 == StatementResult(Declarejclcod4f_100(q2.s, ctx), Val(q2)) IN IF IsAbrupt(q3) THEN q3 ELSE
  LET q4 == StatementResult(Assignjclcod4f_105(q3.s, ctx), Val(q3)) IN IF IsAbrupt(q4) THEN q4 ELSE
  StatementResult(Assignjclcod4f_106(q4.s, ctx), Val(q4))
Bodyjclcod4f_6(s, f, ctx, args) ==
  LET bodyCtx == [ctx EXCEPT !.var = ctx.lex] IN
  Statementsjclcod4f_107(s, bodyCtx)
CodeRecordjclcod4f_6 == [id |-> CodeBasejclcod4f + 6, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 664, 902>>, naming |-> [naming |-> "static", sfi |-> Units83, inferred |-> Empty], bare |-> TRUE]
Arrowjclcod4f_108(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_6, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_109(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units83, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_108(l1.s, ctx, Str(Units83))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Arrayjclcod4f_112(s, ctx) ==
  LET a == ArrayCreate(s, 0, Intrinsic(s, "ArrayPrototype")) IN
  ArrayLiteralThen(Val(a), LET e1 == ArrayElementResult(Val(a), Str(Units61), Ok(a.s, Num([k |-> "int", neg |-> FALSE, i |-> 0, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(e1) THEN e1 ELSE
  LET e2 == ArrayElementResult(Val(a), Str(Units86), Ok(e1.s, Num([k |-> "int", neg |-> FALSE, i |-> 4800000, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(e2) THEN e2 ELSE
  Ok(e2.s, 2))
Arrayjclcod4f_113(s, ctx) ==
  LET a == ArrayCreate(s, 0, Intrinsic(s, "ArrayPrototype")) IN
  ArrayLiteralThen(Val(a), LET e1 == ArrayElementResult(Val(a), Str(Units61), Ok(a.s, Num([k |-> "int", neg |-> FALSE, i |-> 0, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(e1) THEN e1 ELSE
  LET e2 == ArrayElementResult(Val(a), Str(Units86), Ok(e1.s, Num([k |-> "int", neg |-> FALSE, i |-> 3400000, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(e2) THEN e2 ELSE
  Ok(e2.s, 2))
Units114 == <<29587, 29104, 7591, 41>>
Arrayjclcod4f_114(s, ctx) ==
  LET a == ArrayCreate(s, 0, Intrinsic(s, "ArrayPrototype")) IN
  ArrayLiteralThen(Val(a), LET e1 == ArrayElementResult(Val(a), Str(Units61), Ok(a.s, Num([k |-> "fin", neg |-> FALSE, i |-> 0, m |-> Units114, e |-> -82]))) IN IF IsAbrupt(e1) THEN e1 ELSE
  LET e2 == ArrayElementResult(Val(a), Str(Units86), Ok(e1.s, Num([k |-> "int", neg |-> FALSE, i |-> 3400000, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(e2) THEN e2 ELSE
  Ok(e2.s, 2))
Unaryjclcod4f_115(s, ctx) ==
  UnaryThen("-", Ok(s, Num([k |-> "fin", neg |-> FALSE, i |-> 0, m |-> Units114, e |-> -82])))
Arrayjclcod4f_116(s, ctx) ==
  LET a == ArrayCreate(s, 0, Intrinsic(s, "ArrayPrototype")) IN
  ArrayLiteralThen(Val(a), LET e1 == ArrayElementResult(Val(a), Str(Units61), Unaryjclcod4f_115(a.s, ctx)) IN IF IsAbrupt(e1) THEN e1 ELSE
  LET e2 == ArrayElementResult(Val(a), Str(Units86), Ok(e1.s, Num([k |-> "int", neg |-> FALSE, i |-> 3400000, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(e2) THEN e2 ELSE
  Ok(e2.s, 2))
Units115 == <<23225, 21778, 22775, 123>>
Arrayjclcod4f_117(s, ctx) ==
  LET a == ArrayCreate(s, 0, Intrinsic(s, "ArrayPrototype")) IN
  ArrayLiteralThen(Val(a), LET e1 == ArrayElementResult(Val(a), Str(Units61), Ok(a.s, Num([k |-> "fin", neg |-> FALSE, i |-> 0, m |-> Units115, e |-> -82]))) IN IF IsAbrupt(e1) THEN e1 ELSE
  LET e2 == ArrayElementResult(Val(a), Str(Units86), Ok(e1.s, Num([k |-> "int", neg |-> FALSE, i |-> 600000, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(e2) THEN e2 ELSE
  Ok(e2.s, 2))
Arrayjclcod4f_118(s, ctx) ==
  LET a == ArrayCreate(s, 0, Intrinsic(s, "ArrayPrototype")) IN
  ArrayLiteralThen(Val(a), LET e1 == ArrayElementResult(Val(a), Str(Units61), Arrayjclcod4f_6(a.s, ctx)) IN IF IsAbrupt(e1) THEN e1 ELSE
  LET e2 == ArrayElementResult(Val(a), Str(Units86), Arrayjclcod4f_112(e1.s, ctx)) IN IF IsAbrupt(e2) THEN e2 ELSE
  LET e3 == ArrayElementResult(Val(a), Str(Units87), Arrayjclcod4f_113(e2.s, ctx)) IN IF IsAbrupt(e3) THEN e3 ELSE
  LET e4 == ArrayElementResult(Val(a), Str(Units88), Arrayjclcod4f_114(e3.s, ctx)) IN IF IsAbrupt(e4) THEN e4 ELSE
  LET e5 == ArrayElementResult(Val(a), Str(Units98), Arrayjclcod4f_116(e4.s, ctx)) IN IF IsAbrupt(e5) THEN e5 ELSE
  LET e6 == ArrayElementResult(Val(a), Str(Units99), Arrayjclcod4f_117(e5.s, ctx)) IN IF IsAbrupt(e6) THEN e6 ELSE
  Ok(e6.s, 6))
Declarejclcod4f_119(s, ctx) ==
  LET l1 == Ok(s, LocalReference(1, TRUE, Units110, TRUE)) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrayjclcod4f_118(l1.s, ctx)) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Argumentsjclcod4f_120(s, ctx) ==
  LET a1 == LocalValue(s, 1, Units110) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units116 == <<4588, 55407, 51, 19>>
Calljclcod4f_121(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units19, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units116, Val(c), Undefined, Argumentsjclcod4f_120(c.s, ctx), Units19)
Argumentsjclcod4f_122(s, ctx) ==
  LET a1 == GetValueThen(Calljclcod4f_121(s, ctx)) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units117 == <<4588, 55407, 51, 12>>
Calljclcod4f_123(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units90, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units117, Val(c), Undefined, Argumentsjclcod4f_122(c.s, ctx), Units90)
Assignjclcod4f_124(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units76, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), GetValueThen(Calljclcod4f_123(t.s, ctx)))
Units118 == StringUnits("0,0,9e-10,600000,0,4800000,-3e-10,3400000")
Assignjclcod4f_125(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units77, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Ok(t.s, Str(Units118)))
Statementsjclcod4f_126(s, ctx) ==
  LET q1 == StatementResult(Assignjclcod4f_5(s, ctx), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  LET q2 == StatementResult(Declarejclcod4f_119(q1.s, ctx), Val(q1)) IN IF IsAbrupt(q2) THEN q2 ELSE
  LET q3 == StatementResult(Assignjclcod4f_124(q2.s, ctx), Val(q2)) IN IF IsAbrupt(q3) THEN q3 ELSE
  StatementResult(Assignjclcod4f_125(q3.s, ctx), Val(q3))
Bodyjclcod4f_7(s, f, ctx, args) ==
  LET bodyCtx == [ctx EXCEPT !.var = ctx.lex] IN
  Statementsjclcod4f_126(s, bodyCtx)
CodeRecordjclcod4f_7 == [id |-> CodeBasejclcod4f + 7, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 903, 1141>>, naming |-> [naming |-> "static", sfi |-> Units84, inferred |-> Empty], bare |-> TRUE]
Arrowjclcod4f_127(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_7, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_128(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units84, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_127(l1.s, ctx, Str(Units84))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Unaryjclcod4f_129(s, ctx) ==
  UnaryThen("!", IdentifierValue(s, ctx.lex, Units75, TRUE, <<>>))
Binaryjclcod4f_130(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units76, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE EqualityRightThen(Val(r), "===", IdentifierValue(r.s, ctx.lex, Units77, TRUE, <<>>))
Logicaljclcod4f_131(s, ctx) ==
  LET r == Unaryjclcod4f_129(s, ctx) IN IF IsAbrupt(r) THEN r ELSE IF ToBooleanValue(Val(r)) THEN r ELSE Binaryjclcod4f_130(r.s, ctx)
CodeRecordjclcod4f_8 == [id |-> CodeBasejclcod4f + 8, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 1142, 1177>>, naming |-> [naming |-> "static", sfi |-> Units85, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_132(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_8, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_133(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units85, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_132(l1.s, ctx, Str(Units85))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Codejclcod4f_1(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  Statementsjclcod4f_17(i.s, i.ctx)
Codejclcod4f_2(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  Statementsjclcod4f_32(i.s, i.ctx)
Codejclcod4f_3(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  Statementsjclcod4f_49(i.s, i.ctx)
Codejclcod4f_4(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  Statementsjclcod4f_66(i.s, i.ctx)
Codejclcod4f_5(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  Statementsjclcod4f_83(i.s, i.ctx)
Codejclcod4f_6(s, f, ctx, args) ==
  LET r == Bodyjclcod4f_6([s EXCEPT !.frame = <<Empty, Empty>>], f, ctx, args) IN [r EXCEPT !.s.frame = s.frame]
Codejclcod4f_7(s, f, ctx, args) ==
  LET r == Bodyjclcod4f_7([s EXCEPT !.frame = <<Empty>>], f, ctx, args) IN [r EXCEPT !.s.frame = s.frame]
Codejclcod4f_8(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  LET e == Logicaljclcod4f_131(i.s, i.ctx) IN IF IsAbrupt(e) THEN e ELSE Abrupt(e.s, Completion("return", Val(e), Empty))
VARIABLE heap
vars == <<heap>>
Step1(a) ==
  LET s == StepStart(a[1])
      converted == [s |-> s, args |-> <<>>]
  IN FaultActionOf(s, <<117, 110, 111, 114, 100, 101, 114, 101, 100, 77, 97, 114, 107, 115>>, converted, {}, a, "unorderedMarks throws: ", ", at model.ts:7")
unorderedMarks == heap' \in ApplyTo(Step1, <<heap>>)
Step2(a) ==
  LET s == StepStart(a[1])
      converted == [s |-> s, args |-> <<>>]
  IN FaultActionOf(s, <<111, 114, 100, 101, 114, 101, 100, 77, 97, 114, 107, 115>>, converted, {}, a, "orderedMarks throws: ", ", at model.ts:13")
orderedMarks == heap' \in ApplyTo(Step2, <<heap>>)
Step3(a) ==
  LET s == StepStart(a[1])
      converted == [s |-> s, args |-> <<>>]
  IN FaultActionOf(s, <<100, 105, 115, 116, 105, 110, 99, 116, 68, 105, 114, 101, 99, 116, 105, 111, 110, 115>>, converted, {}, a, "distinctDirections throws: ", ", at model.ts:19")
distinctDirections == heap' \in ApplyTo(Step3, <<heap>>)
Step4(a) ==
  LET s == StepStart(a[1])
      converted == [s |-> s, args |-> <<>>]
  IN FaultActionOf(s, <<114, 101, 112, 101, 97, 116, 101, 100, 77, 97, 114, 107, 115>>, converted, {}, a, "repeatedMarks throws: ", ", at model.ts:25")
repeatedMarks == heap' \in ApplyTo(Step4, <<heap>>)
Step5(a) ==
  LET s == StepStart(a[1])
      converted == [s |-> s, args |-> <<>>]
  IN FaultActionOf(s, <<110, 101, 97, 114, 98, 121, 77, 97, 114, 107>>, converted, {}, a, "nearbyMark throws: ", ", at model.ts:31")
nearbyMark == heap' \in ApplyTo(Step5, <<heap>>)
Step6(a) ==
  LET s == StepStart(a[1])
      converted == [s |-> s, args |-> <<>>]
  IN FaultActionOf(s, <<115, 116, 101, 101, 112, 67, 111, 114, 110, 101, 114, 115>>, converted, {}, a, "steepCorners throws: ", ", at model.ts:37")
steepCorners == heap' \in ApplyTo(Step6, <<heap>>)
Step7(a) ==
  LET s == StepStart(a[1])
      converted == [s |-> s, args |-> <<>>]
  IN FaultActionOf(s, <<97, 108, 109, 111, 115, 116, 86, 101, 114, 116, 105, 99, 97, 108>>, converted, {}, a, "almostVertical throws: ", ", at model.ts:45")
almostVertical == heap' \in ApplyTo(Step7, <<heap>>)
Check8(a) ==
  LET converted == [s |-> StepStart(a[1]), args |-> <<>>]
  IN HoldsOf(converted.s, <<104, 117, 108, 108, 83, 112, 97, 110, 115, 77, 97, 114, 107, 115>>, converted.args)
hullSpansMarks == ApplyTo(Check8, <<heap>>)
InitialSet == ApplyTo(InitialStates, InitialState)
Init == heap \in InitialSet
Next == \/ unorderedMarks
        \/ orderedMarks
        \/ distinctDirections
        \/ repeatedMarks
        \/ nearbyMark
        \/ steepCorners
        \/ almostVertical
Spec == /\ Init
        /\ [][Next]_vars
====