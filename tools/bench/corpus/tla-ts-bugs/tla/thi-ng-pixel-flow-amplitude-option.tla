---- MODULE ProgramCode ----
EXTENDS ESRuntime, ESCanonical
CodeBasejclcod4f == 447
Units143 == StringUnits("data")
Units36 == StringUnits("1")
Units86 == StringUnits("2")
Units244 == StringUnits("String")
Unaryujf9l9mn_18(s, ctx) ==
  UnaryThen("-", Ok(s, Num([k |-> "int", neg |-> FALSE, i |-> 1, m |-> <<>>, e |-> 0])))
Units398 == StringUnits("GRAY8")
Units1186 == StringUnits("result")
Units1840 == StringUnits("intBuffer")
Units2108 == StringUnits("OpticalFlow")
Units2112 == StringUnits("displace")
Units2114 == StringUnits("displaceStep")
Units2116 == StringUnits("windowSize")
Units2118 == StringUnits("windowStep")
Units2120 == StringUnits("amp")
Units2121 == StringUnits("smooth")
Units2124 == StringUnits("threshold")
Units2141 == StringUnits("flow")
Units2172 == StringUnits("update")
Units2173 == StringUnits("tested")
Units2174 == StringUnits("expected")
Units2175 == StringUnits("doubleGain")
Units2176 == StringUnits("unitGain")
Units2177 == StringUnits("horizontalResponseScales")
Declarejclcod4f_2(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units2173, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, False)) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Declarejclcod4f_3(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units1186, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, Str(<<>>))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Declarejclcod4f_4(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units2174, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, Str(<<>>))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Assignjclcod4f_5(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units2173, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Ok(t.s, True))
Argumentsjclcod4f_6(s, ctx) ==
  LET a3 == IdentifierValue(s, ctx.lex, Units398, TRUE, <<>>) IN IF IsAbrupt(a3) THEN a3 ELSE
  Ok(a3.s, <<Num([k |-> "int", neg |-> FALSE, i |-> 6, m |-> <<>>, e |-> 0]), Num([k |-> "int", neg |-> FALSE, i |-> 5, m |-> <<>>, e |-> 0]), Val(a3)>>)
Units2178 == <<4588, 55407, 10, 17>>
Calljclcod4f_7(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units1840, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units2178, Val(c), Undefined, Argumentsjclcod4f_6(c.s, ctx), Units1840)
Units2179 == StringUnits("start")
Declarejclcod4f_8(s, ctx) ==
  LET l1 == Ok(s, LocalReference(1, TRUE, Units2179, TRUE)) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), GetValueThen(Calljclcod4f_7(l1.s, ctx))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Units2180 == <<4588, 55407, 11, 15>>
Calljclcod4f_10(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units1840, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units2180, Val(c), Undefined, Argumentsjclcod4f_6(c.s, ctx), Units1840)
Units2181 == StringUnits("end")
Declarejclcod4f_11(s, ctx) ==
  LET l1 == Ok(s, LocalReference(2, TRUE, Units2181, TRUE)) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), GetValueThen(Calljclcod4f_10(l1.s, ctx))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
MemberValuejclcod4f_12(s, ctx, pos) ==
  LET r == LocalValue(s, 1, Units2179) IN IF IsAbrupt(r) THEN r ELSE PropertyValue(r.s, Val(r), Str(Units143), pos)
Units2182 == <<4588, 55407, 12, 9>>
Memberjclcod4f_13(s, ctx) ==
  LET r == MemberValuejclcod4f_12(s, ctx, Units2182) IN IF IsAbrupt(r) THEN r ELSE MemberKeyThen(Val(r), TRUE, Ok(r.s, Num([k |-> "int", neg |-> FALSE, i |-> 14, m |-> <<>>, e |-> 0])))
Assignjclcod4f_14(s, ctx) ==
  LET t == Memberjclcod4f_13(s, ctx) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Ok(t.s, Num([k |-> "int", neg |-> FALSE, i |-> 255, m |-> <<>>, e |-> 0])))
MemberValuejclcod4f_15(s, ctx, pos) ==
  LET r == LocalValue(s, 2, Units2181) IN IF IsAbrupt(r) THEN r ELSE PropertyValue(r.s, Val(r), Str(Units143), pos)
Units2183 == <<4588, 55407, 13, 7>>
Memberjclcod4f_16(s, ctx) ==
  LET r == MemberValuejclcod4f_15(s, ctx, Units2183) IN IF IsAbrupt(r) THEN r ELSE MemberKeyThen(Val(r), TRUE, Ok(r.s, Num([k |-> "int", neg |-> FALSE, i |-> 13, m |-> <<>>, e |-> 0])))
Assignjclcod4f_17(s, ctx) ==
  LET t == Memberjclcod4f_16(s, ctx) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Ok(t.s, Num([k |-> "int", neg |-> FALSE, i |-> 255, m |-> <<>>, e |-> 0])))
Objectjclcod4f_19(s, ctx) ==
  LET o == OrdinaryObjectCreate(s, Intrinsic(s, "ObjectPrototype")) IN
  LET p1 == CreateDataThen(Val(o), Str(Units2112), Ok(o.s, Num([k |-> "int", neg |-> FALSE, i |-> 1, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(p1) THEN p1 ELSE
  LET p2 == CreateDataThen(Val(o), Str(Units2114), Ok(p1.s, Num([k |-> "int", neg |-> FALSE, i |-> 1, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(p2) THEN p2 ELSE
  LET p3 == CreateDataThen(Val(o), Str(Units2116), Ok(p2.s, Num([k |-> "int", neg |-> FALSE, i |-> 1, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(p3) THEN p3 ELSE
  LET p4 == CreateDataThen(Val(o), Str(Units2118), Ok(p3.s, Num([k |-> "int", neg |-> FALSE, i |-> 1, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(p4) THEN p4 ELSE
  LET p5 == CreateDataThen(Val(o), Str(Units2124), Unaryujf9l9mn_18(p4.s, ctx)) IN IF IsAbrupt(p5) THEN p5 ELSE
  LET p6 == CreateDataThen(Val(o), Str(Units2121), Ok(p5.s, Num([k |-> "int", neg |-> FALSE, i |-> 1, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(p6) THEN p6 ELSE
  LET p7 == CreateDataThen(Val(o), Str(Units2120), Ok(p6.s, Num([k |-> "int", neg |-> FALSE, i |-> 2, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(p7) THEN p7 ELSE
  Ok(p7.s, Val(o))
Argumentsjclcod4f_20(s, ctx) ==
  LET a1 == LocalValue(s, 1, Units2179) IN IF IsAbrupt(a1) THEN a1 ELSE
  LET a2 == Objectjclcod4f_19(a1.s, ctx) IN IF IsAbrupt(a2) THEN a2 ELSE
  Ok(a2.s, <<Val(a1), Val(a2)>>)
Units2184 == <<4588, 55407, 14, 16>>
Newjclcod4f_21(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units2108, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE NewNamedAt(Units2184, Val(r), Argumentsjclcod4f_20(r.s, ctx), Units2108)
Declarejclcod4f_22(s, ctx) ==
  LET l1 == Ok(s, LocalReference(3, TRUE, Units2141, TRUE)) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Newjclcod4f_21(l1.s, ctx)) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Argumentsjclcod4f_23(s, ctx) ==
  LET a1 == LocalValue(s, 2, Units2181) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Memberjclcod4f_24(s, ctx) ==
  LET r == LocalValue(s, 3, Units2141) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units2172), TRUE, Empty))
Units2185 == <<4588, 55407, 15, 24>>
Units2186 == StringUnits("flow.update")
Calljclcod4f_25(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_24(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units2185, Val(c).f, Val(c).this, Argumentsjclcod4f_23(c.s, ctx), Units2186)
MemberValuejclcod4f_26(s, ctx, pos) ==
  LET r == GetValueThen(Calljclcod4f_25(s, ctx)) IN IF IsAbrupt(r) THEN r ELSE PropertyValue(r.s, Val(r), Str(Units143), pos)
Units2187 == <<4588, 55407, 15, 36>>
Memberjclcod4f_27(s, ctx) ==
  LET r == MemberValuejclcod4f_26(s, ctx, Units2187) IN IF IsAbrupt(r) THEN r ELSE MemberKeyThen(Val(r), TRUE, Ok(r.s, Num([k |-> "int", neg |-> FALSE, i |-> 0, m |-> <<>>, e |-> 0])))
Argumentsjclcod4f_28(s, ctx) ==
  LET a1 == GetValueThen(Memberjclcod4f_27(s, ctx)) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units2188 == <<4588, 55407, 15, 12>>
Calljclcod4f_29(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units244, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units2188, Val(c), Undefined, Argumentsjclcod4f_28(c.s, ctx), Units244)
Assignjclcod4f_30(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units1186, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), GetValueThen(Calljclcod4f_29(t.s, ctx)))
Assignjclcod4f_31(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units2174, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Ok(t.s, Str(Units86)))
Statementsjclcod4f_32(s, ctx) ==
  LET q1 == StatementResult(Assignjclcod4f_5(s, ctx), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  LET q2 == StatementResult(Declarejclcod4f_8(q1.s, ctx), Val(q1)) IN IF IsAbrupt(q2) THEN q2 ELSE
  LET q3 == StatementResult(Declarejclcod4f_11(q2.s, ctx), Val(q2)) IN IF IsAbrupt(q3) THEN q3 ELSE
  LET q4 == StatementResult(Assignjclcod4f_14(q3.s, ctx), Val(q3)) IN IF IsAbrupt(q4) THEN q4 ELSE
  LET q5 == StatementResult(Assignjclcod4f_17(q4.s, ctx), Val(q4)) IN IF IsAbrupt(q5) THEN q5 ELSE
  LET q6 == StatementResult(Declarejclcod4f_22(q5.s, ctx), Val(q5)) IN IF IsAbrupt(q6) THEN q6 ELSE
  LET q7 == StatementResult(Assignjclcod4f_30(q6.s, ctx), Val(q6)) IN IF IsAbrupt(q7) THEN q7 ELSE
  StatementResult(Assignjclcod4f_31(q7.s, ctx), Val(q7))
Bodyjclcod4f_1(s, f, ctx, args) ==
  LET bodyCtx == [ctx EXCEPT !.var = ctx.lex] IN
  Statementsjclcod4f_32(s, bodyCtx)
CodeRecordjclcod4f_1 == [id |-> CodeBasejclcod4f + 1, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 1, 350>>, naming |-> [naming |-> "static", sfi |-> Units2175, inferred |-> Empty], bare |-> TRUE]
Arrowjclcod4f_33(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_1, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_34(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units2175, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_33(l1.s, ctx, Str(Units2175))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Units2189 == <<4588, 55407, 21, 17>>
Calljclcod4f_37(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units1840, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units2189, Val(c), Undefined, Argumentsjclcod4f_6(c.s, ctx), Units1840)
Declarejclcod4f_38(s, ctx) ==
  LET l1 == Ok(s, LocalReference(1, TRUE, Units2179, TRUE)) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), GetValueThen(Calljclcod4f_37(l1.s, ctx))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Units2190 == <<4588, 55407, 22, 15>>
Calljclcod4f_40(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units1840, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units2190, Val(c), Undefined, Argumentsjclcod4f_6(c.s, ctx), Units1840)
Declarejclcod4f_41(s, ctx) ==
  LET l1 == Ok(s, LocalReference(2, TRUE, Units2181, TRUE)) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), GetValueThen(Calljclcod4f_40(l1.s, ctx))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Units2191 == <<4588, 55407, 23, 9>>
Memberjclcod4f_43(s, ctx) ==
  LET r == MemberValuejclcod4f_12(s, ctx, Units2191) IN IF IsAbrupt(r) THEN r ELSE MemberKeyThen(Val(r), TRUE, Ok(r.s, Num([k |-> "int", neg |-> FALSE, i |-> 14, m |-> <<>>, e |-> 0])))
Assignjclcod4f_44(s, ctx) ==
  LET t == Memberjclcod4f_43(s, ctx) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Ok(t.s, Num([k |-> "int", neg |-> FALSE, i |-> 255, m |-> <<>>, e |-> 0])))
Units2192 == <<4588, 55407, 24, 7>>
Memberjclcod4f_46(s, ctx) ==
  LET r == MemberValuejclcod4f_15(s, ctx, Units2192) IN IF IsAbrupt(r) THEN r ELSE MemberKeyThen(Val(r), TRUE, Ok(r.s, Num([k |-> "int", neg |-> FALSE, i |-> 13, m |-> <<>>, e |-> 0])))
Assignjclcod4f_47(s, ctx) ==
  LET t == Memberjclcod4f_46(s, ctx) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Ok(t.s, Num([k |-> "int", neg |-> FALSE, i |-> 255, m |-> <<>>, e |-> 0])))
Objectjclcod4f_49(s, ctx) ==
  LET o == OrdinaryObjectCreate(s, Intrinsic(s, "ObjectPrototype")) IN
  LET p1 == CreateDataThen(Val(o), Str(Units2112), Ok(o.s, Num([k |-> "int", neg |-> FALSE, i |-> 1, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(p1) THEN p1 ELSE
  LET p2 == CreateDataThen(Val(o), Str(Units2114), Ok(p1.s, Num([k |-> "int", neg |-> FALSE, i |-> 1, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(p2) THEN p2 ELSE
  LET p3 == CreateDataThen(Val(o), Str(Units2116), Ok(p2.s, Num([k |-> "int", neg |-> FALSE, i |-> 1, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(p3) THEN p3 ELSE
  LET p4 == CreateDataThen(Val(o), Str(Units2118), Ok(p3.s, Num([k |-> "int", neg |-> FALSE, i |-> 1, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(p4) THEN p4 ELSE
  LET p5 == CreateDataThen(Val(o), Str(Units2124), Unaryujf9l9mn_18(p4.s, ctx)) IN IF IsAbrupt(p5) THEN p5 ELSE
  LET p6 == CreateDataThen(Val(o), Str(Units2121), Ok(p5.s, Num([k |-> "int", neg |-> FALSE, i |-> 1, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(p6) THEN p6 ELSE
  LET p7 == CreateDataThen(Val(o), Str(Units2120), Ok(p6.s, Num([k |-> "int", neg |-> FALSE, i |-> 1, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(p7) THEN p7 ELSE
  Ok(p7.s, Val(o))
Argumentsjclcod4f_50(s, ctx) ==
  LET a1 == LocalValue(s, 1, Units2179) IN IF IsAbrupt(a1) THEN a1 ELSE
  LET a2 == Objectjclcod4f_49(a1.s, ctx) IN IF IsAbrupt(a2) THEN a2 ELSE
  Ok(a2.s, <<Val(a1), Val(a2)>>)
Units2193 == <<4588, 55407, 25, 16>>
Newjclcod4f_51(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units2108, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE NewNamedAt(Units2193, Val(r), Argumentsjclcod4f_50(r.s, ctx), Units2108)
Declarejclcod4f_52(s, ctx) ==
  LET l1 == Ok(s, LocalReference(3, TRUE, Units2141, TRUE)) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Newjclcod4f_51(l1.s, ctx)) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Units2194 == <<4588, 55407, 26, 24>>
Calljclcod4f_55(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_24(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units2194, Val(c).f, Val(c).this, Argumentsjclcod4f_23(c.s, ctx), Units2186)
MemberValuejclcod4f_56(s, ctx, pos) ==
  LET r == GetValueThen(Calljclcod4f_55(s, ctx)) IN IF IsAbrupt(r) THEN r ELSE PropertyValue(r.s, Val(r), Str(Units143), pos)
Units2195 == <<4588, 55407, 26, 36>>
Memberjclcod4f_57(s, ctx) ==
  LET r == MemberValuejclcod4f_56(s, ctx, Units2195) IN IF IsAbrupt(r) THEN r ELSE MemberKeyThen(Val(r), TRUE, Ok(r.s, Num([k |-> "int", neg |-> FALSE, i |-> 0, m |-> <<>>, e |-> 0])))
Argumentsjclcod4f_58(s, ctx) ==
  LET a1 == GetValueThen(Memberjclcod4f_57(s, ctx)) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units2196 == <<4588, 55407, 26, 12>>
Calljclcod4f_59(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units244, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units2196, Val(c), Undefined, Argumentsjclcod4f_58(c.s, ctx), Units244)
Assignjclcod4f_60(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units1186, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), GetValueThen(Calljclcod4f_59(t.s, ctx)))
Assignjclcod4f_61(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units2174, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Ok(t.s, Str(Units36)))
Statementsjclcod4f_62(s, ctx) ==
  LET q1 == StatementResult(Assignjclcod4f_5(s, ctx), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  LET q2 == StatementResult(Declarejclcod4f_38(q1.s, ctx), Val(q1)) IN IF IsAbrupt(q2) THEN q2 ELSE
  LET q3 == StatementResult(Declarejclcod4f_41(q2.s, ctx), Val(q2)) IN IF IsAbrupt(q3) THEN q3 ELSE
  LET q4 == StatementResult(Assignjclcod4f_44(q3.s, ctx), Val(q3)) IN IF IsAbrupt(q4) THEN q4 ELSE
  LET q5 == StatementResult(Assignjclcod4f_47(q4.s, ctx), Val(q4)) IN IF IsAbrupt(q5) THEN q5 ELSE
  LET q6 == StatementResult(Declarejclcod4f_52(q5.s, ctx), Val(q5)) IN IF IsAbrupt(q6) THEN q6 ELSE
  LET q7 == StatementResult(Assignjclcod4f_60(q6.s, ctx), Val(q6)) IN IF IsAbrupt(q7) THEN q7 ELSE
  StatementResult(Assignjclcod4f_61(q7.s, ctx), Val(q7))
Bodyjclcod4f_2(s, f, ctx, args) ==
  LET bodyCtx == [ctx EXCEPT !.var = ctx.lex] IN
  Statementsjclcod4f_62(s, bodyCtx)
CodeRecordjclcod4f_2 == [id |-> CodeBasejclcod4f + 2, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 351, 700>>, naming |-> [naming |-> "static", sfi |-> Units2176, inferred |-> Empty], bare |-> TRUE]
Arrowjclcod4f_63(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_2, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_64(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units2176, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_63(l1.s, ctx, Str(Units2176))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Unaryjclcod4f_65(s, ctx) ==
  UnaryThen("!", IdentifierValue(s, ctx.lex, Units2173, TRUE, <<>>))
Binaryjclcod4f_66(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units1186, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE EqualityRightThen(Val(r), "===", IdentifierValue(r.s, ctx.lex, Units2174, TRUE, <<>>))
Logicaljclcod4f_67(s, ctx) ==
  LET r == Unaryjclcod4f_65(s, ctx) IN IF IsAbrupt(r) THEN r ELSE IF ToBooleanValue(Val(r)) THEN r ELSE Binaryjclcod4f_66(r.s, ctx)
CodeRecordjclcod4f_3 == [id |-> CodeBasejclcod4f + 3, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 701, 736>>, naming |-> [naming |-> "static", sfi |-> Units2177, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_68(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_3, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_69(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units2177, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_68(l1.s, ctx, Str(Units2177))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Codejclcod4f_1(s, f, ctx, args) ==
  LET r == Bodyjclcod4f_1([s EXCEPT !.frame = <<Empty, Empty, Empty>>], f, ctx, args) IN [r EXCEPT !.s.frame = s.frame]
Codejclcod4f_2(s, f, ctx, args) ==
  LET r == Bodyjclcod4f_2([s EXCEPT !.frame = <<Empty, Empty, Empty>>], f, ctx, args) IN [r EXCEPT !.s.frame = s.frame]
Codejclcod4f_3(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  LET e == Logicaljclcod4f_67(i.s, i.ctx) IN IF IsAbrupt(e) THEN e ELSE Abrupt(e.s, Completion("return", Val(e), Empty))
VARIABLE heap
vars == <<heap>>
Step1(a) ==
  LET s == StepStart(a[1])
      converted == [s |-> s, args |-> <<>>]
  IN FaultActionOf(s, <<100, 111, 117, 98, 108, 101, 71, 97, 105, 110>>, converted, {})
doubleGain == heap' \in ApplyTo(Step1, <<heap>>)
Step2(a) ==
  LET s == StepStart(a[1])
      converted == [s |-> s, args |-> <<>>]
  IN FaultActionOf(s, <<117, 110, 105, 116, 71, 97, 105, 110>>, converted, {})
unitGain == heap' \in ApplyTo(Step2, <<heap>>)
Check3(a) ==
  LET converted == [s |-> StepStart(a[1]), args |-> <<>>]
  IN HoldsOf(converted.s, <<104, 111, 114, 105, 122, 111, 110, 116, 97, 108, 82, 101, 115, 112, 111, 110, 115, 101, 83, 99, 97, 108, 101, 115>>, converted.args)
horizontalResponseScales == ApplyTo(Check3, <<heap>>)
InitialSet == ApplyTo(InitialStates, InitialState)
Init == heap \in InitialSet
Next == \/ doubleGain
        \/ unitGain
Spec == /\ Init
        /\ [][Next]_vars
====