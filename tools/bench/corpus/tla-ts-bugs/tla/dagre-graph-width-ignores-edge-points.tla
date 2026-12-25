---- MODULE ProgramCode ----
EXTENDS ESRuntime, ESCanonical
CodeBasejclcod4f == 0
LoopBasejclcod4f == 0
Units15 == StringUnits("value")
Objectjclcod4f_24(s, ctx) ==
  LET o == OrdinaryObjectCreate(s, Intrinsic(s, "ObjectPrototype")) IN
  Ok(o.s, Val(o))
Units69 == StringUnits("edges")
Units37 == StringUnits("graph")
Units64 == StringUnits("edge")
Units33 == StringUnits("setGraph")
Units40 == StringUnits("setNode")
Units45 == StringUnits("setEdge")
Units39 == StringUnits("a")
Units43 == StringUnits("b")
Units56 == StringUnits("Math")
Units57 == StringUnits("min")
Memberjclcod4f_59(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units56, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units57), TRUE, Empty))
Units59 == StringUnits("Math.min")
Memberjclcod4f_37(s, ctx) ==
  LET r == LocalValue(s, 1, Units37) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units40), TRUE, Empty))
Units42 == StringUnits("graph.setNode")
Units51 == StringUnits("graph.graph")
Units1 == StringUnits("Graph")
Units66 == StringUnits("graph.edge")
Units61 == StringUnits("max")
Memberjclcod4f_64(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units56, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units61), TRUE, Empty))
Units63 == StringUnits("Math.max")
Units71 == StringUnits("graph.edges")
Units54 == StringUnits("x")
Units53 == StringUnits("point")
Units6 == StringUnits("width")
Units38 == StringUnits("height")
Memberjclcod4f_74(s, ctx) ==
  LET r == LocalValue(s, 1, Units37) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units69), TRUE, Empty))
Units47 == StringUnits("graph.setEdge")
Memberjclcod4f_69(s, ctx) ==
  LET r == LocalValue(s, 1, Units37) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units64), TRUE, Empty))
Units67 == StringUnits("points")
Memberjclcod4f_43(s, ctx) ==
  LET r == LocalValue(s, 1, Units37) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units45), TRUE, Empty))
Memberjclcod4f_51(s, ctx) ==
  LET r == LocalValue(s, 1, Units37) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units37), TRUE, Empty))
Argumentsjclcod4f_68(s, ctx) ==
  LET a1 == LocalValue(s, 2, Units64) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Argumentsjclcod4f_49(s, ctx) ==
  LET a1 == LocalValue(s, 1, Units37) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units2 == StringUnits("layout")
Argumentsjclcod4f_28(s, ctx) ==
  LET a1 == Objectjclcod4f_24(s, ctx) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units35 == StringUnits("setDefaultEdgeLabel")
Units3 == StringUnits("steps")
Units4 == StringUnits("hasForwardEdge")
Units5 == StringUnits("hasReturnEdge")
Units7 == StringUnits("leftmost")
Units8 == StringUnits("rightmost")
Units9 == StringUnits("layOut")
Units10 == StringUnits("addReturnEdge")
Units11 == StringUnits("removeReturnEdge")
Units12 == StringUnits("removeForwardEdge")
Units13 == StringUnits("addForwardEdge")
Units14 == StringUnits("edgePointsAreInsideGraph")
Declarejclcod4f_17(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units3, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, Num([k |-> "int", neg |-> FALSE, i |-> 0, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Declarejclcod4f_18(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units4, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, True)) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Declarejclcod4f_19(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units5, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, False)) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Declarejclcod4f_20(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units6, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, Num([k |-> "int", neg |-> FALSE, i |-> 10, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Declarejclcod4f_21(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units7, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, Num([k |-> "int", neg |-> FALSE, i |-> 0, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Declarejclcod4f_22(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units8, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, Num([k |-> "int", neg |-> FALSE, i |-> 5, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Assignjclcod4f_23(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units3, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE LET old == GetValue(t.s, Val(t)) IN IF IsAbrupt(old) THEN old ELSE CompoundThen(Val(t), Val(old), "+", Ok(old.s, Num([k |-> "int", neg |-> FALSE, i |-> 1, m |-> <<>>, e |-> 0])))
CodeRecordjclcod4f_3 == [id |-> CodeBasejclcod4f + 3, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 137, 146>>, naming |-> [naming |-> "anonymous", sfi |-> <<>>, inferred |-> <<>>], bare |-> FALSE]
Arrowjclcod4f_25(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_3, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Argumentsjclcod4f_26(s, ctx) ==
  LET a1 == Arrowjclcod4f_25(s, ctx, EmptyStr) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units32 == <<4588, 55407, 19, 17>>
Newjclcod4f_29(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units1, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE NewNamedAt(Units32, Val(r), Ok(r.s, <<>>), Units1)
Memberjclcod4f_30(s, ctx) ==
  LET r == Newjclcod4f_29(s, ctx) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units33), TRUE, Empty))
Units34 == <<4588, 55407, 19, 29>>
Calljclcod4f_31(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_30(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallArgumentsAt(Units34, Val(c).f, Val(c).this, Argumentsjclcod4f_28(c.s, ctx))
Memberjclcod4f_32(s, ctx) ==
  LET r == GetValueThen(Calljclcod4f_31(s, ctx)) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units35), TRUE, Empty))
Units36 == <<4588, 55407, 19, 42>>
Calljclcod4f_33(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_32(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallArgumentsAt(Units36, Val(c).f, Val(c).this, Argumentsjclcod4f_26(c.s, ctx))
Declarejclcod4f_34(s, ctx) ==
  LET l1 == Ok(s, LocalReference(1, TRUE, Units37, TRUE)) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), GetValueThen(Calljclcod4f_33(l1.s, ctx))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Objectjclcod4f_35(s, ctx) ==
  LET o == OrdinaryObjectCreate(s, Intrinsic(s, "ObjectPrototype")) IN
  LET p1 == CreateDataThen(Val(o), Str(Units6), Ok(o.s, Num([k |-> "int", neg |-> FALSE, i |-> 10, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(p1) THEN p1 ELSE
  LET p2 == CreateDataThen(Val(o), Str(Units38), Ok(p1.s, Num([k |-> "int", neg |-> FALSE, i |-> 30, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(p2) THEN p2 ELSE
  Ok(p2.s, Val(o))
Argumentsjclcod4f_36(s, ctx) ==
  LET a2 == Objectjclcod4f_35(s, ctx) IN IF IsAbrupt(a2) THEN a2 ELSE
  Ok(a2.s, <<Str(Units39), Val(a2)>>)
Units41 == <<4588, 55407, 20, 9>>
Calljclcod4f_38(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_37(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units41, Val(c).f, Val(c).this, Argumentsjclcod4f_36(c.s, ctx), Units42)
Argumentsjclcod4f_40(s, ctx) ==
  LET a2 == Objectjclcod4f_35(s, ctx) IN IF IsAbrupt(a2) THEN a2 ELSE
  Ok(a2.s, <<Str(Units43), Val(a2)>>)
Units44 == <<4588, 55407, 21, 9>>
Calljclcod4f_42(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_37(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units44, Val(c).f, Val(c).this, Argumentsjclcod4f_40(c.s, ctx), Units42)
Units46 == <<4588, 55407, 22, 29>>
Calljclcod4f_44(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_43(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units46, Val(c).f, Val(c).this, Ok(c.s, <<Str(Units39), Str(Units43)>>), Units47)
Ifjclcod4f_45(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units4, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE IF ToBooleanValue(Val(r)) THEN UpdateEmptyThen(Undefined, GetValueThen(Calljclcod4f_44(r.s, ctx))) ELSE Ok(r.s, Undefined)
Units48 == <<4588, 55407, 23, 28>>
Calljclcod4f_47(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_43(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units48, Val(c).f, Val(c).this, Ok(c.s, <<Str(Units43), Str(Units39)>>), Units47)
Ifjclcod4f_48(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units5, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE IF ToBooleanValue(Val(r)) THEN UpdateEmptyThen(Undefined, GetValueThen(Calljclcod4f_47(r.s, ctx))) ELSE Ok(r.s, Undefined)
Units49 == <<4588, 55407, 24, 3>>
Calljclcod4f_50(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units2, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units49, Val(c), Undefined, Argumentsjclcod4f_49(c.s, ctx), Units2)
Units50 == <<4588, 55407, 25, 17>>
Calljclcod4f_52(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_51(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units50, Val(c).f, Val(c).this, Ok(c.s, <<>>), Units51)
MemberValuejclcod4f_53(s, ctx, pos) ==
  LET r == GetValueThen(Calljclcod4f_52(s, ctx)) IN IF IsAbrupt(r) THEN r ELSE PropertyValue(r.s, Val(r), Str(Units6), pos)
Units52 == <<4588, 55407, 25, 25>>
Assignjclcod4f_54(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units6, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), MemberValuejclcod4f_53(t.s, ctx, Units52))
Assignjclcod4f_55(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units7, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Ok(t.s, Num([k |-> "int", neg |-> FALSE, i |-> 0, m |-> <<>>, e |-> 0])))
Assignjclcod4f_56(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units8, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Ok(t.s, Num([k |-> "int", neg |-> FALSE, i |-> 0, m |-> <<>>, e |-> 0])))
LoopIdjclcod4f_1 == LoopBasejclcod4f + 1
LoopIdjclcod4f_2 == LoopBasejclcod4f + 2
MemberValuejclcod4f_57(s, ctx, pos) ==
  LET r == LocalValue(s, 3, Units53) IN IF IsAbrupt(r) THEN r ELSE PropertyValue(r.s, Val(r), Str(Units54), pos)
Units55 == <<4588, 55407, 30, 43>>
Argumentsjclcod4f_58(s, ctx) ==
  LET a1 == IdentifierValue(s, ctx.lex, Units7, TRUE, <<>>) IN IF IsAbrupt(a1) THEN a1 ELSE
  LET a2 == MemberValuejclcod4f_57(a1.s, ctx, Units55) IN IF IsAbrupt(a2) THEN a2 ELSE
  Ok(a2.s, <<Val(a1), Val(a2)>>)
Units58 == <<4588, 55407, 30, 23>>
Calljclcod4f_60(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_59(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units58, Val(c).f, Val(c).this, Argumentsjclcod4f_58(c.s, ctx), Units59)
Assignjclcod4f_61(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units7, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), GetValueThen(Calljclcod4f_60(t.s, ctx)))
Units60 == <<4588, 55407, 31, 45>>
Argumentsjclcod4f_63(s, ctx) ==
  LET a1 == IdentifierValue(s, ctx.lex, Units8, TRUE, <<>>) IN IF IsAbrupt(a1) THEN a1 ELSE
  LET a2 == MemberValuejclcod4f_57(a1.s, ctx, Units60) IN IF IsAbrupt(a2) THEN a2 ELSE
  Ok(a2.s, <<Val(a1), Val(a2)>>)
Units62 == <<4588, 55407, 31, 24>>
Calljclcod4f_65(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_64(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units62, Val(c).f, Val(c).this, Argumentsjclcod4f_63(c.s, ctx), Units63)
Assignjclcod4f_66(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units8, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), GetValueThen(Calljclcod4f_65(t.s, ctx)))
Statementsjclcod4f_67(s, ctx) ==
  LET q1 == StatementResult(Assignjclcod4f_61(s, ctx), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  StatementResult(Assignjclcod4f_66(q1.s, ctx), Val(q1))
Units65 == <<4588, 55407, 29, 31>>
Calljclcod4f_70(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_69(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units65, Val(c).f, Val(c).this, Argumentsjclcod4f_68(c.s, ctx), Units66)
MemberValuejclcod4f_71(s, ctx, pos) ==
  LET r == GetValueThen(Calljclcod4f_70(s, ctx)) IN IF IsAbrupt(r) THEN r ELSE PropertyValue(r.s, Val(r), Str(Units67), pos)
Units68 == <<4588, 55407, 29, 42>>
ForInOfjclcod4f_72(s, ctx) ==
  BreakTargetThen(ForInOfHeadThen(ctx, [id |-> LoopIdjclcod4f_2, labels |-> {}, lets |-> <<>>, it |-> Empty, iterationKind |-> "iterate", iteratorKind |-> "sync", text |-> Empty], MemberValuejclcod4f_71([s EXCEPT !.frame[3] = Empty], ctx, Units68)))
Statementsjclcod4f_73(s, ctx) ==
  StatementResult(ForInOfjclcod4f_72(s, ctx), Empty)
Units70 == <<4588, 55407, 28, 28>>
Calljclcod4f_75(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_74(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units70, Val(c).f, Val(c).this, Ok(c.s, <<>>), Units71)
ForInOfjclcod4f_76(s, ctx) ==
  BreakTargetThen(ForInOfHeadThen(ctx, [id |-> LoopIdjclcod4f_1, labels |-> {}, lets |-> <<>>, it |-> Empty, iterationKind |-> "iterate", iteratorKind |-> "sync", text |-> Empty], GetValueThen(Calljclcod4f_75([s EXCEPT !.frame[2] = Empty], ctx))))
Statementsjclcod4f_77(s, ctx) ==
  LET q1 == StatementResult(Assignjclcod4f_23(s, ctx), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  LET q2 == StatementResult(Declarejclcod4f_34(q1.s, ctx), Val(q1)) IN IF IsAbrupt(q2) THEN q2 ELSE
  LET q3 == StatementResult(GetValueThen(Calljclcod4f_38(q2.s, ctx)), Val(q2)) IN IF IsAbrupt(q3) THEN q3 ELSE
  LET q4 == StatementResult(GetValueThen(Calljclcod4f_42(q3.s, ctx)), Val(q3)) IN IF IsAbrupt(q4) THEN q4 ELSE
  LET q5 == StatementResult(Ifjclcod4f_45(q4.s, ctx), Val(q4)) IN IF IsAbrupt(q5) THEN q5 ELSE
  LET q6 == StatementResult(Ifjclcod4f_48(q5.s, ctx), Val(q5)) IN IF IsAbrupt(q6) THEN q6 ELSE
  LET q7 == StatementResult(GetValueThen(Calljclcod4f_50(q6.s, ctx)), Val(q6)) IN IF IsAbrupt(q7) THEN q7 ELSE
  LET q8 == StatementResult(Assignjclcod4f_54(q7.s, ctx), Val(q7)) IN IF IsAbrupt(q8) THEN q8 ELSE
  LET q9 == StatementResult(Assignjclcod4f_55(q8.s, ctx), Val(q8)) IN IF IsAbrupt(q9) THEN q9 ELSE
  LET q10 == StatementResult(Assignjclcod4f_56(q9.s, ctx), Val(q9)) IN IF IsAbrupt(q10) THEN q10 ELSE
  StatementResult(ForInOfjclcod4f_76(q10.s, ctx), Val(q10))
Bodyjclcod4f_2(s, f, ctx, args) ==
  LET bodyCtx == [ctx EXCEPT !.var = ctx.lex] IN
  Statementsjclcod4f_77(s, bodyCtx)
CodeRecordjclcod4f_2 == [id |-> CodeBasejclcod4f + 2, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 54, 615>>, naming |-> [naming |-> "static", sfi |-> Units9, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_78(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_2, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_79(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units9, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_78(l1.s, ctx, Str(Units9))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Binaryjclcod4f_80(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units3, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE RelationalRightThen(Val(r), ">=", Ok(r.s, Num([k |-> "int", neg |-> FALSE, i |-> 3, m |-> <<>>, e |-> 0])))
Ifjclcod4f_81(s, ctx) ==
  LET r == Binaryjclcod4f_80(s, ctx) IN IF IsAbrupt(r) THEN r ELSE IF ToBooleanValue(Val(r)) THEN UpdateEmptyThen(Undefined, Abrupt(r.s, Completion("return", Undefined, Empty))) ELSE Ok(r.s, Undefined)
Assignjclcod4f_82(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units5, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Ok(t.s, True))
Units72 == <<4588, 55407, 39, 3>>
Calljclcod4f_83(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units9, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units72, Val(c), Undefined, Ok(c.s, <<>>), Units9)
Statementsjclcod4f_84(s, ctx) ==
  LET q1 == StatementResult(Ifjclcod4f_81(s, ctx), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  LET q2 == StatementResult(Assignjclcod4f_82(q1.s, ctx), Val(q1)) IN IF IsAbrupt(q2) THEN q2 ELSE
  StatementResult(GetValueThen(Calljclcod4f_83(q2.s, ctx)), Val(q2))
CodeRecordjclcod4f_4 == [id |-> CodeBasejclcod4f + 4, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 616, 686>>, naming |-> [naming |-> "static", sfi |-> Units10, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_85(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_4, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_86(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units10, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_85(l1.s, ctx, Str(Units10))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Assignjclcod4f_89(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units5, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Ok(t.s, False))
Units73 == <<4588, 55407, 45, 3>>
Calljclcod4f_90(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units9, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units73, Val(c), Undefined, Ok(c.s, <<>>), Units9)
Statementsjclcod4f_91(s, ctx) ==
  LET q1 == StatementResult(Ifjclcod4f_81(s, ctx), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  LET q2 == StatementResult(Assignjclcod4f_89(q1.s, ctx), Val(q1)) IN IF IsAbrupt(q2) THEN q2 ELSE
  StatementResult(GetValueThen(Calljclcod4f_90(q2.s, ctx)), Val(q2))
CodeRecordjclcod4f_5 == [id |-> CodeBasejclcod4f + 5, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 687, 758>>, naming |-> [naming |-> "static", sfi |-> Units11, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_92(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_5, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_93(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units11, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_92(l1.s, ctx, Str(Units11))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Assignjclcod4f_96(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units4, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Ok(t.s, False))
Units74 == <<4588, 55407, 51, 3>>
Calljclcod4f_97(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units9, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units74, Val(c), Undefined, Ok(c.s, <<>>), Units9)
Statementsjclcod4f_98(s, ctx) ==
  LET q1 == StatementResult(Ifjclcod4f_81(s, ctx), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  LET q2 == StatementResult(Assignjclcod4f_96(q1.s, ctx), Val(q1)) IN IF IsAbrupt(q2) THEN q2 ELSE
  StatementResult(GetValueThen(Calljclcod4f_97(q2.s, ctx)), Val(q2))
CodeRecordjclcod4f_6 == [id |-> CodeBasejclcod4f + 6, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 759, 831>>, naming |-> [naming |-> "static", sfi |-> Units12, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_99(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_6, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_100(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units12, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_99(l1.s, ctx, Str(Units12))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Assignjclcod4f_103(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units4, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Ok(t.s, True))
Units75 == <<4588, 55407, 57, 3>>
Calljclcod4f_104(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units9, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units75, Val(c), Undefined, Ok(c.s, <<>>), Units9)
Statementsjclcod4f_105(s, ctx) ==
  LET q1 == StatementResult(Ifjclcod4f_81(s, ctx), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  LET q2 == StatementResult(Assignjclcod4f_103(q1.s, ctx), Val(q1)) IN IF IsAbrupt(q2) THEN q2 ELSE
  StatementResult(GetValueThen(Calljclcod4f_104(q2.s, ctx)), Val(q2))
CodeRecordjclcod4f_7 == [id |-> CodeBasejclcod4f + 7, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 832, 903>>, naming |-> [naming |-> "static", sfi |-> Units13, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_106(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_7, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_107(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units13, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_106(l1.s, ctx, Str(Units13))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Binaryjclcod4f_108(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units7, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE RelationalRightThen(Val(r), ">=", Ok(r.s, Num([k |-> "int", neg |-> FALSE, i |-> 0, m |-> <<>>, e |-> 0])))
Binaryjclcod4f_109(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units8, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE RelationalRightThen(Val(r), "<=", IdentifierValue(r.s, ctx.lex, Units6, TRUE, <<>>))
Logicaljclcod4f_110(s, ctx) ==
  LET r == Binaryjclcod4f_108(s, ctx) IN IF IsAbrupt(r) THEN r ELSE IF ~ToBooleanValue(Val(r)) THEN r ELSE Binaryjclcod4f_109(r.s, ctx)
CodeRecordjclcod4f_8 == [id |-> CodeBasejclcod4f + 8, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 904, 944>>, naming |-> [naming |-> "static", sfi |-> Units14, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_111(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_8, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_112(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units14, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_111(l1.s, ctx, Str(Units14))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Codejclcod4f_2(s, f, ctx, args) ==
  LET r == Bodyjclcod4f_2([s EXCEPT !.frame = <<Empty, Empty, Empty>>], f, ctx, args) IN [r EXCEPT !.s.frame = s.frame]
Codejclcod4f_3(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  LET e == Objectjclcod4f_24(i.s, i.ctx) IN IF IsAbrupt(e) THEN e ELSE Abrupt(e.s, Completion("return", Val(e), Empty))
Codejclcod4f_4(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  Statementsjclcod4f_84(i.s, i.ctx)
Codejclcod4f_5(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  Statementsjclcod4f_91(i.s, i.ctx)
Codejclcod4f_6(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  Statementsjclcod4f_98(i.s, i.ctx)
Codejclcod4f_7(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  Statementsjclcod4f_105(i.s, i.ctx)
Codejclcod4f_8(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  LET e == Logicaljclcod4f_110(i.s, i.ctx) IN IF IsAbrupt(e) THEN e ELSE Abrupt(e.s, Completion("return", Val(e), Empty))
Loopjclcod4f_1(s, ctx, loop, v) ==
  LET it == loop.it IN LET r == Call(s, it.next, it.iterator, <<>>) IN IF IsAbrupt(r) THEN r ELSE IF ~IsObject(Val(r)) THEN IteratorResultError(r.s, Val(r)) ELSE
    LET done == IteratorComplete(r.s, Val(r)) IN IF IsAbrupt(done) THEN done ELSE IF Val(done) THEN Ok(done.s, v) ELSE
    LET value == Get(done.s, Val(r), Str(Units15)) IN IF IsAbrupt(value) THEN value ELSE
    LET bound == ResultThen(ctx, LocalInitialize(value.s, 2, Val(value))) IN IF IsAbrupt(bound) THEN ForInOfClose(loop, it, bound) ELSE
    ForInOfStatementThen(ctx, loop, it, v, Statementsjclcod4f_73(bound.s, Val(bound)))
Loopjclcod4f_2(s, ctx, loop, v) ==
  LET it == loop.it IN LET r == Call(s, it.next, it.iterator, <<>>) IN IF IsAbrupt(r) THEN r ELSE IF ~IsObject(Val(r)) THEN IteratorResultError(r.s, Val(r)) ELSE
    LET done == IteratorComplete(r.s, Val(r)) IN IF IsAbrupt(done) THEN done ELSE IF Val(done) THEN Ok(done.s, v) ELSE
    LET value == Get(done.s, Val(r), Str(Units15)) IN IF IsAbrupt(value) THEN value ELSE
    LET bound == ResultThen(ctx, LocalInitialize(value.s, 3, Val(value))) IN IF IsAbrupt(bound) THEN ForInOfClose(loop, it, bound) ELSE
    ForInOfStatementThen(ctx, loop, it, v, Statementsjclcod4f_67(bound.s, Val(bound)))
VARIABLE heap
vars == <<heap>>
Step1(a) ==
  LET s == StepStart(a[1])
      converted == [s |-> s, args |-> <<>>]
  IN FaultActionOf(s, <<97, 100, 100, 82, 101, 116, 117, 114, 110, 69, 100, 103, 101>>, converted, {})
addReturnEdge == heap' \in ApplyTo(Step1, <<heap>>)
Step2(a) ==
  LET s == StepStart(a[1])
      converted == [s |-> s, args |-> <<>>]
  IN FaultActionOf(s, <<114, 101, 109, 111, 118, 101, 82, 101, 116, 117, 114, 110, 69, 100, 103, 101>>, converted, {})
removeReturnEdge == heap' \in ApplyTo(Step2, <<heap>>)
Step3(a) ==
  LET s == StepStart(a[1])
      converted == [s |-> s, args |-> <<>>]
  IN FaultActionOf(s, <<114, 101, 109, 111, 118, 101, 70, 111, 114, 119, 97, 114, 100, 69, 100, 103, 101>>, converted, {})
removeForwardEdge == heap' \in ApplyTo(Step3, <<heap>>)
Step4(a) ==
  LET s == StepStart(a[1])
      converted == [s |-> s, args |-> <<>>]
  IN FaultActionOf(s, <<97, 100, 100, 70, 111, 114, 119, 97, 114, 100, 69, 100, 103, 101>>, converted, {})
addForwardEdge == heap' \in ApplyTo(Step4, <<heap>>)
Check5(a) ==
  LET converted == [s |-> StepStart(a[1]), args |-> <<>>]
  IN HoldsOf(converted.s, <<101, 100, 103, 101, 80, 111, 105, 110, 116, 115, 65, 114, 101, 73, 110, 115, 105, 100, 101, 71, 114, 97, 112, 104>>, converted.args)
edgePointsAreInsideGraph == ApplyTo(Check5, <<heap>>)
InitialSet == ApplyTo(InitialStates, InitialState)
Init == heap \in InitialSet
Next == \/ addReturnEdge
        \/ removeReturnEdge
        \/ removeForwardEdge
        \/ addForwardEdge
Spec == /\ Init
        /\ [][Next]_vars
====