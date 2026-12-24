---- MODULE ProgramCode ----
EXTENDS ESRuntime, ESCanonical
CodeBasejclcod4f == 11
Units6 == StringUnits("bgBG")
Units7 == StringUnits("localeText")
Units9 == StringUnits("defaultProps")
Units10 == StringUnits("MuiDataGrid")
Units11 == StringUnits("components")
Units39 == StringUnits("toolbarFiltersTooltipActive")
Units40 == StringUnits("columnHeaderFiltersTooltipActive")
Units90 == <<1055, 1086, 1082, 1072, 1078, 1080, 32, 1060, 1080, 1083, 1090, 1088, 1080, 1090, 1077>>
Units93 == StringUnits("toolbarFiltersTooltipShow")
Units298 == StringUnits("units")
Units299 == StringUnits("tested")
Units300 == StringUnits("result")
Units301 == StringUnits("expected")
Units302 == StringUnits("twoFilters")
Units303 == StringUnits("oneFilter")
Units304 == StringUnits("showFilters")
Units305 == StringUnits("matchesFilterCount")
Units306 == StringUnits("charCodeAt")
Memberjclcod4f_2(s, ctx) ==
  LET r == LocalValue(s, 1, <<99>>) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units306), TRUE, Empty))
Units307 == <<4588, 55407, 3, 53>>
Units308 == StringUnits("c.charCodeAt")
Calljclcod4f_3(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_2(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units307, Val(c).f, Val(c).this, Ok(c.s, <<Num([k |-> "int", neg |-> FALSE, i |-> 0, m |-> <<>>, e |-> 0])>>), Units308)
Bodyjclcod4f_2(s, f, ctx, args) ==
  LET bodyCtx == [ctx EXCEPT !.var = ctx.lex] IN
  LET e == GetValueThen(Calljclcod4f_3(s, bodyCtx)) IN IF IsAbrupt(e) THEN e ELSE Abrupt(e.s, Completion("return", Val(e), Empty))
CodeRecordjclcod4f_2 == [id |-> CodeBasejclcod4f + 2, strict |-> TRUE, kind |-> "normal", length |-> 1, sourceText |-> <<300734575, 32, 51>>, naming |-> [naming |-> "anonymous", sfi |-> <<>>, inferred |-> <<>>], bare |-> TRUE]
Arrowjclcod4f_4(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_2, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Argumentsjclcod4f_5(s, ctx) ==
  LET a1 == Arrowjclcod4f_4(s, ctx, EmptyStr) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units309 == StringUnits("split")
Memberjclcod4f_6(s, ctx) ==
  LET r == LocalValue(s, 1, <<115>>) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units309), TRUE, Empty))
Units310 == <<4588, 55407, 3, 32>>
Units311 == StringUnits("s.split")
Calljclcod4f_7(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_6(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units310, Val(c).f, Val(c).this, Ok(c.s, <<Str(<<>>)>>), Units311)
Memberjclcod4f_8(s, ctx) ==
  LET r == GetValueThen(Calljclcod4f_7(s, ctx)) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(<<109, 97, 112>>), TRUE, Empty))
Units312 == <<4588, 55407, 3, 42>>
Calljclcod4f_9(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_8(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallArgumentsAt(Units312, Val(c).f, Val(c).this, Argumentsjclcod4f_5(c.s, ctx))
Units313 == StringUnits("join")
Memberjclcod4f_10(s, ctx) ==
  LET r == GetValueThen(Calljclcod4f_9(s, ctx)) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units313), TRUE, Empty))
Units314 == <<4588, 55407, 3, 68>>
Units315 == StringUnits(",")
Calljclcod4f_11(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_10(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallArgumentsAt(Units314, Val(c).f, Val(c).this, Ok(c.s, <<Str(Units315)>>))
Bodyjclcod4f_1(s, f, ctx, args) ==
  LET bodyCtx == [ctx EXCEPT !.var = ctx.lex] IN
  LET e == GetValueThen(Calljclcod4f_11(s, bodyCtx)) IN IF IsAbrupt(e) THEN e ELSE Abrupt(e.s, Completion("return", Val(e), Empty))
CodeRecordjclcod4f_1 == [id |-> CodeBasejclcod4f + 1, strict |-> TRUE, kind |-> "normal", length |-> 1, sourceText |-> <<300734575, 1, 62>>, naming |-> [naming |-> "static", sfi |-> Units298, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_12(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_1, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_13(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units298, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_12(l1.s, ctx, Str(Units298))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Declarejclcod4f_14(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units299, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, False)) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Declarejclcod4f_15(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units300, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, Str(<<>>))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Declarejclcod4f_16(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units301, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, Str(<<>>))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Assignjclcod4f_17(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units299, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Ok(t.s, True))
MemberValuejclcod4f_18(s, ctx, pos) ==
  LET r == IdentifierValue(s, ctx.lex, Units6, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE PropertyValue(r.s, Val(r), Str(Units11), pos)
Units316 == <<4588, 55407, 11, 23>>
MemberValuejclcod4f_19(s, ctx, pos) ==
  LET r == MemberValuejclcod4f_18(s, ctx, Units316) IN IF IsAbrupt(r) THEN r ELSE PropertyValue(r.s, Val(r), Str(Units10), pos)
Units317 == <<4588, 55407, 11, 34>>
MemberValuejclcod4f_20(s, ctx, pos) ==
  LET r == MemberValuejclcod4f_19(s, ctx, Units317) IN IF IsAbrupt(r) THEN r ELSE PropertyValue(r.s, Val(r), Str(Units9), pos)
Units318 == <<4588, 55407, 11, 46>>
MemberValuejclcod4f_21(s, ctx, pos) ==
  LET r == MemberValuejclcod4f_20(s, ctx, Units318) IN IF IsAbrupt(r) THEN r ELSE PropertyValue(r.s, Val(r), Str(Units7), pos)
Units319 == <<4588, 55407, 11, 59>>
Memberjclcod4f_22(s, ctx) ==
  LET r == MemberValuejclcod4f_21(s, ctx, Units319) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units39), TRUE, Empty))
Units320 == <<4588, 55407, 11, 70>>
Units321 == StringUnits("bgBG.components.MuiDataGrid.defaultProps.localeText.toolbarFiltersTooltipActive")
Calljclcod4f_23(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_22(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units320, Val(c).f, Val(c).this, Ok(c.s, <<Num([k |-> "int", neg |-> FALSE, i |-> 2, m |-> <<>>, e |-> 0])>>), Units321)
Argumentsjclcod4f_24(s, ctx) ==
  LET a1 == GetValueThen(Calljclcod4f_23(s, ctx)) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units322 == <<4588, 55407, 11, 12>>
Calljclcod4f_25(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units298, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units322, Val(c), Undefined, Argumentsjclcod4f_24(c.s, ctx), Units298)
Assignjclcod4f_26(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units300, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), GetValueThen(Calljclcod4f_25(t.s, ctx)))
Units323 == <<4588, 55407, 12, 14>>
Units324 == <<50, 32, 1072, 1082, 1090, 1080, 1074, 1085, 1080, 32, 1092, 1080, 1083, 1090, 1098, 1088, 1072>>
Calljclcod4f_27(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units298, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units323, Val(c), Undefined, Ok(c.s, <<Str(Units324)>>), Units298)
Assignjclcod4f_28(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units301, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), GetValueThen(Calljclcod4f_27(t.s, ctx)))
Statementsjclcod4f_29(s, ctx) ==
  LET q1 == StatementResult(Assignjclcod4f_17(s, ctx), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  LET q2 == StatementResult(Assignjclcod4f_26(q1.s, ctx), Val(q1)) IN IF IsAbrupt(q2) THEN q2 ELSE
  StatementResult(Assignjclcod4f_28(q2.s, ctx), Val(q2))
CodeRecordjclcod4f_3 == [id |-> CodeBasejclcod4f + 3, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 63, 231>>, naming |-> [naming |-> "static", sfi |-> Units302, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_30(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_3, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_31(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units302, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_30(l1.s, ctx, Str(Units302))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Units325 == <<4588, 55407, 17, 23>>
MemberValuejclcod4f_34(s, ctx, pos) ==
  LET r == MemberValuejclcod4f_18(s, ctx, Units325) IN IF IsAbrupt(r) THEN r ELSE PropertyValue(r.s, Val(r), Str(Units10), pos)
Units326 == <<4588, 55407, 17, 34>>
MemberValuejclcod4f_35(s, ctx, pos) ==
  LET r == MemberValuejclcod4f_34(s, ctx, Units326) IN IF IsAbrupt(r) THEN r ELSE PropertyValue(r.s, Val(r), Str(Units9), pos)
Units327 == <<4588, 55407, 17, 46>>
MemberValuejclcod4f_36(s, ctx, pos) ==
  LET r == MemberValuejclcod4f_35(s, ctx, Units327) IN IF IsAbrupt(r) THEN r ELSE PropertyValue(r.s, Val(r), Str(Units7), pos)
Units328 == <<4588, 55407, 17, 59>>
Memberjclcod4f_37(s, ctx) ==
  LET r == MemberValuejclcod4f_36(s, ctx, Units328) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units40), TRUE, Empty))
Units329 == <<4588, 55407, 17, 70>>
Units330 == StringUnits("bgBG.components.MuiDataGrid.defaultProps.localeText.columnHeaderFiltersTooltipActive")
Calljclcod4f_38(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_37(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units329, Val(c).f, Val(c).this, Ok(c.s, <<Num([k |-> "int", neg |-> FALSE, i |-> 1, m |-> <<>>, e |-> 0])>>), Units330)
Argumentsjclcod4f_39(s, ctx) ==
  LET a1 == GetValueThen(Calljclcod4f_38(s, ctx)) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units331 == <<4588, 55407, 17, 12>>
Calljclcod4f_40(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units298, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units331, Val(c), Undefined, Argumentsjclcod4f_39(c.s, ctx), Units298)
Assignjclcod4f_41(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units300, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), GetValueThen(Calljclcod4f_40(t.s, ctx)))
Units332 == <<4588, 55407, 18, 14>>
Units333 == <<49, 32, 1072, 1082, 1090, 1080, 1074, 1077, 1085, 32, 1092, 1080, 1083, 1090, 1098, 1088>>
Calljclcod4f_42(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units298, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units332, Val(c), Undefined, Ok(c.s, <<Str(Units333)>>), Units298)
Assignjclcod4f_43(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units301, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), GetValueThen(Calljclcod4f_42(t.s, ctx)))
Statementsjclcod4f_44(s, ctx) ==
  LET q1 == StatementResult(Assignjclcod4f_17(s, ctx), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  LET q2 == StatementResult(Assignjclcod4f_41(q1.s, ctx), Val(q1)) IN IF IsAbrupt(q2) THEN q2 ELSE
  StatementResult(Assignjclcod4f_43(q2.s, ctx), Val(q2))
CodeRecordjclcod4f_4 == [id |-> CodeBasejclcod4f + 4, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 232, 404>>, naming |-> [naming |-> "static", sfi |-> Units303, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_45(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_4, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_46(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units303, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_45(l1.s, ctx, Str(Units303))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Units334 == <<4588, 55407, 23, 23>>
MemberValuejclcod4f_49(s, ctx, pos) ==
  LET r == MemberValuejclcod4f_18(s, ctx, Units334) IN IF IsAbrupt(r) THEN r ELSE PropertyValue(r.s, Val(r), Str(Units10), pos)
Units335 == <<4588, 55407, 23, 34>>
MemberValuejclcod4f_50(s, ctx, pos) ==
  LET r == MemberValuejclcod4f_49(s, ctx, Units335) IN IF IsAbrupt(r) THEN r ELSE PropertyValue(r.s, Val(r), Str(Units9), pos)
Units336 == <<4588, 55407, 23, 46>>
MemberValuejclcod4f_51(s, ctx, pos) ==
  LET r == MemberValuejclcod4f_50(s, ctx, Units336) IN IF IsAbrupt(r) THEN r ELSE PropertyValue(r.s, Val(r), Str(Units7), pos)
Units337 == <<4588, 55407, 23, 59>>
MemberValuejclcod4f_52(s, ctx, pos) ==
  LET r == MemberValuejclcod4f_51(s, ctx, Units337) IN IF IsAbrupt(r) THEN r ELSE PropertyValue(r.s, Val(r), Str(Units93), pos)
Units338 == <<4588, 55407, 23, 70>>
Argumentsjclcod4f_53(s, ctx) ==
  LET a1 == MemberValuejclcod4f_52(s, ctx, Units338) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units339 == <<4588, 55407, 23, 12>>
Calljclcod4f_54(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units298, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units339, Val(c), Undefined, Argumentsjclcod4f_53(c.s, ctx), Units298)
Assignjclcod4f_55(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units300, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), GetValueThen(Calljclcod4f_54(t.s, ctx)))
Units340 == <<4588, 55407, 24, 14>>
Calljclcod4f_56(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units298, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units340, Val(c), Undefined, Ok(c.s, <<Str(Units90)>>), Units298)
Assignjclcod4f_57(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units301, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), GetValueThen(Calljclcod4f_56(t.s, ctx)))
Statementsjclcod4f_58(s, ctx) ==
  LET q1 == StatementResult(Assignjclcod4f_17(s, ctx), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  LET q2 == StatementResult(Assignjclcod4f_55(q1.s, ctx), Val(q1)) IN IF IsAbrupt(q2) THEN q2 ELSE
  StatementResult(Assignjclcod4f_57(q2.s, ctx), Val(q2))
CodeRecordjclcod4f_5 == [id |-> CodeBasejclcod4f + 5, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 405, 566>>, naming |-> [naming |-> "static", sfi |-> Units304, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_59(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_5, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_60(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units304, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_59(l1.s, ctx, Str(Units304))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Unaryjclcod4f_61(s, ctx) ==
  UnaryThen("!", IdentifierValue(s, ctx.lex, Units299, TRUE, <<>>))
Binaryjclcod4f_62(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units300, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE EqualityRightThen(Val(r), "===", IdentifierValue(r.s, ctx.lex, Units301, TRUE, <<>>))
Logicaljclcod4f_63(s, ctx) ==
  LET r == Unaryjclcod4f_61(s, ctx) IN IF IsAbrupt(r) THEN r ELSE IF ToBooleanValue(Val(r)) THEN r ELSE Binaryjclcod4f_62(r.s, ctx)
CodeRecordjclcod4f_6 == [id |-> CodeBasejclcod4f + 6, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 567, 602>>, naming |-> [naming |-> "static", sfi |-> Units305, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_64(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_6, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_65(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units305, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_64(l1.s, ctx, Str(Units305))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Codejclcod4f_1(s, f, ctx, args) ==
  LET r == Bodyjclcod4f_1([s EXCEPT !.frame = <<Arg(args, 1)>>], f, ctx, args) IN [r EXCEPT !.s.frame = s.frame]
Codejclcod4f_2(s, f, ctx, args) ==
  LET r == Bodyjclcod4f_2([s EXCEPT !.frame = <<Arg(args, 1)>>], f, ctx, args) IN [r EXCEPT !.s.frame = s.frame]
Codejclcod4f_3(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  Statementsjclcod4f_29(i.s, i.ctx)
Codejclcod4f_4(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  Statementsjclcod4f_44(i.s, i.ctx)
Codejclcod4f_5(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  Statementsjclcod4f_58(i.s, i.ctx)
Codejclcod4f_6(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  LET e == Logicaljclcod4f_63(i.s, i.ctx) IN IF IsAbrupt(e) THEN e ELSE Abrupt(e.s, Completion("return", Val(e), Empty))
VARIABLE heap
vars == <<heap>>
Step1(a) ==
  LET s == StepStart(a[1])
      converted == [s |-> s, args |-> <<>>]
  IN FaultActionOf(s, <<116, 119, 111, 70, 105, 108, 116, 101, 114, 115>>, converted, {})
twoFilters == heap' \in ApplyTo(Step1, <<heap>>)
Step2(a) ==
  LET s == StepStart(a[1])
      converted == [s |-> s, args |-> <<>>]
  IN FaultActionOf(s, <<111, 110, 101, 70, 105, 108, 116, 101, 114>>, converted, {})
oneFilter == heap' \in ApplyTo(Step2, <<heap>>)
Step3(a) ==
  LET s == StepStart(a[1])
      converted == [s |-> s, args |-> <<>>]
  IN FaultActionOf(s, <<115, 104, 111, 119, 70, 105, 108, 116, 101, 114, 115>>, converted, {})
showFilters == heap' \in ApplyTo(Step3, <<heap>>)
Check4(a) ==
  LET converted == [s |-> StepStart(a[1]), args |-> <<>>]
  IN HoldsOf(converted.s, <<109, 97, 116, 99, 104, 101, 115, 70, 105, 108, 116, 101, 114, 67, 111, 117, 110, 116>>, converted.args)
matchesFilterCount == ApplyTo(Check4, <<heap>>)
InitialSet == ApplyTo(InitialStates, InitialState)
Init == heap \in InitialSet
Next == \/ twoFilters
        \/ oneFilter
        \/ showFilters
Spec == /\ Init
        /\ [][Next]_vars
====