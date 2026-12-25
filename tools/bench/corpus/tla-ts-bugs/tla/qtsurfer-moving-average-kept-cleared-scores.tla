---- MODULE ProgramCode ----
EXTENDS ESRuntime, ESCanonical
CodeBasejclcod4f == 94
Units77 == StringUnits("MovingAverage")
Units121 == StringUnits("add")
Units139 == StringUnits("clear")
Units173 == StringUnits("update")
Units176 == StringUnits("reset")
Units180 == StringUnits("average")
Units185 == StringUnits("tested")
Units186 == StringUnits("result")
Units187 == StringUnits("expected")
Units188 == StringUnits("clearWindow")
Units189 == StringUnits("resetWindow")
Units190 == StringUnits("mixedScores")
Units191 == StringUnits("averageUsesCurrentWindow")
Declarejclcod4f_2(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units185, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, False)) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Declarejclcod4f_3(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units186, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, Str(<<>>))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Declarejclcod4f_4(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units187, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, Str(<<>>))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Units192 == <<4588, 55407, 8, 18>>
Newjclcod4f_5(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units77, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE NewNamedAt(Units192, Val(r), Ok(r.s, <<Num([k |-> "int", neg |-> FALSE, i |-> 2, m |-> <<>>, e |-> 0])>>), Units77)
Units193 == StringUnits("scores")
Declarejclcod4f_6(s, ctx) ==
  LET l1 == Ok(s, LocalReference(1, TRUE, Units193, TRUE)) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Newjclcod4f_5(l1.s, ctx)) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Memberjclcod4f_7(s, ctx) ==
  LET r == LocalValue(s, 1, Units193) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units173), TRUE, Empty))
Units194 == <<4588, 55407, 9, 10>>
Units195 == StringUnits("scores.update")
Calljclcod4f_8(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_7(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units194, Val(c).f, Val(c).this, Ok(c.s, <<Num([k |-> "int", neg |-> FALSE, i |-> 80, m |-> <<>>, e |-> 0])>>), Units195)
Memberjclcod4f_9(s, ctx) ==
  LET r == LocalValue(s, 1, Units193) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units139), TRUE, Empty))
Units196 == <<4588, 55407, 10, 10>>
Units197 == StringUnits("scores.clear")
Calljclcod4f_10(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_9(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units196, Val(c).f, Val(c).this, Ok(c.s, <<>>), Units197)
Units198 == <<4588, 55407, 11, 10>>
Calljclcod4f_12(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_7(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units198, Val(c).f, Val(c).this, Ok(c.s, <<Num([k |-> "int", neg |-> FALSE, i |-> 90, m |-> <<>>, e |-> 0])>>), Units195)
Units199 == <<4588, 55407, 12, 10>>
Calljclcod4f_14(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_7(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units199, Val(c).f, Val(c).this, Ok(c.s, <<Num([k |-> "int", neg |-> FALSE, i |-> 100, m |-> <<>>, e |-> 0])>>), Units195)
Assignjclcod4f_15(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units185, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Ok(t.s, True))
MemberValuejclcod4f_16(s, ctx, pos) ==
  LET r == LocalValue(s, 1, Units193) IN IF IsAbrupt(r) THEN r ELSE PropertyValue(r.s, Val(r), Str(Units180), pos)
Units200 == <<4588, 55407, 14, 26>>
Argumentsjclcod4f_17(s, ctx) ==
  LET a1 == MemberValuejclcod4f_16(s, ctx, Units200) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units201 == StringUnits("String")
Units202 == <<4588, 55407, 14, 12>>
Calljclcod4f_18(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units201, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units202, Val(c), Undefined, Argumentsjclcod4f_17(c.s, ctx), Units201)
Assignjclcod4f_19(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units186, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), GetValueThen(Calljclcod4f_18(t.s, ctx)))
Assignjclcod4f_20(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units187, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Ok(t.s, Str(<<57, 53>>)))
Statementsjclcod4f_21(s, ctx) ==
  LET q1 == StatementResult(Declarejclcod4f_6(s, ctx), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  LET q2 == StatementResult(GetValueThen(Calljclcod4f_8(q1.s, ctx)), Val(q1)) IN IF IsAbrupt(q2) THEN q2 ELSE
  LET q3 == StatementResult(GetValueThen(Calljclcod4f_10(q2.s, ctx)), Val(q2)) IN IF IsAbrupt(q3) THEN q3 ELSE
  LET q4 == StatementResult(GetValueThen(Calljclcod4f_12(q3.s, ctx)), Val(q3)) IN IF IsAbrupt(q4) THEN q4 ELSE
  LET q5 == StatementResult(GetValueThen(Calljclcod4f_14(q4.s, ctx)), Val(q4)) IN IF IsAbrupt(q5) THEN q5 ELSE
  LET q6 == StatementResult(Assignjclcod4f_15(q5.s, ctx), Val(q5)) IN IF IsAbrupt(q6) THEN q6 ELSE
  LET q7 == StatementResult(Assignjclcod4f_19(q6.s, ctx), Val(q6)) IN IF IsAbrupt(q7) THEN q7 ELSE
  StatementResult(Assignjclcod4f_20(q7.s, ctx), Val(q7))
Bodyjclcod4f_1(s, f, ctx, args) ==
  LET bodyCtx == [ctx EXCEPT !.var = ctx.lex] IN
  Statementsjclcod4f_21(s, bodyCtx)
CodeRecordjclcod4f_1 == [id |-> CodeBasejclcod4f + 1, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 1, 201>>, naming |-> [naming |-> "static", sfi |-> Units188, inferred |-> Empty], bare |-> TRUE]
Arrowjclcod4f_22(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_1, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_23(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units188, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_22(l1.s, ctx, Str(Units188))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Units203 == <<4588, 55407, 19, 18>>
Newjclcod4f_24(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units77, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE NewNamedAt(Units203, Val(r), Ok(r.s, <<Num([k |-> "int", neg |-> FALSE, i |-> 2, m |-> <<>>, e |-> 0])>>), Units77)
Declarejclcod4f_25(s, ctx) ==
  LET l1 == Ok(s, LocalReference(1, TRUE, Units193, TRUE)) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Newjclcod4f_24(l1.s, ctx)) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Units204 == <<4588, 55407, 20, 10>>
Calljclcod4f_27(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_7(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units204, Val(c).f, Val(c).this, Ok(c.s, <<Num([k |-> "int", neg |-> FALSE, i |-> 80, m |-> <<>>, e |-> 0])>>), Units195)
Memberjclcod4f_28(s, ctx) ==
  LET r == LocalValue(s, 1, Units193) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units176), TRUE, Empty))
Units205 == <<4588, 55407, 21, 10>>
Units206 == StringUnits("scores.reset")
Calljclcod4f_29(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_28(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units205, Val(c).f, Val(c).this, Ok(c.s, <<>>), Units206)
Units207 == <<4588, 55407, 22, 10>>
Calljclcod4f_31(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_7(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units207, Val(c).f, Val(c).this, Ok(c.s, <<Num([k |-> "int", neg |-> FALSE, i |-> 90, m |-> <<>>, e |-> 0])>>), Units195)
Units208 == <<4588, 55407, 23, 10>>
Calljclcod4f_33(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_7(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units208, Val(c).f, Val(c).this, Ok(c.s, <<Num([k |-> "int", neg |-> FALSE, i |-> 100, m |-> <<>>, e |-> 0])>>), Units195)
Units209 == <<4588, 55407, 25, 26>>
Argumentsjclcod4f_36(s, ctx) ==
  LET a1 == MemberValuejclcod4f_16(s, ctx, Units209) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units210 == <<4588, 55407, 25, 12>>
Calljclcod4f_37(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units201, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units210, Val(c), Undefined, Argumentsjclcod4f_36(c.s, ctx), Units201)
Assignjclcod4f_38(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units186, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), GetValueThen(Calljclcod4f_37(t.s, ctx)))
Statementsjclcod4f_40(s, ctx) ==
  LET q1 == StatementResult(Declarejclcod4f_25(s, ctx), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  LET q2 == StatementResult(GetValueThen(Calljclcod4f_27(q1.s, ctx)), Val(q1)) IN IF IsAbrupt(q2) THEN q2 ELSE
  LET q3 == StatementResult(GetValueThen(Calljclcod4f_29(q2.s, ctx)), Val(q2)) IN IF IsAbrupt(q3) THEN q3 ELSE
  LET q4 == StatementResult(GetValueThen(Calljclcod4f_31(q3.s, ctx)), Val(q3)) IN IF IsAbrupt(q4) THEN q4 ELSE
  LET q5 == StatementResult(GetValueThen(Calljclcod4f_33(q4.s, ctx)), Val(q4)) IN IF IsAbrupt(q5) THEN q5 ELSE
  LET q6 == StatementResult(Assignjclcod4f_15(q5.s, ctx), Val(q5)) IN IF IsAbrupt(q6) THEN q6 ELSE
  LET q7 == StatementResult(Assignjclcod4f_38(q6.s, ctx), Val(q6)) IN IF IsAbrupt(q7) THEN q7 ELSE
  StatementResult(Assignjclcod4f_20(q7.s, ctx), Val(q7))
Bodyjclcod4f_2(s, f, ctx, args) ==
  LET bodyCtx == [ctx EXCEPT !.var = ctx.lex] IN
  Statementsjclcod4f_40(s, bodyCtx)
CodeRecordjclcod4f_2 == [id |-> CodeBasejclcod4f + 2, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 202, 402>>, naming |-> [naming |-> "static", sfi |-> Units189, inferred |-> Empty], bare |-> TRUE]
Arrowjclcod4f_41(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_2, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_42(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units189, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_41(l1.s, ctx, Str(Units189))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Units211 == <<4588, 55407, 30, 18>>
Newjclcod4f_43(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units77, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE NewNamedAt(Units211, Val(r), Ok(r.s, <<Num([k |-> "int", neg |-> FALSE, i |-> 2, m |-> <<>>, e |-> 0])>>), Units77)
Declarejclcod4f_44(s, ctx) ==
  LET l1 == Ok(s, LocalReference(1, TRUE, Units193, TRUE)) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Newjclcod4f_43(l1.s, ctx)) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Units212 == <<4588, 55407, 31, 10>>
Calljclcod4f_46(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_7(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units212, Val(c).f, Val(c).this, Ok(c.s, <<Num([k |-> "int", neg |-> FALSE, i |-> 90, m |-> <<>>, e |-> 0])>>), Units195)
Units213 == <<4588, 55407, 32, 10>>
Calljclcod4f_48(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_9(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units213, Val(c).f, Val(c).this, Ok(c.s, <<>>), Units197)
Memberjclcod4f_49(s, ctx) ==
  LET r == LocalValue(s, 1, Units193) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units121), TRUE, Empty))
Units214 == <<4588, 55407, 33, 10>>
Units215 == StringUnits("scores.add")
Calljclcod4f_50(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_49(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units214, Val(c).f, Val(c).this, Ok(c.s, <<Num([k |-> "int", neg |-> FALSE, i |-> 90, m |-> <<>>, e |-> 0])>>), Units215)
Units216 == <<4588, 55407, 34, 10>>
Calljclcod4f_52(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_7(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units216, Val(c).f, Val(c).this, Ok(c.s, <<Num([k |-> "int", neg |-> FALSE, i |-> 100, m |-> <<>>, e |-> 0])>>), Units195)
Units217 == <<4588, 55407, 36, 26>>
Argumentsjclcod4f_55(s, ctx) ==
  LET a1 == MemberValuejclcod4f_16(s, ctx, Units217) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units218 == <<4588, 55407, 36, 12>>
Calljclcod4f_56(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units201, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units218, Val(c), Undefined, Argumentsjclcod4f_55(c.s, ctx), Units201)
Assignjclcod4f_57(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units186, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), GetValueThen(Calljclcod4f_56(t.s, ctx)))
Statementsjclcod4f_59(s, ctx) ==
  LET q1 == StatementResult(Declarejclcod4f_44(s, ctx), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  LET q2 == StatementResult(GetValueThen(Calljclcod4f_46(q1.s, ctx)), Val(q1)) IN IF IsAbrupt(q2) THEN q2 ELSE
  LET q3 == StatementResult(GetValueThen(Calljclcod4f_48(q2.s, ctx)), Val(q2)) IN IF IsAbrupt(q3) THEN q3 ELSE
  LET q4 == StatementResult(GetValueThen(Calljclcod4f_50(q3.s, ctx)), Val(q3)) IN IF IsAbrupt(q4) THEN q4 ELSE
  LET q5 == StatementResult(GetValueThen(Calljclcod4f_52(q4.s, ctx)), Val(q4)) IN IF IsAbrupt(q5) THEN q5 ELSE
  LET q6 == StatementResult(Assignjclcod4f_15(q5.s, ctx), Val(q5)) IN IF IsAbrupt(q6) THEN q6 ELSE
  LET q7 == StatementResult(Assignjclcod4f_57(q6.s, ctx), Val(q6)) IN IF IsAbrupt(q7) THEN q7 ELSE
  StatementResult(Assignjclcod4f_20(q7.s, ctx), Val(q7))
Bodyjclcod4f_3(s, f, ctx, args) ==
  LET bodyCtx == [ctx EXCEPT !.var = ctx.lex] IN
  Statementsjclcod4f_59(s, bodyCtx)
CodeRecordjclcod4f_3 == [id |-> CodeBasejclcod4f + 3, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 403, 600>>, naming |-> [naming |-> "static", sfi |-> Units190, inferred |-> Empty], bare |-> TRUE]
Arrowjclcod4f_60(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_3, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_61(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units190, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_60(l1.s, ctx, Str(Units190))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Unaryjclcod4f_62(s, ctx) ==
  UnaryThen("!", IdentifierValue(s, ctx.lex, Units185, TRUE, <<>>))
Binaryjclcod4f_63(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units186, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE EqualityRightThen(Val(r), "===", IdentifierValue(r.s, ctx.lex, Units187, TRUE, <<>>))
Logicaljclcod4f_64(s, ctx) ==
  LET r == Unaryjclcod4f_62(s, ctx) IN IF IsAbrupt(r) THEN r ELSE IF ToBooleanValue(Val(r)) THEN r ELSE Binaryjclcod4f_63(r.s, ctx)
CodeRecordjclcod4f_4 == [id |-> CodeBasejclcod4f + 4, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 601, 636>>, naming |-> [naming |-> "static", sfi |-> Units191, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_65(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_4, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_66(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units191, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_65(l1.s, ctx, Str(Units191))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Codejclcod4f_1(s, f, ctx, args) ==
  LET r == Bodyjclcod4f_1([s EXCEPT !.frame = <<Empty>>], f, ctx, args) IN [r EXCEPT !.s.frame = s.frame]
Codejclcod4f_2(s, f, ctx, args) ==
  LET r == Bodyjclcod4f_2([s EXCEPT !.frame = <<Empty>>], f, ctx, args) IN [r EXCEPT !.s.frame = s.frame]
Codejclcod4f_3(s, f, ctx, args) ==
  LET r == Bodyjclcod4f_3([s EXCEPT !.frame = <<Empty>>], f, ctx, args) IN [r EXCEPT !.s.frame = s.frame]
Codejclcod4f_4(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  LET e == Logicaljclcod4f_64(i.s, i.ctx) IN IF IsAbrupt(e) THEN e ELSE Abrupt(e.s, Completion("return", Val(e), Empty))
VARIABLE heap
vars == <<heap>>
Step1(a) ==
  LET s == StepStart(a[1])
      converted == [s |-> s, args |-> <<>>]
  IN FaultActionOf(s, <<99, 108, 101, 97, 114, 87, 105, 110, 100, 111, 119>>, converted, {}, a, "clearWindow throws: ", ", at model.ts:7")
clearWindow == heap' \in ApplyTo(Step1, <<heap>>)
Step2(a) ==
  LET s == StepStart(a[1])
      converted == [s |-> s, args |-> <<>>]
  IN FaultActionOf(s, <<114, 101, 115, 101, 116, 87, 105, 110, 100, 111, 119>>, converted, {}, a, "resetWindow throws: ", ", at model.ts:18")
resetWindow == heap' \in ApplyTo(Step2, <<heap>>)
Step3(a) ==
  LET s == StepStart(a[1])
      converted == [s |-> s, args |-> <<>>]
  IN FaultActionOf(s, <<109, 105, 120, 101, 100, 83, 99, 111, 114, 101, 115>>, converted, {}, a, "mixedScores throws: ", ", at model.ts:29")
mixedScores == heap' \in ApplyTo(Step3, <<heap>>)
Check4(a) ==
  LET converted == [s |-> StepStart(a[1]), args |-> <<>>]
  IN HoldsOf(converted.s, <<97, 118, 101, 114, 97, 103, 101, 85, 115, 101, 115, 67, 117, 114, 114, 101, 110, 116, 87, 105, 110, 100, 111, 119>>, converted.args)
averageUsesCurrentWindow == ApplyTo(Check4, <<heap>>)
InitialSet == ApplyTo(InitialStates, InitialState)
Init == heap \in InitialSet
Next == \/ clearWindow
        \/ resetWindow
        \/ mixedScores
Spec == /\ Init
        /\ [][Next]_vars
====