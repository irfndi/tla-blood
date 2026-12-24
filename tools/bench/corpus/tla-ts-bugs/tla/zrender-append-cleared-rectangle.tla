---- MODULE ProgramCode ----
EXTENDS ESRuntime, ESCanonical
CodeBasejclcod4f == 167
Units274 == StringUnits("default")
Units423 == StringUnits("width")
Units443 == StringUnits("target")
Units506 == StringUnits("rect")
Units539 == StringUnits("source")
Units984 == StringUnits("beginPath")
Units1112 == StringUnits("appendPath")
Units1180 == StringUnits("getBoundingRect")
Units1238 == StringUnits("tested")
Units1239 == StringUnits("result")
Units1240 == StringUnits("expected")
Units1241 == StringUnits("redrawBar")
Units1242 == StringUnits("freshBar")
Units1243 == StringUnits("widthMatchesBar")
Declarejclcod4f_2(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units1238, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, False)) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Declarejclcod4f_3(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units1239, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, Str(<<>>))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Declarejclcod4f_4(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units1240, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, Str(<<>>))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Assignjclcod4f_5(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units1238, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Ok(t.s, True))
Units1244 == StringUnits("paths")
MemberValuejclcod4f_6(s, ctx, pos) ==
  LET r == IdentifierValue(s, ctx.lex, Units1244, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE PropertyValue(r.s, Val(r), Str(Units274), pos)
Units1245 == <<4588, 55407, 9, 28>>
Units1246 == <<4588, 55407, 9, 18>>
Units1247 == StringUnits("paths.default")
Newjclcod4f_7(s, ctx) ==
  LET r == MemberValuejclcod4f_6(s, ctx, Units1245) IN IF IsAbrupt(r) THEN r ELSE NewNamedAt(Units1246, Val(r), Ok(r.s, <<>>), Units1247)
Declarejclcod4f_8(s, ctx) ==
  LET l1 == Ok(s, LocalReference(1, TRUE, Units539, TRUE)) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Newjclcod4f_7(l1.s, ctx)) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Memberjclcod4f_9(s, ctx) ==
  LET r == LocalValue(s, 1, Units539) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units506), TRUE, Empty))
Units1248 == <<4588, 55407, 10, 10>>
Units1249 == StringUnits("source.rect")
Calljclcod4f_10(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_9(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units1248, Val(c).f, Val(c).this, Ok(c.s, <<Num([k |-> "int", neg |-> FALSE, i |-> 0, m |-> <<>>, e |-> 0]), Num([k |-> "int", neg |-> FALSE, i |-> 0, m |-> <<>>, e |-> 0]), Num([k |-> "int", neg |-> FALSE, i |-> 2, m |-> <<>>, e |-> 0]), Num([k |-> "int", neg |-> FALSE, i |-> 2, m |-> <<>>, e |-> 0])>>), Units1249)
Units1250 == <<4588, 55407, 11, 10>>
Calljclcod4f_12(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_9(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units1250, Val(c).f, Val(c).this, Ok(c.s, <<Num([k |-> "int", neg |-> FALSE, i |-> 50, m |-> <<>>, e |-> 0]), Num([k |-> "int", neg |-> FALSE, i |-> 0, m |-> <<>>, e |-> 0]), Num([k |-> "int", neg |-> FALSE, i |-> 10, m |-> <<>>, e |-> 0]), Num([k |-> "int", neg |-> FALSE, i |-> 2, m |-> <<>>, e |-> 0])>>), Units1249)
Memberjclcod4f_13(s, ctx) ==
  LET r == LocalValue(s, 1, Units539) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units984), TRUE, Empty))
Units1251 == <<4588, 55407, 12, 10>>
Units1252 == StringUnits("source.beginPath")
Calljclcod4f_14(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_13(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units1251, Val(c).f, Val(c).this, Ok(c.s, <<>>), Units1252)
Units1253 == <<4588, 55407, 13, 10>>
Calljclcod4f_16(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_9(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units1253, Val(c).f, Val(c).this, Ok(c.s, <<Num([k |-> "int", neg |-> FALSE, i |-> 0, m |-> <<>>, e |-> 0]), Num([k |-> "int", neg |-> FALSE, i |-> 0, m |-> <<>>, e |-> 0]), Num([k |-> "int", neg |-> FALSE, i |-> 8, m |-> <<>>, e |-> 0]), Num([k |-> "int", neg |-> FALSE, i |-> 2, m |-> <<>>, e |-> 0])>>), Units1249)
Units1254 == <<4588, 55407, 14, 28>>
Units1255 == <<4588, 55407, 14, 18>>
Newjclcod4f_18(s, ctx) ==
  LET r == MemberValuejclcod4f_6(s, ctx, Units1254) IN IF IsAbrupt(r) THEN r ELSE NewNamedAt(Units1255, Val(r), Ok(r.s, <<>>), Units1247)
Declarejclcod4f_19(s, ctx) ==
  LET l1 == Ok(s, LocalReference(2, TRUE, Units443, TRUE)) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Newjclcod4f_18(l1.s, ctx)) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Argumentsjclcod4f_20(s, ctx) ==
  LET a1 == LocalValue(s, 1, Units539) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Memberjclcod4f_21(s, ctx) ==
  LET r == LocalValue(s, 2, Units443) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units1112), TRUE, Empty))
Units1256 == <<4588, 55407, 15, 10>>
Units1257 == StringUnits("target.appendPath")
Calljclcod4f_22(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_21(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units1256, Val(c).f, Val(c).this, Argumentsjclcod4f_20(c.s, ctx), Units1257)
Memberjclcod4f_23(s, ctx) ==
  LET r == LocalValue(s, 2, Units443) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units1180), TRUE, Empty))
Units1258 == <<4588, 55407, 16, 26>>
Units1259 == StringUnits("target.getBoundingRect")
Calljclcod4f_24(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_23(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units1258, Val(c).f, Val(c).this, Ok(c.s, <<>>), Units1259)
MemberValuejclcod4f_25(s, ctx, pos) ==
  LET r == GetValueThen(Calljclcod4f_24(s, ctx)) IN IF IsAbrupt(r) THEN r ELSE PropertyValue(r.s, Val(r), Str(Units423), pos)
Units1260 == <<4588, 55407, 16, 44>>
Argumentsjclcod4f_26(s, ctx) ==
  LET a1 == MemberValuejclcod4f_25(s, ctx, Units1260) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units1261 == StringUnits("String")
Units1262 == <<4588, 55407, 16, 12>>
Calljclcod4f_27(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units1261, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units1262, Val(c), Undefined, Argumentsjclcod4f_26(c.s, ctx), Units1261)
Assignjclcod4f_28(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units1239, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), GetValueThen(Calljclcod4f_27(t.s, ctx)))
Assignjclcod4f_29(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units1240, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Ok(t.s, Str(<<56>>)))
Statementsjclcod4f_30(s, ctx) ==
  LET q1 == StatementResult(Assignjclcod4f_5(s, ctx), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  LET q2 == StatementResult(Declarejclcod4f_8(q1.s, ctx), Val(q1)) IN IF IsAbrupt(q2) THEN q2 ELSE
  LET q3 == StatementResult(GetValueThen(Calljclcod4f_10(q2.s, ctx)), Val(q2)) IN IF IsAbrupt(q3) THEN q3 ELSE
  LET q4 == StatementResult(GetValueThen(Calljclcod4f_12(q3.s, ctx)), Val(q3)) IN IF IsAbrupt(q4) THEN q4 ELSE
  LET q5 == StatementResult(GetValueThen(Calljclcod4f_14(q4.s, ctx)), Val(q4)) IN IF IsAbrupt(q5) THEN q5 ELSE
  LET q6 == StatementResult(GetValueThen(Calljclcod4f_16(q5.s, ctx)), Val(q5)) IN IF IsAbrupt(q6) THEN q6 ELSE
  LET q7 == StatementResult(Declarejclcod4f_19(q6.s, ctx), Val(q6)) IN IF IsAbrupt(q7) THEN q7 ELSE
  LET q8 == StatementResult(GetValueThen(Calljclcod4f_22(q7.s, ctx)), Val(q7)) IN IF IsAbrupt(q8) THEN q8 ELSE
  LET q9 == StatementResult(Assignjclcod4f_28(q8.s, ctx), Val(q8)) IN IF IsAbrupt(q9) THEN q9 ELSE
  StatementResult(Assignjclcod4f_29(q9.s, ctx), Val(q9))
Bodyjclcod4f_1(s, f, ctx, args) ==
  LET bodyCtx == [ctx EXCEPT !.var = ctx.lex] IN
  Statementsjclcod4f_30(s, bodyCtx)
CodeRecordjclcod4f_1 == [id |-> CodeBasejclcod4f + 1, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 1, 305>>, naming |-> [naming |-> "static", sfi |-> Units1241, inferred |-> Empty], bare |-> TRUE]
Arrowjclcod4f_31(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_1, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_32(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units1241, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_31(l1.s, ctx, Str(Units1241))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Units1263 == <<4588, 55407, 22, 28>>
Units1264 == <<4588, 55407, 22, 18>>
Newjclcod4f_35(s, ctx) ==
  LET r == MemberValuejclcod4f_6(s, ctx, Units1263) IN IF IsAbrupt(r) THEN r ELSE NewNamedAt(Units1264, Val(r), Ok(r.s, <<>>), Units1247)
Declarejclcod4f_36(s, ctx) ==
  LET l1 == Ok(s, LocalReference(1, TRUE, Units539, TRUE)) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Newjclcod4f_35(l1.s, ctx)) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Units1265 == <<4588, 55407, 23, 10>>
Calljclcod4f_38(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_9(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units1265, Val(c).f, Val(c).this, Ok(c.s, <<Num([k |-> "int", neg |-> FALSE, i |-> 0, m |-> <<>>, e |-> 0]), Num([k |-> "int", neg |-> FALSE, i |-> 0, m |-> <<>>, e |-> 0]), Num([k |-> "int", neg |-> FALSE, i |-> 8, m |-> <<>>, e |-> 0]), Num([k |-> "int", neg |-> FALSE, i |-> 2, m |-> <<>>, e |-> 0])>>), Units1249)
Units1266 == <<4588, 55407, 24, 28>>
Units1267 == <<4588, 55407, 24, 18>>
Newjclcod4f_40(s, ctx) ==
  LET r == MemberValuejclcod4f_6(s, ctx, Units1266) IN IF IsAbrupt(r) THEN r ELSE NewNamedAt(Units1267, Val(r), Ok(r.s, <<>>), Units1247)
Declarejclcod4f_41(s, ctx) ==
  LET l1 == Ok(s, LocalReference(2, TRUE, Units443, TRUE)) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Newjclcod4f_40(l1.s, ctx)) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Units1268 == <<4588, 55407, 25, 10>>
Calljclcod4f_44(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_21(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units1268, Val(c).f, Val(c).this, Argumentsjclcod4f_20(c.s, ctx), Units1257)
Units1269 == <<4588, 55407, 26, 26>>
Calljclcod4f_46(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_23(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units1269, Val(c).f, Val(c).this, Ok(c.s, <<>>), Units1259)
MemberValuejclcod4f_47(s, ctx, pos) ==
  LET r == GetValueThen(Calljclcod4f_46(s, ctx)) IN IF IsAbrupt(r) THEN r ELSE PropertyValue(r.s, Val(r), Str(Units423), pos)
Units1270 == <<4588, 55407, 26, 44>>
Argumentsjclcod4f_48(s, ctx) ==
  LET a1 == MemberValuejclcod4f_47(s, ctx, Units1270) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units1271 == <<4588, 55407, 26, 12>>
Calljclcod4f_49(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units1261, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units1271, Val(c), Undefined, Argumentsjclcod4f_48(c.s, ctx), Units1261)
Assignjclcod4f_50(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units1239, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), GetValueThen(Calljclcod4f_49(t.s, ctx)))
Statementsjclcod4f_52(s, ctx) ==
  LET q1 == StatementResult(Assignjclcod4f_5(s, ctx), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  LET q2 == StatementResult(Declarejclcod4f_36(q1.s, ctx), Val(q1)) IN IF IsAbrupt(q2) THEN q2 ELSE
  LET q3 == StatementResult(GetValueThen(Calljclcod4f_38(q2.s, ctx)), Val(q2)) IN IF IsAbrupt(q3) THEN q3 ELSE
  LET q4 == StatementResult(Declarejclcod4f_41(q3.s, ctx), Val(q3)) IN IF IsAbrupt(q4) THEN q4 ELSE
  LET q5 == StatementResult(GetValueThen(Calljclcod4f_44(q4.s, ctx)), Val(q4)) IN IF IsAbrupt(q5) THEN q5 ELSE
  LET q6 == StatementResult(Assignjclcod4f_50(q5.s, ctx), Val(q5)) IN IF IsAbrupt(q6) THEN q6 ELSE
  StatementResult(Assignjclcod4f_29(q6.s, ctx), Val(q6))
Bodyjclcod4f_2(s, f, ctx, args) ==
  LET bodyCtx == [ctx EXCEPT !.var = ctx.lex] IN
  Statementsjclcod4f_52(s, bodyCtx)
CodeRecordjclcod4f_2 == [id |-> CodeBasejclcod4f + 2, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 306, 532>>, naming |-> [naming |-> "static", sfi |-> Units1242, inferred |-> Empty], bare |-> TRUE]
Arrowjclcod4f_53(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_2, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_54(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units1242, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_53(l1.s, ctx, Str(Units1242))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Unaryjclcod4f_55(s, ctx) ==
  UnaryThen("!", IdentifierValue(s, ctx.lex, Units1238, TRUE, <<>>))
Binaryjclcod4f_56(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units1239, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE EqualityRightThen(Val(r), "===", IdentifierValue(r.s, ctx.lex, Units1240, TRUE, <<>>))
Logicaljclcod4f_57(s, ctx) ==
  LET r == Unaryjclcod4f_55(s, ctx) IN IF IsAbrupt(r) THEN r ELSE IF ToBooleanValue(Val(r)) THEN r ELSE Binaryjclcod4f_56(r.s, ctx)
CodeRecordjclcod4f_3 == [id |-> CodeBasejclcod4f + 3, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 533, 568>>, naming |-> [naming |-> "static", sfi |-> Units1243, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_58(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_3, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_59(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units1243, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_58(l1.s, ctx, Str(Units1243))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Codejclcod4f_1(s, f, ctx, args) ==
  LET r == Bodyjclcod4f_1([s EXCEPT !.frame = <<Empty, Empty>>], f, ctx, args) IN [r EXCEPT !.s.frame = s.frame]
Codejclcod4f_2(s, f, ctx, args) ==
  LET r == Bodyjclcod4f_2([s EXCEPT !.frame = <<Empty, Empty>>], f, ctx, args) IN [r EXCEPT !.s.frame = s.frame]
Codejclcod4f_3(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  LET e == Logicaljclcod4f_57(i.s, i.ctx) IN IF IsAbrupt(e) THEN e ELSE Abrupt(e.s, Completion("return", Val(e), Empty))
VARIABLE heap
vars == <<heap>>
Step1(a) ==
  LET s == StepStart(a[1])
      converted == [s |-> s, args |-> <<>>]
  IN FaultActionOf(s, <<114, 101, 100, 114, 97, 119, 66, 97, 114>>, converted, {})
redrawBar == heap' \in ApplyTo(Step1, <<heap>>)
Step2(a) ==
  LET s == StepStart(a[1])
      converted == [s |-> s, args |-> <<>>]
  IN FaultActionOf(s, <<102, 114, 101, 115, 104, 66, 97, 114>>, converted, {})
freshBar == heap' \in ApplyTo(Step2, <<heap>>)
Check3(a) ==
  LET converted == [s |-> StepStart(a[1]), args |-> <<>>]
  IN HoldsOf(converted.s, <<119, 105, 100, 116, 104, 77, 97, 116, 99, 104, 101, 115, 66, 97, 114>>, converted.args)
widthMatchesBar == ApplyTo(Check3, <<heap>>)
InitialSet == ApplyTo(InitialStates, InitialState)
Init == heap \in InitialSet
Next == \/ redrawBar
        \/ freshBar
Spec == /\ Init
        /\ [][Next]_vars
====