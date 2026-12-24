---- MODULE ProgramCode ----
EXTENDS ESRuntime, ESCanonical
CodeBasejclcod4f == 14
Units6 == StringUnits("zhCN")
Units7 == StringUnits("localeText")
Units9 == StringUnits("defaultProps")
Units10 == StringUnits("MuiDataGrid")
Units11 == StringUnits("components")
Units178 == StringUnits("filterOperatorAfter")
Units179 == <<22312, 21518, 38754>>
Units180 == StringUnits("filterOperatorOnOrAfter")
Units184 == StringUnits("filterOperatorOnOrBefore")
Units214 == <<22312, 24403, 21069, 25110, 21518, 38754>>
Units217 == <<22312, 24403, 21069, 25110, 21069, 38754>>
Units323 == StringUnits("units")
Units324 == StringUnits("tested")
Units325 == StringUnits("result")
Units326 == StringUnits("expected")
Units327 == StringUnits("onOrAfter")
Units328 == StringUnits("onOrBefore")
Units329 == StringUnits("strictAfter")
Units330 == StringUnits("dateLabelMatchesBoundary")
Units331 == StringUnits("character")
Units332 == StringUnits("charCodeAt")
Memberjclcod4f_2(s, ctx) ==
  LET r == LocalValue(s, 1, Units331) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units332), TRUE, Empty))
Units333 == <<4588, 55407, 3, 75>>
Units334 == StringUnits("character.charCodeAt")
Calljclcod4f_3(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_2(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units333, Val(c).f, Val(c).this, Ok(c.s, <<Num([k |-> "int", neg |-> FALSE, i |-> 0, m |-> <<>>, e |-> 0])>>), Units334)
Bodyjclcod4f_2(s, f, ctx, args) ==
  LET bodyCtx == [ctx EXCEPT !.var = ctx.lex] IN
  LET e == GetValueThen(Calljclcod4f_3(s, bodyCtx)) IN IF IsAbrupt(e) THEN e ELSE Abrupt(e.s, Completion("return", Val(e), Empty))
CodeRecordjclcod4f_2 == [id |-> CodeBasejclcod4f + 2, strict |-> TRUE, kind |-> "normal", length |-> 1, sourceText |-> <<300734575, 38, 73>>, naming |-> [naming |-> "anonymous", sfi |-> <<>>, inferred |-> <<>>], bare |-> TRUE]
Arrowjclcod4f_4(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_2, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Argumentsjclcod4f_5(s, ctx) ==
  LET a1 == Arrowjclcod4f_4(s, ctx, EmptyStr) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units335 == StringUnits("text")
Units336 == StringUnits("split")
Memberjclcod4f_6(s, ctx) ==
  LET r == LocalValue(s, 1, Units335) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units336), TRUE, Empty))
Units337 == <<4588, 55407, 3, 38>>
Units338 == StringUnits("text.split")
Calljclcod4f_7(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_6(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units337, Val(c).f, Val(c).this, Ok(c.s, <<Str(<<>>)>>), Units338)
Memberjclcod4f_8(s, ctx) ==
  LET r == GetValueThen(Calljclcod4f_7(s, ctx)) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(<<109, 97, 112>>), TRUE, Empty))
Units339 == <<4588, 55407, 3, 48>>
Calljclcod4f_9(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_8(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallArgumentsAt(Units339, Val(c).f, Val(c).this, Argumentsjclcod4f_5(c.s, ctx))
Units340 == StringUnits("join")
Memberjclcod4f_10(s, ctx) ==
  LET r == GetValueThen(Calljclcod4f_9(s, ctx)) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units340), TRUE, Empty))
Units341 == <<4588, 55407, 3, 90>>
Units342 == StringUnits(",")
Calljclcod4f_11(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_10(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallArgumentsAt(Units341, Val(c).f, Val(c).this, Ok(c.s, <<Str(Units342)>>))
Bodyjclcod4f_1(s, f, ctx, args) ==
  LET bodyCtx == [ctx EXCEPT !.var = ctx.lex] IN
  LET e == GetValueThen(Calljclcod4f_11(s, bodyCtx)) IN IF IsAbrupt(e) THEN e ELSE Abrupt(e.s, Completion("return", Val(e), Empty))
CodeRecordjclcod4f_1 == [id |-> CodeBasejclcod4f + 1, strict |-> TRUE, kind |-> "normal", length |-> 1, sourceText |-> <<300734575, 1, 84>>, naming |-> [naming |-> "static", sfi |-> Units323, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_12(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_1, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_13(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units323, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_12(l1.s, ctx, Str(Units323))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Declarejclcod4f_14(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units324, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, False)) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Declarejclcod4f_15(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units325, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, Str(<<>>))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Declarejclcod4f_16(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units326, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, Str(<<>>))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Assignjclcod4f_17(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units324, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Ok(t.s, True))
MemberValuejclcod4f_18(s, ctx, pos) ==
  LET r == IdentifierValue(s, ctx.lex, Units6, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE PropertyValue(r.s, Val(r), Str(Units11), pos)
Units343 == <<4588, 55407, 11, 23>>
MemberValuejclcod4f_19(s, ctx, pos) ==
  LET r == MemberValuejclcod4f_18(s, ctx, Units343) IN IF IsAbrupt(r) THEN r ELSE PropertyValue(r.s, Val(r), Str(Units10), pos)
Units344 == <<4588, 55407, 11, 34>>
MemberValuejclcod4f_20(s, ctx, pos) ==
  LET r == MemberValuejclcod4f_19(s, ctx, Units344) IN IF IsAbrupt(r) THEN r ELSE PropertyValue(r.s, Val(r), Str(Units9), pos)
Units345 == <<4588, 55407, 11, 46>>
MemberValuejclcod4f_21(s, ctx, pos) ==
  LET r == MemberValuejclcod4f_20(s, ctx, Units345) IN IF IsAbrupt(r) THEN r ELSE PropertyValue(r.s, Val(r), Str(Units7), pos)
Units346 == <<4588, 55407, 11, 59>>
MemberValuejclcod4f_22(s, ctx, pos) ==
  LET r == MemberValuejclcod4f_21(s, ctx, Units346) IN IF IsAbrupt(r) THEN r ELSE PropertyValue(r.s, Val(r), Str(Units180), pos)
Units347 == <<4588, 55407, 11, 70>>
Argumentsjclcod4f_23(s, ctx) ==
  LET a1 == MemberValuejclcod4f_22(s, ctx, Units347) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units348 == <<4588, 55407, 11, 12>>
Calljclcod4f_24(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units323, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units348, Val(c), Undefined, Argumentsjclcod4f_23(c.s, ctx), Units323)
Assignjclcod4f_25(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units325, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), GetValueThen(Calljclcod4f_24(t.s, ctx)))
Units349 == <<4588, 55407, 12, 14>>
Calljclcod4f_26(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units323, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units349, Val(c), Undefined, Ok(c.s, <<Str(Units214)>>), Units323)
Assignjclcod4f_27(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units326, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), GetValueThen(Calljclcod4f_26(t.s, ctx)))
Statementsjclcod4f_28(s, ctx) ==
  LET q1 == StatementResult(Assignjclcod4f_17(s, ctx), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  LET q2 == StatementResult(Assignjclcod4f_25(q1.s, ctx), Val(q1)) IN IF IsAbrupt(q2) THEN q2 ELSE
  StatementResult(Assignjclcod4f_27(q2.s, ctx), Val(q2))
CodeRecordjclcod4f_3 == [id |-> CodeBasejclcod4f + 3, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 85, 235>>, naming |-> [naming |-> "static", sfi |-> Units327, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_29(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_3, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_30(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units327, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_29(l1.s, ctx, Str(Units327))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Units350 == <<4588, 55407, 17, 23>>
MemberValuejclcod4f_33(s, ctx, pos) ==
  LET r == MemberValuejclcod4f_18(s, ctx, Units350) IN IF IsAbrupt(r) THEN r ELSE PropertyValue(r.s, Val(r), Str(Units10), pos)
Units351 == <<4588, 55407, 17, 34>>
MemberValuejclcod4f_34(s, ctx, pos) ==
  LET r == MemberValuejclcod4f_33(s, ctx, Units351) IN IF IsAbrupt(r) THEN r ELSE PropertyValue(r.s, Val(r), Str(Units9), pos)
Units352 == <<4588, 55407, 17, 46>>
MemberValuejclcod4f_35(s, ctx, pos) ==
  LET r == MemberValuejclcod4f_34(s, ctx, Units352) IN IF IsAbrupt(r) THEN r ELSE PropertyValue(r.s, Val(r), Str(Units7), pos)
Units353 == <<4588, 55407, 17, 59>>
MemberValuejclcod4f_36(s, ctx, pos) ==
  LET r == MemberValuejclcod4f_35(s, ctx, Units353) IN IF IsAbrupt(r) THEN r ELSE PropertyValue(r.s, Val(r), Str(Units184), pos)
Units354 == <<4588, 55407, 17, 70>>
Argumentsjclcod4f_37(s, ctx) ==
  LET a1 == MemberValuejclcod4f_36(s, ctx, Units354) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units355 == <<4588, 55407, 17, 12>>
Calljclcod4f_38(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units323, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units355, Val(c), Undefined, Argumentsjclcod4f_37(c.s, ctx), Units323)
Assignjclcod4f_39(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units325, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), GetValueThen(Calljclcod4f_38(t.s, ctx)))
Units356 == <<4588, 55407, 18, 14>>
Calljclcod4f_40(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units323, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units356, Val(c), Undefined, Ok(c.s, <<Str(Units217)>>), Units323)
Assignjclcod4f_41(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units326, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), GetValueThen(Calljclcod4f_40(t.s, ctx)))
Statementsjclcod4f_42(s, ctx) ==
  LET q1 == StatementResult(Assignjclcod4f_17(s, ctx), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  LET q2 == StatementResult(Assignjclcod4f_39(q1.s, ctx), Val(q1)) IN IF IsAbrupt(q2) THEN q2 ELSE
  StatementResult(Assignjclcod4f_41(q2.s, ctx), Val(q2))
CodeRecordjclcod4f_4 == [id |-> CodeBasejclcod4f + 4, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 236, 387>>, naming |-> [naming |-> "static", sfi |-> Units328, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_43(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_4, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_44(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units328, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_43(l1.s, ctx, Str(Units328))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Units357 == <<4588, 55407, 23, 23>>
MemberValuejclcod4f_47(s, ctx, pos) ==
  LET r == MemberValuejclcod4f_18(s, ctx, Units357) IN IF IsAbrupt(r) THEN r ELSE PropertyValue(r.s, Val(r), Str(Units10), pos)
Units358 == <<4588, 55407, 23, 34>>
MemberValuejclcod4f_48(s, ctx, pos) ==
  LET r == MemberValuejclcod4f_47(s, ctx, Units358) IN IF IsAbrupt(r) THEN r ELSE PropertyValue(r.s, Val(r), Str(Units9), pos)
Units359 == <<4588, 55407, 23, 46>>
MemberValuejclcod4f_49(s, ctx, pos) ==
  LET r == MemberValuejclcod4f_48(s, ctx, Units359) IN IF IsAbrupt(r) THEN r ELSE PropertyValue(r.s, Val(r), Str(Units7), pos)
Units360 == <<4588, 55407, 23, 59>>
MemberValuejclcod4f_50(s, ctx, pos) ==
  LET r == MemberValuejclcod4f_49(s, ctx, Units360) IN IF IsAbrupt(r) THEN r ELSE PropertyValue(r.s, Val(r), Str(Units178), pos)
Units361 == <<4588, 55407, 23, 70>>
Argumentsjclcod4f_51(s, ctx) ==
  LET a1 == MemberValuejclcod4f_50(s, ctx, Units361) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units362 == <<4588, 55407, 23, 12>>
Calljclcod4f_52(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units323, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units362, Val(c), Undefined, Argumentsjclcod4f_51(c.s, ctx), Units323)
Assignjclcod4f_53(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units325, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), GetValueThen(Calljclcod4f_52(t.s, ctx)))
Units363 == <<4588, 55407, 24, 14>>
Calljclcod4f_54(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units323, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units363, Val(c), Undefined, Ok(c.s, <<Str(Units179)>>), Units323)
Assignjclcod4f_55(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units326, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), GetValueThen(Calljclcod4f_54(t.s, ctx)))
Statementsjclcod4f_56(s, ctx) ==
  LET q1 == StatementResult(Assignjclcod4f_17(s, ctx), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  LET q2 == StatementResult(Assignjclcod4f_53(q1.s, ctx), Val(q1)) IN IF IsAbrupt(q2) THEN q2 ELSE
  StatementResult(Assignjclcod4f_55(q2.s, ctx), Val(q2))
CodeRecordjclcod4f_5 == [id |-> CodeBasejclcod4f + 5, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 388, 531>>, naming |-> [naming |-> "static", sfi |-> Units329, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_57(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_5, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_58(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units329, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_57(l1.s, ctx, Str(Units329))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Unaryjclcod4f_59(s, ctx) ==
  UnaryThen("!", IdentifierValue(s, ctx.lex, Units324, TRUE, <<>>))
Binaryjclcod4f_60(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units325, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE EqualityRightThen(Val(r), "===", IdentifierValue(r.s, ctx.lex, Units326, TRUE, <<>>))
Logicaljclcod4f_61(s, ctx) ==
  LET r == Unaryjclcod4f_59(s, ctx) IN IF IsAbrupt(r) THEN r ELSE IF ToBooleanValue(Val(r)) THEN r ELSE Binaryjclcod4f_60(r.s, ctx)
CodeRecordjclcod4f_6 == [id |-> CodeBasejclcod4f + 6, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 532, 567>>, naming |-> [naming |-> "static", sfi |-> Units330, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_62(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_6, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_63(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units330, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_62(l1.s, ctx, Str(Units330))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Codejclcod4f_1(s, f, ctx, args) ==
  LET r == Bodyjclcod4f_1([s EXCEPT !.frame = <<Arg(args, 1)>>], f, ctx, args) IN [r EXCEPT !.s.frame = s.frame]
Codejclcod4f_2(s, f, ctx, args) ==
  LET r == Bodyjclcod4f_2([s EXCEPT !.frame = <<Arg(args, 1)>>], f, ctx, args) IN [r EXCEPT !.s.frame = s.frame]
Codejclcod4f_3(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  Statementsjclcod4f_28(i.s, i.ctx)
Codejclcod4f_4(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  Statementsjclcod4f_42(i.s, i.ctx)
Codejclcod4f_5(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  Statementsjclcod4f_56(i.s, i.ctx)
Codejclcod4f_6(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  LET e == Logicaljclcod4f_61(i.s, i.ctx) IN IF IsAbrupt(e) THEN e ELSE Abrupt(e.s, Completion("return", Val(e), Empty))
VARIABLE heap
vars == <<heap>>
Step1(a) ==
  LET s == StepStart(a[1])
      converted == [s |-> s, args |-> <<>>]
  IN FaultActionOf(s, <<111, 110, 79, 114, 65, 102, 116, 101, 114>>, converted, {})
onOrAfter == heap' \in ApplyTo(Step1, <<heap>>)
Step2(a) ==
  LET s == StepStart(a[1])
      converted == [s |-> s, args |-> <<>>]
  IN FaultActionOf(s, <<111, 110, 79, 114, 66, 101, 102, 111, 114, 101>>, converted, {})
onOrBefore == heap' \in ApplyTo(Step2, <<heap>>)
Step3(a) ==
  LET s == StepStart(a[1])
      converted == [s |-> s, args |-> <<>>]
  IN FaultActionOf(s, <<115, 116, 114, 105, 99, 116, 65, 102, 116, 101, 114>>, converted, {})
strictAfter == heap' \in ApplyTo(Step3, <<heap>>)
Check4(a) ==
  LET converted == [s |-> StepStart(a[1]), args |-> <<>>]
  IN HoldsOf(converted.s, <<100, 97, 116, 101, 76, 97, 98, 101, 108, 77, 97, 116, 99, 104, 101, 115, 66, 111, 117, 110, 100, 97, 114, 121>>, converted.args)
dateLabelMatchesBoundary == ApplyTo(Check4, <<heap>>)
InitialSet == ApplyTo(InitialStates, InitialState)
Init == heap \in InitialSet
Next == \/ onOrAfter
        \/ onOrBefore
        \/ strictAfter
Spec == /\ Init
        /\ [][Next]_vars
====