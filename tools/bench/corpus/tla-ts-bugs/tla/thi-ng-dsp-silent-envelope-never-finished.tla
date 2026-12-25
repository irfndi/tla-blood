---- MODULE ProgramCode ----
EXTENDS ESRuntime, ESCanonical
CodeBasejclcod4f == 31
Units5 == StringUnits("adsr")
Units14 == StringUnits("next")
Units27 == StringUnits("take")
Units37 == StringUnits("reset")
Units99 == StringUnits("a")
Units100 == StringUnits("d")
Units101 == StringUnits("s")
Units102 == StringUnits("r")
Units107 == StringUnits("slen")
Units119 == StringUnits("setRelease")
Units167 == StringUnits("release")
Units170 == StringUnits("isDone")
Units204 == StringUnits("tested")
Units205 == StringUnits("result")
Units206 == StringUnits("expected")
Units207 == StringUnits("silentSustain")
Units208 == StringUnits("halfSustain")
Units209 == StringUnits("waitForRelease")
Units210 == StringUnits("changeAndReset")
Units211 == StringUnits("envelopeFinished")
Declarejclcod4f_2(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units204, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, False)) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Declarejclcod4f_3(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units205, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, Str(<<>>))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Declarejclcod4f_4(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units206, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, Str(<<>>))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Assignjclcod4f_5(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units204, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Ok(t.s, True))
Objectjclcod4f_6(s, ctx) ==
  LET o == OrdinaryObjectCreate(s, Intrinsic(s, "ObjectPrototype")) IN
  LET p1 == CreateDataThen(Val(o), Str(Units99), Ok(o.s, Num([k |-> "int", neg |-> FALSE, i |-> 2, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(p1) THEN p1 ELSE
  LET p2 == CreateDataThen(Val(o), Str(Units100), Ok(p1.s, Num([k |-> "int", neg |-> FALSE, i |-> 3, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(p2) THEN p2 ELSE
  LET p3 == CreateDataThen(Val(o), Str(Units101), Ok(p2.s, Num([k |-> "int", neg |-> FALSE, i |-> 0, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(p3) THEN p3 ELSE
  LET p4 == CreateDataThen(Val(o), Str(Units107), Ok(p3.s, Num([k |-> "int", neg |-> FALSE, i |-> 2, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(p4) THEN p4 ELSE
  LET p5 == CreateDataThen(Val(o), Str(Units102), Ok(p4.s, Num([k |-> "int", neg |-> FALSE, i |-> 4, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(p5) THEN p5 ELSE
  Ok(p5.s, Val(o))
Argumentsjclcod4f_7(s, ctx) ==
  LET a1 == Objectjclcod4f_6(s, ctx) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units212 == <<4588, 55407, 9, 15>>
Calljclcod4f_8(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units5, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units212, Val(c), Undefined, Argumentsjclcod4f_7(c.s, ctx), Units5)
Units213 == StringUnits("env")
Declarejclcod4f_9(s, ctx) ==
  LET l1 == Ok(s, LocalReference(1, TRUE, Units213, TRUE)) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), GetValueThen(Calljclcod4f_8(l1.s, ctx))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Memberjclcod4f_10(s, ctx) ==
  LET r == LocalValue(s, 1, Units213) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units27), TRUE, Empty))
Units214 == <<4588, 55407, 10, 7>>
Units215 == StringUnits("env.take")
Calljclcod4f_11(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_10(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units214, Val(c).f, Val(c).this, Ok(c.s, <<Num([k |-> "int", neg |-> FALSE, i |-> 32, m |-> <<>>, e |-> 0])>>), Units215)
Memberjclcod4f_12(s, ctx) ==
  LET r == LocalValue(s, 1, Units213) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units170), TRUE, Empty))
Units216 == <<4588, 55407, 11, 23>>
Units217 == StringUnits("env.isDone")
Calljclcod4f_13(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_12(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units216, Val(c).f, Val(c).this, Ok(c.s, <<>>), Units217)
Argumentsjclcod4f_14(s, ctx) ==
  LET a1 == GetValueThen(Calljclcod4f_13(s, ctx)) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units218 == StringUnits("String")
Units219 == <<4588, 55407, 11, 12>>
Calljclcod4f_15(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units218, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units219, Val(c), Undefined, Argumentsjclcod4f_14(c.s, ctx), Units218)
Assignjclcod4f_16(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units205, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), GetValueThen(Calljclcod4f_15(t.s, ctx)))
Units220 == StringUnits("true")
Assignjclcod4f_17(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units206, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Ok(t.s, Str(Units220)))
Statementsjclcod4f_18(s, ctx) ==
  LET q1 == StatementResult(Assignjclcod4f_5(s, ctx), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  LET q2 == StatementResult(Declarejclcod4f_9(q1.s, ctx), Val(q1)) IN IF IsAbrupt(q2) THEN q2 ELSE
  LET q3 == StatementResult(GetValueThen(Calljclcod4f_11(q2.s, ctx)), Val(q2)) IN IF IsAbrupt(q3) THEN q3 ELSE
  LET q4 == StatementResult(Assignjclcod4f_16(q3.s, ctx), Val(q3)) IN IF IsAbrupt(q4) THEN q4 ELSE
  StatementResult(Assignjclcod4f_17(q4.s, ctx), Val(q4))
Bodyjclcod4f_1(s, f, ctx, args) ==
  LET bodyCtx == [ctx EXCEPT !.var = ctx.lex] IN
  Statementsjclcod4f_18(s, bodyCtx)
CodeRecordjclcod4f_1 == [id |-> CodeBasejclcod4f + 1, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 1, 153>>, naming |-> [naming |-> "static", sfi |-> Units207, inferred |-> Empty], bare |-> TRUE]
Arrowjclcod4f_19(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_1, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_20(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units207, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_19(l1.s, ctx, Str(Units207))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Objectjclcod4f_22(s, ctx) ==
  LET o == OrdinaryObjectCreate(s, Intrinsic(s, "ObjectPrototype")) IN
  LET p1 == CreateDataThen(Val(o), Str(Units99), Ok(o.s, Num([k |-> "int", neg |-> FALSE, i |-> 2, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(p1) THEN p1 ELSE
  LET p2 == CreateDataThen(Val(o), Str(Units100), Ok(p1.s, Num([k |-> "int", neg |-> FALSE, i |-> 3, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(p2) THEN p2 ELSE
  LET p3 == CreateDataThen(Val(o), Str(Units101), Ok(p2.s, Num([k |-> "fin", neg |-> FALSE, i |-> 0, m |-> <<1>>, e |-> -1]))) IN IF IsAbrupt(p3) THEN p3 ELSE
  LET p4 == CreateDataThen(Val(o), Str(Units107), Ok(p3.s, Num([k |-> "int", neg |-> FALSE, i |-> 2, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(p4) THEN p4 ELSE
  LET p5 == CreateDataThen(Val(o), Str(Units102), Ok(p4.s, Num([k |-> "int", neg |-> FALSE, i |-> 4, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(p5) THEN p5 ELSE
  Ok(p5.s, Val(o))
Argumentsjclcod4f_23(s, ctx) ==
  LET a1 == Objectjclcod4f_22(s, ctx) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units221 == <<4588, 55407, 17, 15>>
Calljclcod4f_24(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units5, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units221, Val(c), Undefined, Argumentsjclcod4f_23(c.s, ctx), Units5)
Declarejclcod4f_25(s, ctx) ==
  LET l1 == Ok(s, LocalReference(1, TRUE, Units213, TRUE)) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), GetValueThen(Calljclcod4f_24(l1.s, ctx))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Units222 == <<4588, 55407, 18, 7>>
Calljclcod4f_27(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_10(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units222, Val(c).f, Val(c).this, Ok(c.s, <<Num([k |-> "int", neg |-> FALSE, i |-> 32, m |-> <<>>, e |-> 0])>>), Units215)
Units223 == <<4588, 55407, 19, 23>>
Calljclcod4f_29(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_12(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units223, Val(c).f, Val(c).this, Ok(c.s, <<>>), Units217)
Argumentsjclcod4f_30(s, ctx) ==
  LET a1 == GetValueThen(Calljclcod4f_29(s, ctx)) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units224 == <<4588, 55407, 19, 12>>
Calljclcod4f_31(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units218, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units224, Val(c), Undefined, Argumentsjclcod4f_30(c.s, ctx), Units218)
Assignjclcod4f_32(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units205, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), GetValueThen(Calljclcod4f_31(t.s, ctx)))
Statementsjclcod4f_34(s, ctx) ==
  LET q1 == StatementResult(Assignjclcod4f_5(s, ctx), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  LET q2 == StatementResult(Declarejclcod4f_25(q1.s, ctx), Val(q1)) IN IF IsAbrupt(q2) THEN q2 ELSE
  LET q3 == StatementResult(GetValueThen(Calljclcod4f_27(q2.s, ctx)), Val(q2)) IN IF IsAbrupt(q3) THEN q3 ELSE
  LET q4 == StatementResult(Assignjclcod4f_32(q3.s, ctx), Val(q3)) IN IF IsAbrupt(q4) THEN q4 ELSE
  StatementResult(Assignjclcod4f_17(q4.s, ctx), Val(q4))
Bodyjclcod4f_2(s, f, ctx, args) ==
  LET bodyCtx == [ctx EXCEPT !.var = ctx.lex] IN
  Statementsjclcod4f_34(s, bodyCtx)
CodeRecordjclcod4f_2 == [id |-> CodeBasejclcod4f + 2, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 154, 308>>, naming |-> [naming |-> "static", sfi |-> Units208, inferred |-> Empty], bare |-> TRUE]
Arrowjclcod4f_35(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_2, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_36(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units208, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_35(l1.s, ctx, Str(Units208))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Objectjclcod4f_38(s, ctx) ==
  LET o == OrdinaryObjectCreate(s, Intrinsic(s, "ObjectPrototype")) IN
  LET p1 == CreateDataThen(Val(o), Str(Units99), Ok(o.s, Num([k |-> "int", neg |-> FALSE, i |-> 2, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(p1) THEN p1 ELSE
  LET p2 == CreateDataThen(Val(o), Str(Units100), Ok(p1.s, Num([k |-> "int", neg |-> FALSE, i |-> 3, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(p2) THEN p2 ELSE
  LET p3 == CreateDataThen(Val(o), Str(Units101), Ok(p2.s, Num([k |-> "int", neg |-> FALSE, i |-> 0, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(p3) THEN p3 ELSE
  LET p4 == CreateDataThen(Val(o), Str(Units102), Ok(p3.s, Num([k |-> "int", neg |-> FALSE, i |-> 64, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(p4) THEN p4 ELSE
  Ok(p4.s, Val(o))
Argumentsjclcod4f_39(s, ctx) ==
  LET a1 == Objectjclcod4f_38(s, ctx) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units225 == <<4588, 55407, 25, 15>>
Calljclcod4f_40(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units5, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units225, Val(c), Undefined, Argumentsjclcod4f_39(c.s, ctx), Units5)
Declarejclcod4f_41(s, ctx) ==
  LET l1 == Ok(s, LocalReference(1, TRUE, Units213, TRUE)) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), GetValueThen(Calljclcod4f_40(l1.s, ctx))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Units226 == <<4588, 55407, 26, 7>>
Calljclcod4f_43(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_10(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units226, Val(c).f, Val(c).this, Ok(c.s, <<Num([k |-> "int", neg |-> FALSE, i |-> 32, m |-> <<>>, e |-> 0])>>), Units215)
Memberjclcod4f_44(s, ctx) ==
  LET r == LocalValue(s, 1, Units213) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units167), TRUE, Empty))
Units227 == <<4588, 55407, 27, 7>>
Units228 == StringUnits("env.release")
Calljclcod4f_45(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_44(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units227, Val(c).f, Val(c).this, Ok(c.s, <<>>), Units228)
Units229 == <<4588, 55407, 28, 7>>
Calljclcod4f_47(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_10(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units229, Val(c).f, Val(c).this, Ok(c.s, <<Num([k |-> "int", neg |-> FALSE, i |-> 63, m |-> <<>>, e |-> 0])>>), Units215)
Units230 == <<4588, 55407, 29, 23>>
Calljclcod4f_49(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_12(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units230, Val(c).f, Val(c).this, Ok(c.s, <<>>), Units217)
Argumentsjclcod4f_50(s, ctx) ==
  LET a1 == GetValueThen(Calljclcod4f_49(s, ctx)) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units231 == <<4588, 55407, 29, 12>>
Calljclcod4f_51(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units218, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units231, Val(c), Undefined, Argumentsjclcod4f_50(c.s, ctx), Units218)
Assignjclcod4f_52(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units205, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), GetValueThen(Calljclcod4f_51(t.s, ctx)))
Units232 == StringUnits("false")
Assignjclcod4f_53(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units206, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Ok(t.s, Str(Units232)))
Statementsjclcod4f_54(s, ctx) ==
  LET q1 == StatementResult(Assignjclcod4f_5(s, ctx), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  LET q2 == StatementResult(Declarejclcod4f_41(q1.s, ctx), Val(q1)) IN IF IsAbrupt(q2) THEN q2 ELSE
  LET q3 == StatementResult(GetValueThen(Calljclcod4f_43(q2.s, ctx)), Val(q2)) IN IF IsAbrupt(q3) THEN q3 ELSE
  LET q4 == StatementResult(GetValueThen(Calljclcod4f_45(q3.s, ctx)), Val(q3)) IN IF IsAbrupt(q4) THEN q4 ELSE
  LET q5 == StatementResult(GetValueThen(Calljclcod4f_47(q4.s, ctx)), Val(q4)) IN IF IsAbrupt(q5) THEN q5 ELSE
  LET q6 == StatementResult(Assignjclcod4f_52(q5.s, ctx), Val(q5)) IN IF IsAbrupt(q6) THEN q6 ELSE
  StatementResult(Assignjclcod4f_53(q6.s, ctx), Val(q6))
Bodyjclcod4f_3(s, f, ctx, args) ==
  LET bodyCtx == [ctx EXCEPT !.var = ctx.lex] IN
  Statementsjclcod4f_54(s, bodyCtx)
CodeRecordjclcod4f_3 == [id |-> CodeBasejclcod4f + 3, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 309, 487>>, naming |-> [naming |-> "static", sfi |-> Units209, inferred |-> Empty], bare |-> TRUE]
Arrowjclcod4f_55(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_3, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_56(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units209, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_55(l1.s, ctx, Str(Units209))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Objectjclcod4f_58(s, ctx) ==
  LET o == OrdinaryObjectCreate(s, Intrinsic(s, "ObjectPrototype")) IN
  LET p1 == CreateDataThen(Val(o), Str(Units99), Ok(o.s, Num([k |-> "int", neg |-> FALSE, i |-> 2, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(p1) THEN p1 ELSE
  LET p2 == CreateDataThen(Val(o), Str(Units100), Ok(p1.s, Num([k |-> "int", neg |-> FALSE, i |-> 3, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(p2) THEN p2 ELSE
  LET p3 == CreateDataThen(Val(o), Str(Units101), Ok(p2.s, Num([k |-> "int", neg |-> FALSE, i |-> 0, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(p3) THEN p3 ELSE
  LET p4 == CreateDataThen(Val(o), Str(Units102), Ok(p3.s, Num([k |-> "int", neg |-> FALSE, i |-> 4, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(p4) THEN p4 ELSE
  Ok(p4.s, Val(o))
Argumentsjclcod4f_59(s, ctx) ==
  LET a1 == Objectjclcod4f_58(s, ctx) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units233 == <<4588, 55407, 35, 15>>
Calljclcod4f_60(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units5, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units233, Val(c), Undefined, Argumentsjclcod4f_59(c.s, ctx), Units5)
Declarejclcod4f_61(s, ctx) ==
  LET l1 == Ok(s, LocalReference(1, TRUE, Units213, TRUE)) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), GetValueThen(Calljclcod4f_60(l1.s, ctx))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Units234 == <<4588, 55407, 36, 7>>
Calljclcod4f_63(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_10(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units234, Val(c).f, Val(c).this, Ok(c.s, <<Num([k |-> "int", neg |-> FALSE, i |-> 32, m |-> <<>>, e |-> 0])>>), Units215)
Units235 == <<4588, 55407, 37, 7>>
Calljclcod4f_65(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_44(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units235, Val(c).f, Val(c).this, Ok(c.s, <<>>), Units228)
Memberjclcod4f_66(s, ctx) ==
  LET r == LocalValue(s, 1, Units213) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units14), TRUE, Empty))
Units236 == <<4588, 55407, 38, 7>>
Units237 == StringUnits("env.next")
Calljclcod4f_67(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_66(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units236, Val(c).f, Val(c).this, Ok(c.s, <<>>), Units237)
Memberjclcod4f_68(s, ctx) ==
  LET r == LocalValue(s, 1, Units213) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units119), TRUE, Empty))
Units238 == <<4588, 55407, 39, 7>>
Units239 == StringUnits("env.setRelease")
Calljclcod4f_69(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_68(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units238, Val(c).f, Val(c).this, Ok(c.s, <<Num([k |-> "int", neg |-> FALSE, i |-> 64, m |-> <<>>, e |-> 0])>>), Units239)
Units240 == <<4588, 55407, 40, 7>>
Calljclcod4f_71(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_44(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units240, Val(c).f, Val(c).this, Ok(c.s, <<>>), Units228)
Units241 == <<4588, 55407, 41, 7>>
Calljclcod4f_73(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_10(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units241, Val(c).f, Val(c).this, Ok(c.s, <<Num([k |-> "int", neg |-> FALSE, i |-> 7, m |-> <<>>, e |-> 0])>>), Units215)
Units242 == <<4588, 55407, 42, 21>>
Calljclcod4f_75(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_12(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units242, Val(c).f, Val(c).this, Ok(c.s, <<>>), Units217)
Units243 == StringUnits("first")
Declarejclcod4f_76(s, ctx) ==
  LET l1 == Ok(s, LocalReference(2, TRUE, Units243, TRUE)) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), GetValueThen(Calljclcod4f_75(l1.s, ctx))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Memberjclcod4f_77(s, ctx) ==
  LET r == LocalValue(s, 1, Units213) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units37), TRUE, Empty))
Units244 == <<4588, 55407, 43, 7>>
Units245 == StringUnits("env.reset")
Calljclcod4f_78(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_77(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units244, Val(c).f, Val(c).this, Ok(c.s, <<>>), Units245)
Units246 == <<4588, 55407, 44, 7>>
Calljclcod4f_80(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_10(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units246, Val(c).f, Val(c).this, Ok(c.s, <<Num([k |-> "int", neg |-> FALSE, i |-> 32, m |-> <<>>, e |-> 0])>>), Units215)
Units247 == <<4588, 55407, 45, 7>>
Calljclcod4f_82(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_44(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units247, Val(c).f, Val(c).this, Ok(c.s, <<>>), Units228)
Units248 == <<4588, 55407, 46, 7>>
Calljclcod4f_84(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_10(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units248, Val(c).f, Val(c).this, Ok(c.s, <<Num([k |-> "int", neg |-> FALSE, i |-> 8, m |-> <<>>, e |-> 0])>>), Units215)
Argumentsjclcod4f_85(s, ctx) ==
  LET a1 == LocalValue(s, 2, Units243) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units249 == <<4588, 55407, 47, 12>>
Calljclcod4f_86(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units218, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units249, Val(c), Undefined, Argumentsjclcod4f_85(c.s, ctx), Units218)
Binaryjclcod4f_87(s, ctx) ==
  LET r == GetValueThen(Calljclcod4f_86(s, ctx)) IN IF IsAbrupt(r) THEN r ELSE BinaryRightThen(Val(r), "+", Ok(r.s, Str(<<47>>)))
Units250 == <<4588, 55407, 47, 45>>
Calljclcod4f_89(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_12(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units250, Val(c).f, Val(c).this, Ok(c.s, <<>>), Units217)
Argumentsjclcod4f_90(s, ctx) ==
  LET a1 == GetValueThen(Calljclcod4f_89(s, ctx)) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units251 == <<4588, 55407, 47, 34>>
Calljclcod4f_91(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units218, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units251, Val(c), Undefined, Argumentsjclcod4f_90(c.s, ctx), Units218)
Binaryjclcod4f_92(s, ctx) ==
  LET r == Binaryjclcod4f_87(s, ctx) IN IF IsAbrupt(r) THEN r ELSE BinaryRightThen(Val(r), "+", GetValueThen(Calljclcod4f_91(r.s, ctx)))
Assignjclcod4f_93(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units205, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Binaryjclcod4f_92(t.s, ctx))
Units252 == StringUnits("true/false")
Assignjclcod4f_94(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units206, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Ok(t.s, Str(Units252)))
Statementsjclcod4f_95(s, ctx) ==
  LET q1 == StatementResult(Assignjclcod4f_5(s, ctx), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  LET q2 == StatementResult(Declarejclcod4f_61(q1.s, ctx), Val(q1)) IN IF IsAbrupt(q2) THEN q2 ELSE
  LET q3 == StatementResult(GetValueThen(Calljclcod4f_63(q2.s, ctx)), Val(q2)) IN IF IsAbrupt(q3) THEN q3 ELSE
  LET q4 == StatementResult(GetValueThen(Calljclcod4f_65(q3.s, ctx)), Val(q3)) IN IF IsAbrupt(q4) THEN q4 ELSE
  LET q5 == StatementResult(GetValueThen(Calljclcod4f_67(q4.s, ctx)), Val(q4)) IN IF IsAbrupt(q5) THEN q5 ELSE
  LET q6 == StatementResult(GetValueThen(Calljclcod4f_69(q5.s, ctx)), Val(q5)) IN IF IsAbrupt(q6) THEN q6 ELSE
  LET q7 == StatementResult(GetValueThen(Calljclcod4f_71(q6.s, ctx)), Val(q6)) IN IF IsAbrupt(q7) THEN q7 ELSE
  LET q8 == StatementResult(GetValueThen(Calljclcod4f_73(q7.s, ctx)), Val(q7)) IN IF IsAbrupt(q8) THEN q8 ELSE
  LET q9 == StatementResult(Declarejclcod4f_76(q8.s, ctx), Val(q8)) IN IF IsAbrupt(q9) THEN q9 ELSE
  LET q10 == StatementResult(GetValueThen(Calljclcod4f_78(q9.s, ctx)), Val(q9)) IN IF IsAbrupt(q10) THEN q10 ELSE
  LET q11 == StatementResult(GetValueThen(Calljclcod4f_80(q10.s, ctx)), Val(q10)) IN IF IsAbrupt(q11) THEN q11 ELSE
  LET q12 == StatementResult(GetValueThen(Calljclcod4f_82(q11.s, ctx)), Val(q11)) IN IF IsAbrupt(q12) THEN q12 ELSE
  LET q13 == StatementResult(GetValueThen(Calljclcod4f_84(q12.s, ctx)), Val(q12)) IN IF IsAbrupt(q13) THEN q13 ELSE
  LET q14 == StatementResult(Assignjclcod4f_93(q13.s, ctx), Val(q13)) IN IF IsAbrupt(q14) THEN q14 ELSE
  StatementResult(Assignjclcod4f_94(q14.s, ctx), Val(q14))
Bodyjclcod4f_4(s, f, ctx, args) ==
  LET bodyCtx == [ctx EXCEPT !.var = ctx.lex] IN
  Statementsjclcod4f_95(s, bodyCtx)
CodeRecordjclcod4f_4 == [id |-> CodeBasejclcod4f + 4, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 488, 837>>, naming |-> [naming |-> "static", sfi |-> Units210, inferred |-> Empty], bare |-> TRUE]
Arrowjclcod4f_96(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_4, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_97(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units210, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_96(l1.s, ctx, Str(Units210))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Unaryjclcod4f_98(s, ctx) ==
  UnaryThen("!", IdentifierValue(s, ctx.lex, Units204, TRUE, <<>>))
Binaryjclcod4f_99(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units205, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE EqualityRightThen(Val(r), "===", IdentifierValue(r.s, ctx.lex, Units206, TRUE, <<>>))
Logicaljclcod4f_100(s, ctx) ==
  LET r == Unaryjclcod4f_98(s, ctx) IN IF IsAbrupt(r) THEN r ELSE IF ToBooleanValue(Val(r)) THEN r ELSE Binaryjclcod4f_99(r.s, ctx)
CodeRecordjclcod4f_5 == [id |-> CodeBasejclcod4f + 5, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 838, 873>>, naming |-> [naming |-> "static", sfi |-> Units211, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_101(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_5, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_102(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units211, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_101(l1.s, ctx, Str(Units211))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Codejclcod4f_1(s, f, ctx, args) ==
  LET r == Bodyjclcod4f_1([s EXCEPT !.frame = <<Empty>>], f, ctx, args) IN [r EXCEPT !.s.frame = s.frame]
Codejclcod4f_2(s, f, ctx, args) ==
  LET r == Bodyjclcod4f_2([s EXCEPT !.frame = <<Empty>>], f, ctx, args) IN [r EXCEPT !.s.frame = s.frame]
Codejclcod4f_3(s, f, ctx, args) ==
  LET r == Bodyjclcod4f_3([s EXCEPT !.frame = <<Empty>>], f, ctx, args) IN [r EXCEPT !.s.frame = s.frame]
Codejclcod4f_4(s, f, ctx, args) ==
  LET r == Bodyjclcod4f_4([s EXCEPT !.frame = <<Empty, Empty>>], f, ctx, args) IN [r EXCEPT !.s.frame = s.frame]
Codejclcod4f_5(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  LET e == Logicaljclcod4f_100(i.s, i.ctx) IN IF IsAbrupt(e) THEN e ELSE Abrupt(e.s, Completion("return", Val(e), Empty))
VARIABLE heap
vars == <<heap>>
Step1(a) ==
  LET s == StepStart(a[1])
      converted == [s |-> s, args |-> <<>>]
  IN FaultActionOf(s, <<115, 105, 108, 101, 110, 116, 83, 117, 115, 116, 97, 105, 110>>, converted, {}, a, "silentSustain throws: ", ", at model.ts:7")
silentSustain == heap' \in ApplyTo(Step1, <<heap>>)
Step2(a) ==
  LET s == StepStart(a[1])
      converted == [s |-> s, args |-> <<>>]
  IN FaultActionOf(s, <<104, 97, 108, 102, 83, 117, 115, 116, 97, 105, 110>>, converted, {}, a, "halfSustain throws: ", ", at model.ts:15")
halfSustain == heap' \in ApplyTo(Step2, <<heap>>)
Step3(a) ==
  LET s == StepStart(a[1])
      converted == [s |-> s, args |-> <<>>]
  IN FaultActionOf(s, <<119, 97, 105, 116, 70, 111, 114, 82, 101, 108, 101, 97, 115, 101>>, converted, {}, a, "waitForRelease throws: ", ", at model.ts:23")
waitForRelease == heap' \in ApplyTo(Step3, <<heap>>)
Step4(a) ==
  LET s == StepStart(a[1])
      converted == [s |-> s, args |-> <<>>]
  IN FaultActionOf(s, <<99, 104, 97, 110, 103, 101, 65, 110, 100, 82, 101, 115, 101, 116>>, converted, {}, a, "changeAndReset throws: ", ", at model.ts:33")
changeAndReset == heap' \in ApplyTo(Step4, <<heap>>)
Check5(a) ==
  LET converted == [s |-> StepStart(a[1]), args |-> <<>>]
  IN HoldsOf(converted.s, <<101, 110, 118, 101, 108, 111, 112, 101, 70, 105, 110, 105, 115, 104, 101, 100>>, converted.args)
envelopeFinished == ApplyTo(Check5, <<heap>>)
InitialSet == ApplyTo(InitialStates, InitialState)
Init == heap \in InitialSet
Next == \/ silentSustain
        \/ halfSustain
        \/ waitForRelease
        \/ changeAndReset
Spec == /\ Init
        /\ [][Next]_vars
====