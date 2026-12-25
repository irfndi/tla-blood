---- MODULE ProgramCode ----
EXTENDS ESRuntime, ESCanonical
CodeBasejclcod4f == 32
Units4 == StringUnits("undefined")
Units90 == StringUnits("LinkedList")
Units98 == StringUnits("size")
Units101 == StringUnits("first")
Units112 == StringUnits("last")
Units118 == StringUnits("push")
Units134 == StringUnits("shift")
Units208 == StringUnits("list")
Units210 == StringUnits("list.push")
Units217 == StringUnits("tested")
Units218 == StringUnits("lastOfTwo")
Units219 == StringUnits("didShiftOneOfTwo")
Units220 == StringUnits("emptyByShift")
Units221 == StringUnits("shiftOneOfTwo")
Units222 == StringUnits("emptyListHasNoLast")
Declarejclcod4f_2(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units217, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, False)) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Unaryjclcod4f_3(s, ctx) ==
  UnaryThen("-", Ok(s, Num([k |-> "int", neg |-> FALSE, i |-> 1, m |-> <<>>, e |-> 0])))
Declarejclcod4f_4(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units98, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Unaryjclcod4f_3(l1.s, ctx)) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Declarejclcod4f_5(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units101, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, Str(<<>>))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Declarejclcod4f_6(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units112, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, Str(<<>>))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Declarejclcod4f_7(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units218, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, Str(<<>>))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Declarejclcod4f_8(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units219, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, False)) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Assignjclcod4f_9(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units217, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Ok(t.s, True))
Units223 == <<4588, 55407, 12, 16>>
Newjclcod4f_10(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units90, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE NewNamedAt(Units223, Val(r), Ok(r.s, <<>>), Units90)
Declarejclcod4f_11(s, ctx) ==
  LET l1 == Ok(s, LocalReference(1, TRUE, Units208, TRUE)) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Newjclcod4f_10(l1.s, ctx)) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Memberjclcod4f_12(s, ctx) ==
  LET r == LocalValue(s, 1, Units208) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units118), TRUE, Empty))
Units224 == <<4588, 55407, 13, 8>>
Units225 == StringUnits("a")
Calljclcod4f_13(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_12(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units224, Val(c).f, Val(c).this, Ok(c.s, <<Str(Units225)>>), Units210)
Memberjclcod4f_14(s, ctx) ==
  LET r == LocalValue(s, 1, Units208) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units134), TRUE, Empty))
Units226 == <<4588, 55407, 14, 8>>
Units227 == StringUnits("list.shift")
Calljclcod4f_15(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_14(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units226, Val(c).f, Val(c).this, Ok(c.s, <<>>), Units227)
MemberValuejclcod4f_16(s, ctx, pos) ==
  LET r == LocalValue(s, 1, Units208) IN IF IsAbrupt(r) THEN r ELSE PropertyValue(r.s, Val(r), Str(Units98), pos)
Units228 == <<4588, 55407, 15, 15>>
Assignjclcod4f_17(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units98, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), MemberValuejclcod4f_16(t.s, ctx, Units228))
Memberjclcod4f_18(s, ctx) ==
  LET r == LocalValue(s, 1, Units208) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units101), TRUE, Empty))
Units229 == <<4588, 55407, 16, 16>>
Units230 == StringUnits("list.first")
Calljclcod4f_19(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_18(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units229, Val(c).f, Val(c).this, Ok(c.s, <<>>), Units230)
Binaryjclcod4f_20(s, ctx) ==
  LET r == GetValueThen(Calljclcod4f_19(s, ctx)) IN IF IsAbrupt(r) THEN r ELSE EqualityRightThen(Val(r), "===", IdentifierValue(r.s, ctx.lex, Units4, TRUE, <<>>))
Units231 == <<4588, 55407, 16, 54>>
Calljclcod4f_22(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_18(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units231, Val(c).f, Val(c).this, Ok(c.s, <<>>), Units230)
Units232 == StringUnits("none")
Conditionaljclcod4f_23(s, ctx) ==
  LET r == Binaryjclcod4f_20(s, ctx) IN IF IsAbrupt(r) THEN r ELSE IF ToBooleanValue(Val(r)) THEN Ok(r.s, Str(Units232)) ELSE GetValueThen(Calljclcod4f_22(r.s, ctx))
Assignjclcod4f_24(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units101, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Conditionaljclcod4f_23(t.s, ctx))
Memberjclcod4f_25(s, ctx) ==
  LET r == LocalValue(s, 1, Units208) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units112), TRUE, Empty))
Units233 == <<4588, 55407, 17, 15>>
Units234 == StringUnits("list.last")
Calljclcod4f_26(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_25(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units233, Val(c).f, Val(c).this, Ok(c.s, <<>>), Units234)
Binaryjclcod4f_27(s, ctx) ==
  LET r == GetValueThen(Calljclcod4f_26(s, ctx)) IN IF IsAbrupt(r) THEN r ELSE EqualityRightThen(Val(r), "===", IdentifierValue(r.s, ctx.lex, Units4, TRUE, <<>>))
Units235 == <<4588, 55407, 17, 52>>
Calljclcod4f_29(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_25(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units235, Val(c).f, Val(c).this, Ok(c.s, <<>>), Units234)
Conditionaljclcod4f_30(s, ctx) ==
  LET r == Binaryjclcod4f_27(s, ctx) IN IF IsAbrupt(r) THEN r ELSE IF ToBooleanValue(Val(r)) THEN Ok(r.s, Str(Units232)) ELSE GetValueThen(Calljclcod4f_29(r.s, ctx))
Assignjclcod4f_31(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units112, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Conditionaljclcod4f_30(t.s, ctx))
Statementsjclcod4f_32(s, ctx) ==
  LET q1 == StatementResult(Assignjclcod4f_9(s, ctx), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  LET q2 == StatementResult(Declarejclcod4f_11(q1.s, ctx), Val(q1)) IN IF IsAbrupt(q2) THEN q2 ELSE
  LET q3 == StatementResult(GetValueThen(Calljclcod4f_13(q2.s, ctx)), Val(q2)) IN IF IsAbrupt(q3) THEN q3 ELSE
  LET q4 == StatementResult(GetValueThen(Calljclcod4f_15(q3.s, ctx)), Val(q3)) IN IF IsAbrupt(q4) THEN q4 ELSE
  LET q5 == StatementResult(Assignjclcod4f_17(q4.s, ctx), Val(q4)) IN IF IsAbrupt(q5) THEN q5 ELSE
  LET q6 == StatementResult(Assignjclcod4f_24(q5.s, ctx), Val(q5)) IN IF IsAbrupt(q6) THEN q6 ELSE
  StatementResult(Assignjclcod4f_31(q6.s, ctx), Val(q6))
Bodyjclcod4f_1(s, f, ctx, args) ==
  LET bodyCtx == [ctx EXCEPT !.var = ctx.lex] IN
  Statementsjclcod4f_32(s, bodyCtx)
CodeRecordjclcod4f_1 == [id |-> CodeBasejclcod4f + 1, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 1, 234>>, naming |-> [naming |-> "static", sfi |-> Units220, inferred |-> Empty], bare |-> TRUE]
Arrowjclcod4f_33(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_1, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_34(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units220, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_33(l1.s, ctx, Str(Units220))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Assignjclcod4f_35(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units219, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Ok(t.s, True))
Units236 == <<4588, 55407, 22, 16>>
Newjclcod4f_36(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units90, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE NewNamedAt(Units236, Val(r), Ok(r.s, <<>>), Units90)
Declarejclcod4f_37(s, ctx) ==
  LET l1 == Ok(s, LocalReference(1, TRUE, Units208, TRUE)) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Newjclcod4f_36(l1.s, ctx)) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Units237 == <<4588, 55407, 23, 8>>
Calljclcod4f_39(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_12(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units237, Val(c).f, Val(c).this, Ok(c.s, <<Str(Units225)>>), Units210)
Units238 == <<4588, 55407, 24, 8>>
Units239 == StringUnits("b")
Calljclcod4f_41(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_12(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units238, Val(c).f, Val(c).this, Ok(c.s, <<Str(Units239)>>), Units210)
Units240 == <<4588, 55407, 25, 8>>
Calljclcod4f_43(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_14(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units240, Val(c).f, Val(c).this, Ok(c.s, <<>>), Units227)
Units241 == <<4588, 55407, 26, 20>>
Calljclcod4f_45(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_25(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units241, Val(c).f, Val(c).this, Ok(c.s, <<>>), Units234)
Assignjclcod4f_46(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units218, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), GetValueThen(Calljclcod4f_45(t.s, ctx)))
Statementsjclcod4f_47(s, ctx) ==
  LET q1 == StatementResult(Assignjclcod4f_35(s, ctx), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  LET q2 == StatementResult(Declarejclcod4f_37(q1.s, ctx), Val(q1)) IN IF IsAbrupt(q2) THEN q2 ELSE
  LET q3 == StatementResult(GetValueThen(Calljclcod4f_39(q2.s, ctx)), Val(q2)) IN IF IsAbrupt(q3) THEN q3 ELSE
  LET q4 == StatementResult(GetValueThen(Calljclcod4f_41(q3.s, ctx)), Val(q3)) IN IF IsAbrupt(q4) THEN q4 ELSE
  LET q5 == StatementResult(GetValueThen(Calljclcod4f_43(q4.s, ctx)), Val(q4)) IN IF IsAbrupt(q5) THEN q5 ELSE
  StatementResult(Assignjclcod4f_46(q5.s, ctx), Val(q5))
Bodyjclcod4f_2(s, f, ctx, args) ==
  LET bodyCtx == [ctx EXCEPT !.var = ctx.lex] IN
  Statementsjclcod4f_47(s, bodyCtx)
CodeRecordjclcod4f_2 == [id |-> CodeBasejclcod4f + 2, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 235, 382>>, naming |-> [naming |-> "static", sfi |-> Units221, inferred |-> Empty], bare |-> TRUE]
Arrowjclcod4f_48(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_2, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_49(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units221, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_48(l1.s, ctx, Str(Units221))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Unaryjclcod4f_50(s, ctx) ==
  UnaryThen("!", IdentifierValue(s, ctx.lex, Units217, TRUE, <<>>))
Binaryjclcod4f_51(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units98, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE EqualityRightThen(Val(r), "===", Ok(r.s, Num([k |-> "int", neg |-> FALSE, i |-> 0, m |-> <<>>, e |-> 0])))
Binaryjclcod4f_52(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units101, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE EqualityRightThen(Val(r), "===", Ok(r.s, Str(Units232)))
Logicaljclcod4f_53(s, ctx) ==
  LET r == Binaryjclcod4f_51(s, ctx) IN IF IsAbrupt(r) THEN r ELSE IF ~ToBooleanValue(Val(r)) THEN r ELSE Binaryjclcod4f_52(r.s, ctx)
Binaryjclcod4f_54(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units112, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE EqualityRightThen(Val(r), "===", Ok(r.s, Str(Units232)))
Logicaljclcod4f_55(s, ctx) ==
  LET r == Logicaljclcod4f_53(s, ctx) IN IF IsAbrupt(r) THEN r ELSE IF ~ToBooleanValue(Val(r)) THEN r ELSE Binaryjclcod4f_54(r.s, ctx)
Logicaljclcod4f_56(s, ctx) ==
  LET r == Unaryjclcod4f_50(s, ctx) IN IF IsAbrupt(r) THEN r ELSE IF ToBooleanValue(Val(r)) THEN r ELSE Logicaljclcod4f_55(r.s, ctx)
Unaryjclcod4f_57(s, ctx) ==
  UnaryThen("!", IdentifierValue(s, ctx.lex, Units219, TRUE, <<>>))
Binaryjclcod4f_58(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units218, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE EqualityRightThen(Val(r), "===", Ok(r.s, Str(Units239)))
Logicaljclcod4f_59(s, ctx) ==
  LET r == Unaryjclcod4f_57(s, ctx) IN IF IsAbrupt(r) THEN r ELSE IF ToBooleanValue(Val(r)) THEN r ELSE Binaryjclcod4f_58(r.s, ctx)
Logicaljclcod4f_60(s, ctx) ==
  LET r == Logicaljclcod4f_56(s, ctx) IN IF IsAbrupt(r) THEN r ELSE IF ~ToBooleanValue(Val(r)) THEN r ELSE Logicaljclcod4f_59(r.s, ctx)
CodeRecordjclcod4f_3 == [id |-> CodeBasejclcod4f + 3, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 383, 500>>, naming |-> [naming |-> "static", sfi |-> Units222, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_61(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_3, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_62(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units222, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_61(l1.s, ctx, Str(Units222))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Codejclcod4f_1(s, f, ctx, args) ==
  LET r == Bodyjclcod4f_1([s EXCEPT !.frame = <<Empty>>], f, ctx, args) IN [r EXCEPT !.s.frame = s.frame]
Codejclcod4f_2(s, f, ctx, args) ==
  LET r == Bodyjclcod4f_2([s EXCEPT !.frame = <<Empty>>], f, ctx, args) IN [r EXCEPT !.s.frame = s.frame]
Codejclcod4f_3(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  LET e == Logicaljclcod4f_60(i.s, i.ctx) IN IF IsAbrupt(e) THEN e ELSE Abrupt(e.s, Completion("return", Val(e), Empty))
VARIABLE heap
vars == <<heap>>
Step1(a) ==
  LET s == StepStart(a[1])
      converted == [s |-> s, args |-> <<>>]
  IN FaultActionOf(s, <<101, 109, 112, 116, 121, 66, 121, 83, 104, 105, 102, 116>>, converted, {}, a, "emptyByShift throws: ", ", at model.ts:10")
emptyByShift == heap' \in ApplyTo(Step1, <<heap>>)
Step2(a) ==
  LET s == StepStart(a[1])
      converted == [s |-> s, args |-> <<>>]
  IN FaultActionOf(s, <<115, 104, 105, 102, 116, 79, 110, 101, 79, 102, 84, 119, 111>>, converted, {}, a, "shiftOneOfTwo throws: ", ", at model.ts:20")
shiftOneOfTwo == heap' \in ApplyTo(Step2, <<heap>>)
Check3(a) ==
  LET converted == [s |-> StepStart(a[1]), args |-> <<>>]
  IN HoldsOf(converted.s, <<101, 109, 112, 116, 121, 76, 105, 115, 116, 72, 97, 115, 78, 111, 76, 97, 115, 116>>, converted.args)
emptyListHasNoLast == ApplyTo(Check3, <<heap>>)
InitialSet == ApplyTo(InitialStates, InitialState)
Init == heap \in InitialSet
Next == \/ emptyByShift
        \/ shiftOneOfTwo
Spec == /\ Init
        /\ [][Next]_vars
====