---- MODULE ProgramCode ----
EXTENDS ESRuntime, ESCanonical
CodeBasejclcod4f == 0
LoopBasejclcod4f == 0
Units17 == <<1740, 1705, 1588, 1606, 1576, 1607>>
Units24 == StringUnits("month")
Units25 == StringUnits("monthAbbr")
Units26 == StringUnits("dayOfWeek")
Units137 == StringUnits("time")
Units142 == StringUnits("codes")
Units143 == StringUnits("tested")
Units144 == StringUnits("result")
Units145 == StringUnits("expected")
Units146 == StringUnits("january")
Units147 == StringUnits("januaryShort")
Units148 == StringUnits("sunday")
Units149 == StringUnits("namesMatchDate")
Units150 == StringUnits("text")
Declarejclcod4f_2(s, ctx) ==
  LET l1 == Ok(s, LocalReference(2, FALSE, Units150, TRUE)) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, Str(<<>>))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
LoopIdjclcod4f_1 == LoopBasejclcod4f + 1
Units151 == StringUnits("i")
Binaryjclcod4f_3(s, ctx) ==
  LET r == LocalValue(s, 3, Units151) IN IF IsAbrupt(r) THEN r ELSE RelationalRightThen(Val(r), ">", Ok(r.s, Num([k |-> "int", neg |-> FALSE, i |-> 0, m |-> <<>>, e |-> 0])))
Assignjclcod4f_4(s, ctx) ==
  LET t == Ok(s, LocalReference(2, FALSE, Units150, TRUE)) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE LET old == GetValue(t.s, Val(t)) IN IF IsAbrupt(old) THEN old ELSE CompoundThen(Val(t), Val(old), "+", Ok(old.s, Str(<<32>>)))
Ifjclcod4f_5(s, ctx) ==
  LET r == Binaryjclcod4f_3(s, ctx) IN IF IsAbrupt(r) THEN r ELSE IF ToBooleanValue(Val(r)) THEN UpdateEmptyThen(Undefined, Assignjclcod4f_4(r.s, ctx)) ELSE Ok(r.s, Undefined)
Argumentsjclcod4f_6(s, ctx) ==
  LET a1 == LocalValue(s, 3, Units151) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units152 == StringUnits("label")
Units153 == StringUnits("charCodeAt")
Memberjclcod4f_7(s, ctx) ==
  LET r == LocalValue(s, 1, Units152) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units153), TRUE, Empty))
Units154 == <<4588, 55407, 7, 26>>
Units155 == StringUnits("label.charCodeAt")
Calljclcod4f_8(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_7(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units154, Val(c).f, Val(c).this, Argumentsjclcod4f_6(c.s, ctx), Units155)
Argumentsjclcod4f_9(s, ctx) ==
  LET a1 == GetValueThen(Calljclcod4f_8(s, ctx)) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units156 == StringUnits("String")
Units157 == <<4588, 55407, 7, 13>>
Calljclcod4f_10(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units156, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units157, Val(c), Undefined, Argumentsjclcod4f_9(c.s, ctx), Units156)
Assignjclcod4f_16(s, ctx) ==
  LET t == Ok(s, LocalReference(2, FALSE, Units150, TRUE)) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE LET old == GetValue(t.s, Val(t)) IN IF IsAbrupt(old) THEN old ELSE CompoundThen(Val(t), Val(old), "+", GetValueThen(Calljclcod4f_10(old.s, ctx)))
Statementsjclcod4f_17(s, ctx) ==
  LET q1 == StatementResult(Ifjclcod4f_5(s, ctx), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  StatementResult(Assignjclcod4f_16(q1.s, ctx), Val(q1))
Units158 == StringUnits("length")
MemberValuejclcod4f_18(s, ctx, pos) ==
  LET r == LocalValue(s, 1, Units152) IN IF IsAbrupt(r) THEN r ELSE PropertyValue(r.s, Val(r), Str(Units158), pos)
Units159 == <<4588, 55407, 5, 29>>
Binaryjclcod4f_19(s, ctx) ==
  LET r == LocalValue(s, 3, Units151) IN IF IsAbrupt(r) THEN r ELSE RelationalRightThen(Val(r), "<", MemberValuejclcod4f_18(r.s, ctx, Units159))
Updatejclcod4f_20(s, ctx) ==
  UpdateValueThen(TRUE, TRUE, Ok(s, LocalReference(3, FALSE, Units151, TRUE)))
Declarejclcod4f_21(s, ctx) ==
  LET l1 == Ok(s, LocalReference(3, FALSE, Units151, TRUE)) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, Num([k |-> "int", neg |-> FALSE, i |-> 0, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Forjclcod4f_22(s, ctx) ==
  BreakTargetThen(ForDeclarationThen(ctx, [id |-> LoopIdjclcod4f_1, labels |-> {}, lets |-> <<>>], Declarejclcod4f_21([s EXCEPT !.frame[3] = Empty], ctx)))
Statementsjclcod4f_23(s, ctx) ==
  LET q1 == StatementResult(Declarejclcod4f_2(s, ctx), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  LET q2 == StatementResult(Forjclcod4f_22(q1.s, ctx), Val(q1)) IN IF IsAbrupt(q2) THEN q2 ELSE
  StatementResult(ReturnValueThen(LocalValue(q2.s, 2, Units150)), Val(q2))
Bodyjclcod4f_1(s, f, ctx, args) ==
  LET bodyCtx == [ctx EXCEPT !.var = ctx.lex] IN
  Statementsjclcod4f_23(s, bodyCtx)
CodeRecordjclcod4f_1 == [id |-> CodeBasejclcod4f + 1, strict |-> TRUE, kind |-> "normal", length |-> 1, sourceText |-> <<300734575, 1, 170>>, naming |-> [naming |-> "static", sfi |-> Units142, inferred |-> Empty], bare |-> TRUE]
Arrowjclcod4f_24(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_1, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_25(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units142, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_24(l1.s, ctx, Str(Units142))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Declarejclcod4f_26(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units143, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, False)) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Declarejclcod4f_27(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units144, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, Str(<<>>))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Declarejclcod4f_28(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units145, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, Str(<<>>))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Assignjclcod4f_29(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units143, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Ok(t.s, True))
Units160 == StringUnits("fa")
MemberValuejclcod4f_30(s, ctx, pos) ==
  LET r == IdentifierValue(s, ctx.lex, Units160, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE PropertyValue(r.s, Val(r), Str(Units137), pos)
Units161 == <<4588, 55407, 18, 21>>
MemberValuejclcod4f_31(s, ctx, pos) ==
  LET r == MemberValuejclcod4f_30(s, ctx, Units161) IN IF IsAbrupt(r) THEN r ELSE PropertyValue(r.s, Val(r), Str(Units24), pos)
Units162 == <<4588, 55407, 18, 26>>
Memberjclcod4f_32(s, ctx) ==
  LET r == MemberValuejclcod4f_31(s, ctx, Units162) IN IF IsAbrupt(r) THEN r ELSE MemberKeyThen(Val(r), TRUE, Ok(r.s, Num([k |-> "int", neg |-> FALSE, i |-> 0, m |-> <<>>, e |-> 0])))
Argumentsjclcod4f_33(s, ctx) ==
  LET a1 == GetValueThen(Memberjclcod4f_32(s, ctx)) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units163 == <<4588, 55407, 18, 12>>
Calljclcod4f_34(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units142, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units163, Val(c), Undefined, Argumentsjclcod4f_33(c.s, ctx), Units142)
Assignjclcod4f_35(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units144, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), GetValueThen(Calljclcod4f_34(t.s, ctx)))
Units164 == <<4588, 55407, 19, 14>>
Units165 == <<1688, 1575, 1606, 1608, 1740, 1607>>
Calljclcod4f_36(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units142, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units164, Val(c), Undefined, Ok(c.s, <<Str(Units165)>>), Units142)
Assignjclcod4f_37(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units145, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), GetValueThen(Calljclcod4f_36(t.s, ctx)))
Statementsjclcod4f_38(s, ctx) ==
  LET q1 == StatementResult(Assignjclcod4f_29(s, ctx), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  LET q2 == StatementResult(Assignjclcod4f_35(q1.s, ctx), Val(q1)) IN IF IsAbrupt(q2) THEN q2 ELSE
  StatementResult(Assignjclcod4f_37(q2.s, ctx), Val(q2))
CodeRecordjclcod4f_2 == [id |-> CodeBasejclcod4f + 2, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 171, 262>>, naming |-> [naming |-> "static", sfi |-> Units146, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_39(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_2, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_40(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units146, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_39(l1.s, ctx, Str(Units146))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Units166 == <<4588, 55407, 24, 21>>
MemberValuejclcod4f_43(s, ctx, pos) ==
  LET r == MemberValuejclcod4f_30(s, ctx, Units166) IN IF IsAbrupt(r) THEN r ELSE PropertyValue(r.s, Val(r), Str(Units25), pos)
Units167 == <<4588, 55407, 24, 26>>
Memberjclcod4f_44(s, ctx) ==
  LET r == MemberValuejclcod4f_43(s, ctx, Units167) IN IF IsAbrupt(r) THEN r ELSE MemberKeyThen(Val(r), TRUE, Ok(r.s, Num([k |-> "int", neg |-> FALSE, i |-> 0, m |-> <<>>, e |-> 0])))
Argumentsjclcod4f_45(s, ctx) ==
  LET a1 == GetValueThen(Memberjclcod4f_44(s, ctx)) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units168 == <<4588, 55407, 24, 12>>
Calljclcod4f_46(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units142, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units168, Val(c), Undefined, Argumentsjclcod4f_45(c.s, ctx), Units142)
Assignjclcod4f_47(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units144, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), GetValueThen(Calljclcod4f_46(t.s, ctx)))
Units169 == <<4588, 55407, 25, 14>>
Calljclcod4f_48(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units142, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units169, Val(c), Undefined, Ok(c.s, <<Str(Units165)>>), Units142)
Assignjclcod4f_49(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units145, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), GetValueThen(Calljclcod4f_48(t.s, ctx)))
Statementsjclcod4f_50(s, ctx) ==
  LET q1 == StatementResult(Assignjclcod4f_29(s, ctx), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  LET q2 == StatementResult(Assignjclcod4f_47(q1.s, ctx), Val(q1)) IN IF IsAbrupt(q2) THEN q2 ELSE
  StatementResult(Assignjclcod4f_49(q2.s, ctx), Val(q2))
CodeRecordjclcod4f_3 == [id |-> CodeBasejclcod4f + 3, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 263, 358>>, naming |-> [naming |-> "static", sfi |-> Units147, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_51(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_3, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_52(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units147, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_51(l1.s, ctx, Str(Units147))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Units170 == <<4588, 55407, 30, 21>>
MemberValuejclcod4f_55(s, ctx, pos) ==
  LET r == MemberValuejclcod4f_30(s, ctx, Units170) IN IF IsAbrupt(r) THEN r ELSE PropertyValue(r.s, Val(r), Str(Units26), pos)
Units171 == <<4588, 55407, 30, 26>>
Memberjclcod4f_56(s, ctx) ==
  LET r == MemberValuejclcod4f_55(s, ctx, Units171) IN IF IsAbrupt(r) THEN r ELSE MemberKeyThen(Val(r), TRUE, Ok(r.s, Num([k |-> "int", neg |-> FALSE, i |-> 0, m |-> <<>>, e |-> 0])))
Argumentsjclcod4f_57(s, ctx) ==
  LET a1 == GetValueThen(Memberjclcod4f_56(s, ctx)) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units172 == <<4588, 55407, 30, 12>>
Calljclcod4f_58(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units142, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units172, Val(c), Undefined, Argumentsjclcod4f_57(c.s, ctx), Units142)
Assignjclcod4f_59(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units144, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), GetValueThen(Calljclcod4f_58(t.s, ctx)))
Units173 == <<4588, 55407, 31, 14>>
Calljclcod4f_60(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units142, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units173, Val(c), Undefined, Ok(c.s, <<Str(Units17)>>), Units142)
Assignjclcod4f_61(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units145, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), GetValueThen(Calljclcod4f_60(t.s, ctx)))
Statementsjclcod4f_62(s, ctx) ==
  LET q1 == StatementResult(Assignjclcod4f_29(s, ctx), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  LET q2 == StatementResult(Assignjclcod4f_59(q1.s, ctx), Val(q1)) IN IF IsAbrupt(q2) THEN q2 ELSE
  StatementResult(Assignjclcod4f_61(q2.s, ctx), Val(q2))
CodeRecordjclcod4f_4 == [id |-> CodeBasejclcod4f + 4, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 359, 454>>, naming |-> [naming |-> "static", sfi |-> Units148, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_63(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_4, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_64(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units148, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_63(l1.s, ctx, Str(Units148))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Unaryjclcod4f_65(s, ctx) ==
  UnaryThen("!", IdentifierValue(s, ctx.lex, Units143, TRUE, <<>>))
Binaryjclcod4f_66(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units144, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE EqualityRightThen(Val(r), "===", IdentifierValue(r.s, ctx.lex, Units145, TRUE, <<>>))
Logicaljclcod4f_67(s, ctx) ==
  LET r == Unaryjclcod4f_65(s, ctx) IN IF IsAbrupt(r) THEN r ELSE IF ToBooleanValue(Val(r)) THEN r ELSE Binaryjclcod4f_66(r.s, ctx)
CodeRecordjclcod4f_5 == [id |-> CodeBasejclcod4f + 5, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 455, 490>>, naming |-> [naming |-> "static", sfi |-> Units149, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_68(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_5, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_69(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units149, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_68(l1.s, ctx, Str(Units149))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Codejclcod4f_1(s, f, ctx, args) ==
  LET r == Bodyjclcod4f_1([s EXCEPT !.frame = <<Arg(args, 1), Empty, Empty>>], f, ctx, args) IN [r EXCEPT !.s.frame = s.frame]
Codejclcod4f_2(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  Statementsjclcod4f_38(i.s, i.ctx)
Codejclcod4f_3(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  Statementsjclcod4f_50(i.s, i.ctx)
Codejclcod4f_4(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  Statementsjclcod4f_62(i.s, i.ctx)
Codejclcod4f_5(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  LET e == Logicaljclcod4f_67(i.s, i.ctx) IN IF IsAbrupt(e) THEN e ELSE Abrupt(e.s, Completion("return", Val(e), Empty))
Loopjclcod4f_1(s, ctx, loop, v) ==
  LET r == Binaryjclcod4f_19(s, ctx) IN IF IsAbrupt(r) THEN r ELSE IF ~ToBooleanValue(Val(r)) THEN Ok(r.s, v) ELSE LET b == Statementsjclcod4f_17(r.s, ctx) IN IF IterationEnd(b, loop.labels, v) # Empty THEN IterationEnd(b, loop.labels, v) ELSE LET p == CreatePerIterationEnvironment(b.s, ctx, loop.lets) IN IF IsAbrupt(p) THEN p ELSE ForIncrementThen(Val(p), loop, NextIterationValue(b.c, v), Updatejclcod4f_20(p.s, Val(p)))
VARIABLE heap
vars == <<heap>>
Step1(a) ==
  LET s == StepStart(a[1])
      converted == [s |-> s, args |-> <<>>]
  IN FaultActionOf(s, <<106, 97, 110, 117, 97, 114, 121>>, converted, {})
january == heap' \in ApplyTo(Step1, <<heap>>)
Step2(a) ==
  LET s == StepStart(a[1])
      converted == [s |-> s, args |-> <<>>]
  IN FaultActionOf(s, <<106, 97, 110, 117, 97, 114, 121, 83, 104, 111, 114, 116>>, converted, {})
januaryShort == heap' \in ApplyTo(Step2, <<heap>>)
Step3(a) ==
  LET s == StepStart(a[1])
      converted == [s |-> s, args |-> <<>>]
  IN FaultActionOf(s, <<115, 117, 110, 100, 97, 121>>, converted, {})
sunday == heap' \in ApplyTo(Step3, <<heap>>)
Check4(a) ==
  LET converted == [s |-> StepStart(a[1]), args |-> <<>>]
  IN HoldsOf(converted.s, <<110, 97, 109, 101, 115, 77, 97, 116, 99, 104, 68, 97, 116, 101>>, converted.args)
namesMatchDate == ApplyTo(Check4, <<heap>>)
InitialSet == ApplyTo(InitialStates, InitialState)
Init == heap \in InitialSet
Next == \/ january
        \/ januaryShort
        \/ sunday
Spec == /\ Init
        /\ [][Next]_vars
====