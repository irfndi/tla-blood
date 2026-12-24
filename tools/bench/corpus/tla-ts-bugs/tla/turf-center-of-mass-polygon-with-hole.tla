---- MODULE ProgramCode ----
EXTENDS ESRuntime, ESCanonical
CodeBasejclcod4f == 0
Units16 == StringUnits("type")
Units21 == StringUnits("geometry")
Units18 == StringUnits("coordinates")
Units17 == StringUnits("Polygon")
Units11 == StringUnits("0")
Units12 == StringUnits("1")
Units19 == StringUnits("centerOfMass")
Units25 == StringUnits("Math")
Units4 == StringUnits("x")
Units5 == StringUnits("y")
Units13 == StringUnits("2")
Units14 == StringUnits("3")
Units1 == StringUnits("tested")
Units2 == StringUnits("wantedX")
Units3 == StringUnits("wantedY")
Units6 == StringUnits("outer")
Units7 == StringUnits("hole")
Units8 == StringUnits("centerOfSquareWithHole")
Units9 == StringUnits("centerOfPlainSquare")
Units10 == StringUnits("centroidAccountsForHole")
Declarejclcod4f_2(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units1, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, False)) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Declarejclcod4f_3(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units2, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, Num([k |-> "int", neg |-> FALSE, i |-> 0, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Declarejclcod4f_4(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units3, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, Num([k |-> "int", neg |-> FALSE, i |-> 0, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Declarejclcod4f_5(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units4, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, Num([k |-> "int", neg |-> FALSE, i |-> 0, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Declarejclcod4f_6(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units5, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, Num([k |-> "int", neg |-> FALSE, i |-> 0, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Arrayjclcod4f_7(s, ctx) ==
  LET a == ArrayCreate(s, 0, Intrinsic(s, "ArrayPrototype")) IN
  ArrayLiteralThen(Val(a), LET e1 == ArrayElementResult(Val(a), Str(Units11), Ok(a.s, Num([k |-> "int", neg |-> FALSE, i |-> 0, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(e1) THEN e1 ELSE
  LET e2 == ArrayElementResult(Val(a), Str(Units12), Ok(e1.s, Num([k |-> "int", neg |-> FALSE, i |-> 0, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(e2) THEN e2 ELSE
  Ok(e2.s, 2))
Arrayjclcod4f_8(s, ctx) ==
  LET a == ArrayCreate(s, 0, Intrinsic(s, "ArrayPrototype")) IN
  ArrayLiteralThen(Val(a), LET e1 == ArrayElementResult(Val(a), Str(Units11), Ok(a.s, Num([k |-> "int", neg |-> FALSE, i |-> 10, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(e1) THEN e1 ELSE
  LET e2 == ArrayElementResult(Val(a), Str(Units12), Ok(e1.s, Num([k |-> "int", neg |-> FALSE, i |-> 0, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(e2) THEN e2 ELSE
  Ok(e2.s, 2))
Arrayjclcod4f_9(s, ctx) ==
  LET a == ArrayCreate(s, 0, Intrinsic(s, "ArrayPrototype")) IN
  ArrayLiteralThen(Val(a), LET e1 == ArrayElementResult(Val(a), Str(Units11), Ok(a.s, Num([k |-> "int", neg |-> FALSE, i |-> 10, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(e1) THEN e1 ELSE
  LET e2 == ArrayElementResult(Val(a), Str(Units12), Ok(e1.s, Num([k |-> "int", neg |-> FALSE, i |-> 10, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(e2) THEN e2 ELSE
  Ok(e2.s, 2))
Arrayjclcod4f_10(s, ctx) ==
  LET a == ArrayCreate(s, 0, Intrinsic(s, "ArrayPrototype")) IN
  ArrayLiteralThen(Val(a), LET e1 == ArrayElementResult(Val(a), Str(Units11), Ok(a.s, Num([k |-> "int", neg |-> FALSE, i |-> 0, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(e1) THEN e1 ELSE
  LET e2 == ArrayElementResult(Val(a), Str(Units12), Ok(e1.s, Num([k |-> "int", neg |-> FALSE, i |-> 10, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(e2) THEN e2 ELSE
  Ok(e2.s, 2))
Units15 == StringUnits("4")
Arrayjclcod4f_12(s, ctx) ==
  LET a == ArrayCreate(s, 0, Intrinsic(s, "ArrayPrototype")) IN
  ArrayLiteralThen(Val(a), LET e1 == ArrayElementResult(Val(a), Str(Units11), Arrayjclcod4f_7(a.s, ctx)) IN IF IsAbrupt(e1) THEN e1 ELSE
  LET e2 == ArrayElementResult(Val(a), Str(Units12), Arrayjclcod4f_8(e1.s, ctx)) IN IF IsAbrupt(e2) THEN e2 ELSE
  LET e3 == ArrayElementResult(Val(a), Str(Units13), Arrayjclcod4f_9(e2.s, ctx)) IN IF IsAbrupt(e3) THEN e3 ELSE
  LET e4 == ArrayElementResult(Val(a), Str(Units14), Arrayjclcod4f_10(e3.s, ctx)) IN IF IsAbrupt(e4) THEN e4 ELSE
  LET e5 == ArrayElementResult(Val(a), Str(Units15), Arrayjclcod4f_7(e4.s, ctx)) IN IF IsAbrupt(e5) THEN e5 ELSE
  Ok(e5.s, 5))
Declarejclcod4f_13(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units6, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrayjclcod4f_12(l1.s, ctx)) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Arrayjclcod4f_14(s, ctx) ==
  LET a == ArrayCreate(s, 0, Intrinsic(s, "ArrayPrototype")) IN
  ArrayLiteralThen(Val(a), LET e1 == ArrayElementResult(Val(a), Str(Units11), Ok(a.s, Num([k |-> "int", neg |-> FALSE, i |-> 6, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(e1) THEN e1 ELSE
  LET e2 == ArrayElementResult(Val(a), Str(Units12), Ok(e1.s, Num([k |-> "int", neg |-> FALSE, i |-> 2, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(e2) THEN e2 ELSE
  Ok(e2.s, 2))
Arrayjclcod4f_15(s, ctx) ==
  LET a == ArrayCreate(s, 0, Intrinsic(s, "ArrayPrototype")) IN
  ArrayLiteralThen(Val(a), LET e1 == ArrayElementResult(Val(a), Str(Units11), Ok(a.s, Num([k |-> "int", neg |-> FALSE, i |-> 6, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(e1) THEN e1 ELSE
  LET e2 == ArrayElementResult(Val(a), Str(Units12), Ok(e1.s, Num([k |-> "int", neg |-> FALSE, i |-> 4, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(e2) THEN e2 ELSE
  Ok(e2.s, 2))
Arrayjclcod4f_16(s, ctx) ==
  LET a == ArrayCreate(s, 0, Intrinsic(s, "ArrayPrototype")) IN
  ArrayLiteralThen(Val(a), LET e1 == ArrayElementResult(Val(a), Str(Units11), Ok(a.s, Num([k |-> "int", neg |-> FALSE, i |-> 8, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(e1) THEN e1 ELSE
  LET e2 == ArrayElementResult(Val(a), Str(Units12), Ok(e1.s, Num([k |-> "int", neg |-> FALSE, i |-> 4, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(e2) THEN e2 ELSE
  Ok(e2.s, 2))
Arrayjclcod4f_17(s, ctx) ==
  LET a == ArrayCreate(s, 0, Intrinsic(s, "ArrayPrototype")) IN
  ArrayLiteralThen(Val(a), LET e1 == ArrayElementResult(Val(a), Str(Units11), Ok(a.s, Num([k |-> "int", neg |-> FALSE, i |-> 8, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(e1) THEN e1 ELSE
  LET e2 == ArrayElementResult(Val(a), Str(Units12), Ok(e1.s, Num([k |-> "int", neg |-> FALSE, i |-> 2, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(e2) THEN e2 ELSE
  Ok(e2.s, 2))
Arrayjclcod4f_19(s, ctx) ==
  LET a == ArrayCreate(s, 0, Intrinsic(s, "ArrayPrototype")) IN
  ArrayLiteralThen(Val(a), LET e1 == ArrayElementResult(Val(a), Str(Units11), Arrayjclcod4f_14(a.s, ctx)) IN IF IsAbrupt(e1) THEN e1 ELSE
  LET e2 == ArrayElementResult(Val(a), Str(Units12), Arrayjclcod4f_15(e1.s, ctx)) IN IF IsAbrupt(e2) THEN e2 ELSE
  LET e3 == ArrayElementResult(Val(a), Str(Units13), Arrayjclcod4f_16(e2.s, ctx)) IN IF IsAbrupt(e3) THEN e3 ELSE
  LET e4 == ArrayElementResult(Val(a), Str(Units14), Arrayjclcod4f_17(e3.s, ctx)) IN IF IsAbrupt(e4) THEN e4 ELSE
  LET e5 == ArrayElementResult(Val(a), Str(Units15), Arrayjclcod4f_14(e4.s, ctx)) IN IF IsAbrupt(e5) THEN e5 ELSE
  Ok(e5.s, 5))
Declarejclcod4f_20(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units7, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrayjclcod4f_19(l1.s, ctx)) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Assignjclcod4f_21(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units1, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Ok(t.s, True))
Assignjclcod4f_22(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units2, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Ok(t.s, Num([k |-> "int", neg |-> FALSE, i |-> 4916667, m |-> <<>>, e |-> 0])))
Assignjclcod4f_23(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units3, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Ok(t.s, Num([k |-> "int", neg |-> FALSE, i |-> 5083333, m |-> <<>>, e |-> 0])))
Arrayjclcod4f_24(s, ctx) ==
  LET a == ArrayCreate(s, 0, Intrinsic(s, "ArrayPrototype")) IN
  ArrayLiteralThen(Val(a), LET e1 == ArrayElementResult(Val(a), Str(Units11), IdentifierValue(a.s, ctx.lex, Units6, TRUE, <<>>)) IN IF IsAbrupt(e1) THEN e1 ELSE
  LET e2 == ArrayElementResult(Val(a), Str(Units12), IdentifierValue(e1.s, ctx.lex, Units7, TRUE, <<>>)) IN IF IsAbrupt(e2) THEN e2 ELSE
  Ok(e2.s, 2))
Objectjclcod4f_25(s, ctx) ==
  LET o == OrdinaryObjectCreate(s, Intrinsic(s, "ObjectPrototype")) IN
  LET p1 == CreateDataThen(Val(o), Str(Units16), Ok(o.s, Str(Units17))) IN IF IsAbrupt(p1) THEN p1 ELSE
  LET p2 == CreateDataThen(Val(o), Str(Units18), Arrayjclcod4f_24(p1.s, ctx)) IN IF IsAbrupt(p2) THEN p2 ELSE
  Ok(p2.s, Val(o))
Argumentsjclcod4f_26(s, ctx) ==
  LET a1 == Objectjclcod4f_25(s, ctx) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units20 == <<4588, 55407, 16, 18>>
Calljclcod4f_27(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units19, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units20, Val(c), Undefined, Argumentsjclcod4f_26(c.s, ctx), Units19)
MemberValuejclcod4f_28(s, ctx, pos) ==
  LET r == GetValueThen(Calljclcod4f_27(s, ctx)) IN IF IsAbrupt(r) THEN r ELSE PropertyValue(r.s, Val(r), Str(Units21), pos)
Units22 == <<4588, 55407, 16, 80>>
MemberValuejclcod4f_29(s, ctx, pos) ==
  LET r == MemberValuejclcod4f_28(s, ctx, Units22) IN IF IsAbrupt(r) THEN r ELSE PropertyValue(r.s, Val(r), Str(Units18), pos)
Units23 == StringUnits("center")
Units24 == <<4588, 55407, 16, 89>>
Declarejclcod4f_30(s, ctx) ==
  LET l1 == Ok(s, LocalReference(1, TRUE, Units23, TRUE)) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), MemberValuejclcod4f_29(l1.s, ctx, Units24)) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Memberjclcod4f_31(s, ctx) ==
  LET r == LocalValue(s, 1, Units23) IN IF IsAbrupt(r) THEN r ELSE MemberKeyThen(Val(r), TRUE, Ok(r.s, Num([k |-> "int", neg |-> FALSE, i |-> 0, m |-> <<>>, e |-> 0])))
Binaryjclcod4f_32(s, ctx) ==
  LET r == GetValueThen(Memberjclcod4f_31(s, ctx)) IN IF IsAbrupt(r) THEN r ELSE BinaryRightThen(Val(r), "*", Ok(r.s, Num([k |-> "int", neg |-> FALSE, i |-> 1000000, m |-> <<>>, e |-> 0])))
Argumentsjclcod4f_33(s, ctx) ==
  LET a1 == Binaryjclcod4f_32(s, ctx) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units26 == StringUnits("round")
Memberjclcod4f_34(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units25, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units26), TRUE, Empty))
Units27 == <<4588, 55407, 17, 12>>
Units28 == StringUnits("Math.round")
Calljclcod4f_35(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_34(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units27, Val(c).f, Val(c).this, Argumentsjclcod4f_33(c.s, ctx), Units28)
Assignjclcod4f_36(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units4, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), GetValueThen(Calljclcod4f_35(t.s, ctx)))
Memberjclcod4f_37(s, ctx) ==
  LET r == LocalValue(s, 1, Units23) IN IF IsAbrupt(r) THEN r ELSE MemberKeyThen(Val(r), TRUE, Ok(r.s, Num([k |-> "int", neg |-> FALSE, i |-> 1, m |-> <<>>, e |-> 0])))
Binaryjclcod4f_38(s, ctx) ==
  LET r == GetValueThen(Memberjclcod4f_37(s, ctx)) IN IF IsAbrupt(r) THEN r ELSE BinaryRightThen(Val(r), "*", Ok(r.s, Num([k |-> "int", neg |-> FALSE, i |-> 1000000, m |-> <<>>, e |-> 0])))
Argumentsjclcod4f_39(s, ctx) ==
  LET a1 == Binaryjclcod4f_38(s, ctx) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units29 == <<4588, 55407, 18, 12>>
Calljclcod4f_41(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_34(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units29, Val(c).f, Val(c).this, Argumentsjclcod4f_39(c.s, ctx), Units28)
Assignjclcod4f_42(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units5, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), GetValueThen(Calljclcod4f_41(t.s, ctx)))
Statementsjclcod4f_43(s, ctx) ==
  LET q1 == StatementResult(Assignjclcod4f_21(s, ctx), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  LET q2 == StatementResult(Assignjclcod4f_22(q1.s, ctx), Val(q1)) IN IF IsAbrupt(q2) THEN q2 ELSE
  LET q3 == StatementResult(Assignjclcod4f_23(q2.s, ctx), Val(q2)) IN IF IsAbrupt(q3) THEN q3 ELSE
  LET q4 == StatementResult(Declarejclcod4f_30(q3.s, ctx), Val(q3)) IN IF IsAbrupt(q4) THEN q4 ELSE
  LET q5 == StatementResult(Assignjclcod4f_36(q4.s, ctx), Val(q4)) IN IF IsAbrupt(q5) THEN q5 ELSE
  StatementResult(Assignjclcod4f_42(q5.s, ctx), Val(q5))
Bodyjclcod4f_1(s, f, ctx, args) ==
  LET bodyCtx == [ctx EXCEPT !.var = ctx.lex] IN
  Statementsjclcod4f_43(s, bodyCtx)
CodeRecordjclcod4f_1 == [id |-> CodeBasejclcod4f + 1, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 1, 247>>, naming |-> [naming |-> "static", sfi |-> Units8, inferred |-> Empty], bare |-> TRUE]
Arrowjclcod4f_44(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_1, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_45(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units8, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_44(l1.s, ctx, Str(Units8))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Assignjclcod4f_47(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units2, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Ok(t.s, Num([k |-> "int", neg |-> FALSE, i |-> 5000000, m |-> <<>>, e |-> 0])))
Assignjclcod4f_48(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units3, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Ok(t.s, Num([k |-> "int", neg |-> FALSE, i |-> 5000000, m |-> <<>>, e |-> 0])))
Arrayjclcod4f_49(s, ctx) ==
  LET a == ArrayCreate(s, 0, Intrinsic(s, "ArrayPrototype")) IN
  ArrayLiteralThen(Val(a), LET e1 == ArrayElementResult(Val(a), Str(Units11), IdentifierValue(a.s, ctx.lex, Units6, TRUE, <<>>)) IN IF IsAbrupt(e1) THEN e1 ELSE
  Ok(e1.s, 1))
Objectjclcod4f_50(s, ctx) ==
  LET o == OrdinaryObjectCreate(s, Intrinsic(s, "ObjectPrototype")) IN
  LET p1 == CreateDataThen(Val(o), Str(Units16), Ok(o.s, Str(Units17))) IN IF IsAbrupt(p1) THEN p1 ELSE
  LET p2 == CreateDataThen(Val(o), Str(Units18), Arrayjclcod4f_49(p1.s, ctx)) IN IF IsAbrupt(p2) THEN p2 ELSE
  Ok(p2.s, Val(o))
Argumentsjclcod4f_51(s, ctx) ==
  LET a1 == Objectjclcod4f_50(s, ctx) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units30 == <<4588, 55407, 25, 18>>
Calljclcod4f_52(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units19, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units30, Val(c), Undefined, Argumentsjclcod4f_51(c.s, ctx), Units19)
MemberValuejclcod4f_53(s, ctx, pos) ==
  LET r == GetValueThen(Calljclcod4f_52(s, ctx)) IN IF IsAbrupt(r) THEN r ELSE PropertyValue(r.s, Val(r), Str(Units21), pos)
Units31 == <<4588, 55407, 25, 74>>
MemberValuejclcod4f_54(s, ctx, pos) ==
  LET r == MemberValuejclcod4f_53(s, ctx, Units31) IN IF IsAbrupt(r) THEN r ELSE PropertyValue(r.s, Val(r), Str(Units18), pos)
Units32 == <<4588, 55407, 25, 83>>
Declarejclcod4f_55(s, ctx) ==
  LET l1 == Ok(s, LocalReference(1, TRUE, Units23, TRUE)) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), MemberValuejclcod4f_54(l1.s, ctx, Units32)) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Units33 == <<4588, 55407, 26, 12>>
Calljclcod4f_60(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_34(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units33, Val(c).f, Val(c).this, Argumentsjclcod4f_33(c.s, ctx), Units28)
Assignjclcod4f_61(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units4, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), GetValueThen(Calljclcod4f_60(t.s, ctx)))
Units34 == <<4588, 55407, 27, 12>>
Calljclcod4f_66(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_34(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units34, Val(c).f, Val(c).this, Argumentsjclcod4f_39(c.s, ctx), Units28)
Assignjclcod4f_67(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units5, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), GetValueThen(Calljclcod4f_66(t.s, ctx)))
Statementsjclcod4f_68(s, ctx) ==
  LET q1 == StatementResult(Assignjclcod4f_21(s, ctx), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  LET q2 == StatementResult(Assignjclcod4f_47(q1.s, ctx), Val(q1)) IN IF IsAbrupt(q2) THEN q2 ELSE
  LET q3 == StatementResult(Assignjclcod4f_48(q2.s, ctx), Val(q2)) IN IF IsAbrupt(q3) THEN q3 ELSE
  LET q4 == StatementResult(Declarejclcod4f_55(q3.s, ctx), Val(q3)) IN IF IsAbrupt(q4) THEN q4 ELSE
  LET q5 == StatementResult(Assignjclcod4f_61(q4.s, ctx), Val(q4)) IN IF IsAbrupt(q5) THEN q5 ELSE
  StatementResult(Assignjclcod4f_67(q5.s, ctx), Val(q5))
Bodyjclcod4f_2(s, f, ctx, args) ==
  LET bodyCtx == [ctx EXCEPT !.var = ctx.lex] IN
  Statementsjclcod4f_68(s, bodyCtx)
CodeRecordjclcod4f_2 == [id |-> CodeBasejclcod4f + 2, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 248, 488>>, naming |-> [naming |-> "static", sfi |-> Units9, inferred |-> Empty], bare |-> TRUE]
Arrowjclcod4f_69(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_2, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_70(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units9, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_69(l1.s, ctx, Str(Units9))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Unaryjclcod4f_71(s, ctx) ==
  UnaryThen("!", IdentifierValue(s, ctx.lex, Units1, TRUE, <<>>))
Binaryjclcod4f_72(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units4, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE EqualityRightThen(Val(r), "===", IdentifierValue(r.s, ctx.lex, Units2, TRUE, <<>>))
Binaryjclcod4f_73(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units5, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE EqualityRightThen(Val(r), "===", IdentifierValue(r.s, ctx.lex, Units3, TRUE, <<>>))
Logicaljclcod4f_74(s, ctx) ==
  LET r == Binaryjclcod4f_72(s, ctx) IN IF IsAbrupt(r) THEN r ELSE IF ~ToBooleanValue(Val(r)) THEN r ELSE Binaryjclcod4f_73(r.s, ctx)
Logicaljclcod4f_75(s, ctx) ==
  LET r == Unaryjclcod4f_71(s, ctx) IN IF IsAbrupt(r) THEN r ELSE IF ToBooleanValue(Val(r)) THEN r ELSE Logicaljclcod4f_74(r.s, ctx)
CodeRecordjclcod4f_3 == [id |-> CodeBasejclcod4f + 3, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 489, 537>>, naming |-> [naming |-> "static", sfi |-> Units10, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_76(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_3, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_77(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units10, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_76(l1.s, ctx, Str(Units10))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Codejclcod4f_1(s, f, ctx, args) ==
  LET r == Bodyjclcod4f_1([s EXCEPT !.frame = <<Empty>>], f, ctx, args) IN [r EXCEPT !.s.frame = s.frame]
Codejclcod4f_2(s, f, ctx, args) ==
  LET r == Bodyjclcod4f_2([s EXCEPT !.frame = <<Empty>>], f, ctx, args) IN [r EXCEPT !.s.frame = s.frame]
Codejclcod4f_3(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  LET e == Logicaljclcod4f_75(i.s, i.ctx) IN IF IsAbrupt(e) THEN e ELSE Abrupt(e.s, Completion("return", Val(e), Empty))
VARIABLE heap
vars == <<heap>>
Step1(a) ==
  LET s == StepStart(a[1])
      converted == [s |-> s, args |-> <<>>]
  IN FaultActionOf(s, <<99, 101, 110, 116, 101, 114, 79, 102, 83, 113, 117, 97, 114, 101, 87, 105, 116, 104, 72, 111, 108, 101>>, converted, {})
centerOfSquareWithHole == heap' \in ApplyTo(Step1, <<heap>>)
Step2(a) ==
  LET s == StepStart(a[1])
      converted == [s |-> s, args |-> <<>>]
  IN FaultActionOf(s, <<99, 101, 110, 116, 101, 114, 79, 102, 80, 108, 97, 105, 110, 83, 113, 117, 97, 114, 101>>, converted, {})
centerOfPlainSquare == heap' \in ApplyTo(Step2, <<heap>>)
Check3(a) ==
  LET converted == [s |-> StepStart(a[1]), args |-> <<>>]
  IN HoldsOf(converted.s, <<99, 101, 110, 116, 114, 111, 105, 100, 65, 99, 99, 111, 117, 110, 116, 115, 70, 111, 114, 72, 111, 108, 101>>, converted.args)
centroidAccountsForHole == ApplyTo(Check3, <<heap>>)
InitialSet == ApplyTo(InitialStates, InitialState)
Init == heap \in InitialSet
Next == \/ centerOfSquareWithHole
        \/ centerOfPlainSquare
Spec == /\ Init
        /\ [][Next]_vars
====