---- MODULE ProgramCode ----
EXTENDS ESRuntime, ESCanonical
CodeBasejclcod4f == 0
Units451 == StringUnits("date")
Units482 == StringUnits("m2")
Units486 == StringUnits("m4")
Units488 == StringUnits("m5")
Units489 == StringUnits("Junho")
Units512 == StringUnits("months")
Units630 == StringUnits("input")
Units1038 == StringUnits("vxe")
Units1039 == StringUnits("units")
Units1040 == StringUnits("tested")
Units1041 == StringUnits("result")
Units1042 == StringUnits("expected")
Units1043 == StringUnits("mayCell")
Units1044 == StringUnits("mayHeading")
Units1045 == StringUnits("marchCell")
Units1046 == StringUnits("juneCell")
Units1047 == StringUnits("monthNamesMatch")
Units1048 == StringUnits("letter")
Units1049 == StringUnits("charCodeAt")
Memberjclcod4f_2(s, ctx) ==
  LET r == LocalValue(s, 1, Units1048) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units1049), TRUE, Empty))
Units1050 == <<4588, 55407, 3, 73>>
Units1051 == StringUnits("letter.charCodeAt")
Calljclcod4f_3(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_2(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units1050, Val(c).f, Val(c).this, Ok(c.s, <<Num([k |-> "int", neg |-> FALSE, i |-> 0, m |-> <<>>, e |-> 0])>>), Units1051)
Bodyjclcod4f_2(s, f, ctx, args) ==
  LET bodyCtx == [ctx EXCEPT !.var = ctx.lex] IN
  LET e == GetValueThen(Calljclcod4f_3(s, bodyCtx)) IN IF IsAbrupt(e) THEN e ELSE Abrupt(e.s, Completion("return", Val(e), Empty))
CodeRecordjclcod4f_2 == [id |-> CodeBasejclcod4f + 2, strict |-> TRUE, kind |-> "normal", length |-> 1, sourceText |-> <<300734575, 40, 71>>, naming |-> [naming |-> "anonymous", sfi |-> <<>>, inferred |-> <<>>], bare |-> TRUE]
Arrowjclcod4f_4(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_2, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Argumentsjclcod4f_5(s, ctx) ==
  LET a1 == Arrowjclcod4f_4(s, ctx, EmptyStr) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units1052 == StringUnits("label")
Units1053 == StringUnits("split")
Memberjclcod4f_6(s, ctx) ==
  LET r == LocalValue(s, 1, Units1052) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units1053), TRUE, Empty))
Units1054 == <<4588, 55407, 3, 40>>
Units1055 == StringUnits("label.split")
Calljclcod4f_7(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_6(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units1054, Val(c).f, Val(c).this, Ok(c.s, <<Str(<<>>)>>), Units1055)
Memberjclcod4f_8(s, ctx) ==
  LET r == GetValueThen(Calljclcod4f_7(s, ctx)) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(<<109, 97, 112>>), TRUE, Empty))
Units1056 == <<4588, 55407, 3, 50>>
Calljclcod4f_9(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_8(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallArgumentsAt(Units1056, Val(c).f, Val(c).this, Argumentsjclcod4f_5(c.s, ctx))
Units1057 == StringUnits("join")
Memberjclcod4f_10(s, ctx) ==
  LET r == GetValueThen(Calljclcod4f_9(s, ctx)) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units1057), TRUE, Empty))
Units1058 == <<4588, 55407, 3, 88>>
Calljclcod4f_11(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_10(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallArgumentsAt(Units1058, Val(c).f, Val(c).this, Ok(c.s, <<Str(<<44>>)>>))
Bodyjclcod4f_1(s, f, ctx, args) ==
  LET bodyCtx == [ctx EXCEPT !.var = ctx.lex] IN
  LET e == GetValueThen(Calljclcod4f_11(s, bodyCtx)) IN IF IsAbrupt(e) THEN e ELSE Abrupt(e.s, Completion("return", Val(e), Empty))
CodeRecordjclcod4f_1 == [id |-> CodeBasejclcod4f + 1, strict |-> TRUE, kind |-> "normal", length |-> 1, sourceText |-> <<300734575, 1, 82>>, naming |-> [naming |-> "static", sfi |-> Units1039, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_12(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_1, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_13(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units1039, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_12(l1.s, ctx, Str(Units1039))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Declarejclcod4f_14(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units1040, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, False)) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Declarejclcod4f_15(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units1041, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, Str(<<>>))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Declarejclcod4f_16(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units1042, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, Str(<<>>))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Assignjclcod4f_17(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units1040, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Ok(t.s, True))
Units1059 == StringUnits("pt")
MemberValuejclcod4f_18(s, ctx, pos) ==
  LET r == IdentifierValue(s, ctx.lex, Units1059, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE PropertyValue(r.s, Val(r), Str(Units1038), pos)
Units1060 == <<4588, 55407, 11, 15>>
MemberValuejclcod4f_19(s, ctx, pos) ==
  LET r == MemberValuejclcod4f_18(s, ctx, Units1060) IN IF IsAbrupt(r) THEN r ELSE PropertyValue(r.s, Val(r), Str(Units630), pos)
Units1061 == <<4588, 55407, 11, 19>>
MemberValuejclcod4f_20(s, ctx, pos) ==
  LET r == MemberValuejclcod4f_19(s, ctx, Units1061) IN IF IsAbrupt(r) THEN r ELSE PropertyValue(r.s, Val(r), Str(Units451), pos)
Units1062 == <<4588, 55407, 11, 25>>
MemberValuejclcod4f_21(s, ctx, pos) ==
  LET r == MemberValuejclcod4f_20(s, ctx, Units1062) IN IF IsAbrupt(r) THEN r ELSE PropertyValue(r.s, Val(r), Str(Units512), pos)
Units1063 == <<4588, 55407, 11, 30>>
MemberValuejclcod4f_22(s, ctx, pos) ==
  LET r == MemberValuejclcod4f_21(s, ctx, Units1063) IN IF IsAbrupt(r) THEN r ELSE PropertyValue(r.s, Val(r), Str(Units486), pos)
Units1064 == <<4588, 55407, 11, 37>>
Assignjclcod4f_23(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units1041, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), MemberValuejclcod4f_22(t.s, ctx, Units1064))
Units1065 == StringUnits("Maio")
Assignjclcod4f_24(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units1042, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Ok(t.s, Str(Units1065)))
Statementsjclcod4f_25(s, ctx) ==
  LET q1 == StatementResult(Assignjclcod4f_17(s, ctx), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  LET q2 == StatementResult(Assignjclcod4f_23(q1.s, ctx), Val(q1)) IN IF IsAbrupt(q2) THEN q2 ELSE
  StatementResult(Assignjclcod4f_24(q2.s, ctx), Val(q2))
CodeRecordjclcod4f_3 == [id |-> CodeBasejclcod4f + 3, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 83, 169>>, naming |-> [naming |-> "static", sfi |-> Units1043, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_26(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_3, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_27(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units1043, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_26(l1.s, ctx, Str(Units1043))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Units1066 == <<4588, 55407, 17, 15>>
MemberValuejclcod4f_30(s, ctx, pos) ==
  LET r == MemberValuejclcod4f_18(s, ctx, Units1066) IN IF IsAbrupt(r) THEN r ELSE PropertyValue(r.s, Val(r), Str(Units630), pos)
Units1067 == <<4588, 55407, 17, 19>>
MemberValuejclcod4f_31(s, ctx, pos) ==
  LET r == MemberValuejclcod4f_30(s, ctx, Units1067) IN IF IsAbrupt(r) THEN r ELSE PropertyValue(r.s, Val(r), Str(Units451), pos)
Units1068 == <<4588, 55407, 17, 25>>
MemberValuejclcod4f_32(s, ctx, pos) ==
  LET r == MemberValuejclcod4f_31(s, ctx, Units1068) IN IF IsAbrupt(r) THEN r ELSE PropertyValue(r.s, Val(r), Str(Units488), pos)
Units1069 == <<4588, 55407, 17, 30>>
Assignjclcod4f_33(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units1041, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), MemberValuejclcod4f_32(t.s, ctx, Units1069))
Statementsjclcod4f_35(s, ctx) ==
  LET q1 == StatementResult(Assignjclcod4f_17(s, ctx), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  LET q2 == StatementResult(Assignjclcod4f_33(q1.s, ctx), Val(q1)) IN IF IsAbrupt(q2) THEN q2 ELSE
  StatementResult(Assignjclcod4f_24(q2.s, ctx), Val(q2))
CodeRecordjclcod4f_4 == [id |-> CodeBasejclcod4f + 4, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 170, 249>>, naming |-> [naming |-> "static", sfi |-> Units1044, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_36(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_4, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_37(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units1044, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_36(l1.s, ctx, Str(Units1044))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Units1070 == <<4588, 55407, 23, 21>>
MemberValuejclcod4f_40(s, ctx, pos) ==
  LET r == MemberValuejclcod4f_18(s, ctx, Units1070) IN IF IsAbrupt(r) THEN r ELSE PropertyValue(r.s, Val(r), Str(Units630), pos)
Units1071 == <<4588, 55407, 23, 25>>
MemberValuejclcod4f_41(s, ctx, pos) ==
  LET r == MemberValuejclcod4f_40(s, ctx, Units1071) IN IF IsAbrupt(r) THEN r ELSE PropertyValue(r.s, Val(r), Str(Units451), pos)
Units1072 == <<4588, 55407, 23, 31>>
MemberValuejclcod4f_42(s, ctx, pos) ==
  LET r == MemberValuejclcod4f_41(s, ctx, Units1072) IN IF IsAbrupt(r) THEN r ELSE PropertyValue(r.s, Val(r), Str(Units512), pos)
Units1073 == <<4588, 55407, 23, 36>>
MemberValuejclcod4f_43(s, ctx, pos) ==
  LET r == MemberValuejclcod4f_42(s, ctx, Units1073) IN IF IsAbrupt(r) THEN r ELSE PropertyValue(r.s, Val(r), Str(Units482), pos)
Units1074 == <<4588, 55407, 23, 43>>
Argumentsjclcod4f_44(s, ctx) ==
  LET a1 == MemberValuejclcod4f_43(s, ctx, Units1074) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units1075 == <<4588, 55407, 23, 12>>
Calljclcod4f_45(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units1039, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units1075, Val(c), Undefined, Argumentsjclcod4f_44(c.s, ctx), Units1039)
Assignjclcod4f_46(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units1041, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), GetValueThen(Calljclcod4f_45(t.s, ctx)))
Units1076 == <<4588, 55407, 24, 14>>
Units1077 == <<77, 97, 114, 231, 111>>
Calljclcod4f_47(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units1039, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units1076, Val(c), Undefined, Ok(c.s, <<Str(Units1077)>>), Units1039)
Assignjclcod4f_48(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units1042, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), GetValueThen(Calljclcod4f_47(t.s, ctx)))
Statementsjclcod4f_49(s, ctx) ==
  LET q1 == StatementResult(Assignjclcod4f_17(s, ctx), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  LET q2 == StatementResult(Assignjclcod4f_46(q1.s, ctx), Val(q1)) IN IF IsAbrupt(q2) THEN q2 ELSE
  StatementResult(Assignjclcod4f_48(q2.s, ctx), Val(q2))
CodeRecordjclcod4f_5 == [id |-> CodeBasejclcod4f + 5, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 250, 351>>, naming |-> [naming |-> "static", sfi |-> Units1045, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_50(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_5, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_51(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units1045, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_50(l1.s, ctx, Str(Units1045))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Units1078 == <<4588, 55407, 29, 15>>
MemberValuejclcod4f_54(s, ctx, pos) ==
  LET r == MemberValuejclcod4f_18(s, ctx, Units1078) IN IF IsAbrupt(r) THEN r ELSE PropertyValue(r.s, Val(r), Str(Units630), pos)
Units1079 == <<4588, 55407, 29, 19>>
MemberValuejclcod4f_55(s, ctx, pos) ==
  LET r == MemberValuejclcod4f_54(s, ctx, Units1079) IN IF IsAbrupt(r) THEN r ELSE PropertyValue(r.s, Val(r), Str(Units451), pos)
Units1080 == <<4588, 55407, 29, 25>>
MemberValuejclcod4f_56(s, ctx, pos) ==
  LET r == MemberValuejclcod4f_55(s, ctx, Units1080) IN IF IsAbrupt(r) THEN r ELSE PropertyValue(r.s, Val(r), Str(Units512), pos)
Units1081 == <<4588, 55407, 29, 30>>
MemberValuejclcod4f_57(s, ctx, pos) ==
  LET r == MemberValuejclcod4f_56(s, ctx, Units1081) IN IF IsAbrupt(r) THEN r ELSE PropertyValue(r.s, Val(r), Str(Units488), pos)
Units1082 == <<4588, 55407, 29, 37>>
Assignjclcod4f_58(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units1041, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), MemberValuejclcod4f_57(t.s, ctx, Units1082))
Assignjclcod4f_59(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units1042, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Ok(t.s, Str(Units489)))
Statementsjclcod4f_60(s, ctx) ==
  LET q1 == StatementResult(Assignjclcod4f_17(s, ctx), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  LET q2 == StatementResult(Assignjclcod4f_58(q1.s, ctx), Val(q1)) IN IF IsAbrupt(q2) THEN q2 ELSE
  StatementResult(Assignjclcod4f_59(q2.s, ctx), Val(q2))
CodeRecordjclcod4f_6 == [id |-> CodeBasejclcod4f + 6, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 352, 439>>, naming |-> [naming |-> "static", sfi |-> Units1046, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_61(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_6, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_62(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units1046, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_61(l1.s, ctx, Str(Units1046))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Unaryjclcod4f_63(s, ctx) ==
  UnaryThen("!", IdentifierValue(s, ctx.lex, Units1040, TRUE, <<>>))
Binaryjclcod4f_64(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units1041, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE EqualityRightThen(Val(r), "===", IdentifierValue(r.s, ctx.lex, Units1042, TRUE, <<>>))
Logicaljclcod4f_65(s, ctx) ==
  LET r == Unaryjclcod4f_63(s, ctx) IN IF IsAbrupt(r) THEN r ELSE IF ToBooleanValue(Val(r)) THEN r ELSE Binaryjclcod4f_64(r.s, ctx)
CodeRecordjclcod4f_7 == [id |-> CodeBasejclcod4f + 7, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 440, 475>>, naming |-> [naming |-> "static", sfi |-> Units1047, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_66(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_7, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_67(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units1047, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_66(l1.s, ctx, Str(Units1047))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Codejclcod4f_1(s, f, ctx, args) ==
  LET r == Bodyjclcod4f_1([s EXCEPT !.frame = <<Arg(args, 1)>>], f, ctx, args) IN [r EXCEPT !.s.frame = s.frame]
Codejclcod4f_2(s, f, ctx, args) ==
  LET r == Bodyjclcod4f_2([s EXCEPT !.frame = <<Arg(args, 1)>>], f, ctx, args) IN [r EXCEPT !.s.frame = s.frame]
Codejclcod4f_3(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  Statementsjclcod4f_25(i.s, i.ctx)
Codejclcod4f_4(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  Statementsjclcod4f_35(i.s, i.ctx)
Codejclcod4f_5(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  Statementsjclcod4f_49(i.s, i.ctx)
Codejclcod4f_6(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  Statementsjclcod4f_60(i.s, i.ctx)
Codejclcod4f_7(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  LET e == Logicaljclcod4f_65(i.s, i.ctx) IN IF IsAbrupt(e) THEN e ELSE Abrupt(e.s, Completion("return", Val(e), Empty))
VARIABLE heap
vars == <<heap>>
Step1(a) ==
  LET s == StepStart(a[1])
      converted == [s |-> s, args |-> <<>>]
  IN FaultActionOf(s, <<109, 97, 121, 67, 101, 108, 108>>, converted, {})
mayCell == heap' \in ApplyTo(Step1, <<heap>>)
Step2(a) ==
  LET s == StepStart(a[1])
      converted == [s |-> s, args |-> <<>>]
  IN FaultActionOf(s, <<109, 97, 121, 72, 101, 97, 100, 105, 110, 103>>, converted, {})
mayHeading == heap' \in ApplyTo(Step2, <<heap>>)
Step3(a) ==
  LET s == StepStart(a[1])
      converted == [s |-> s, args |-> <<>>]
  IN FaultActionOf(s, <<109, 97, 114, 99, 104, 67, 101, 108, 108>>, converted, {})
marchCell == heap' \in ApplyTo(Step3, <<heap>>)
Step4(a) ==
  LET s == StepStart(a[1])
      converted == [s |-> s, args |-> <<>>]
  IN FaultActionOf(s, <<106, 117, 110, 101, 67, 101, 108, 108>>, converted, {})
juneCell == heap' \in ApplyTo(Step4, <<heap>>)
Check5(a) ==
  LET converted == [s |-> StepStart(a[1]), args |-> <<>>]
  IN HoldsOf(converted.s, <<109, 111, 110, 116, 104, 78, 97, 109, 101, 115, 77, 97, 116, 99, 104>>, converted.args)
monthNamesMatch == ApplyTo(Check5, <<heap>>)
InitialSet == ApplyTo(InitialStates, InitialState)
Init == heap \in InitialSet
Next == \/ mayCell
        \/ mayHeading
        \/ marchCell
        \/ juneCell
Spec == /\ Init
        /\ [][Next]_vars
====