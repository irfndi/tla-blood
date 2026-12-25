---- MODULE ProgramCode ----
EXTENDS ESRuntime, ESCanonical
CodeBasejclcod4f == 110
Units32 == StringUnits("color")
Units31 == StringUnits("blue")
Units415 == StringUnits("grey")
Units10 == StringUnits("alpha")
Units607 == <<1>>
Units655 == StringUnits("toAlpha")
Units829 == StringUnits("hexa")
Units1034 == StringUnits("tested")
Units1035 == StringUnits("result")
Units1036 == StringUnits("expected")
Units1037 == StringUnits("checkGreyOverBlack")
Units1038 == StringUnits("checkBlueOverWhite")
Units1039 == StringUnits("setGreyOpacity")
Units1040 == StringUnits("turnsBlackIntoAlpha")
Declarejclcod4f_2(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units1034, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, False)) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Declarejclcod4f_3(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units1035, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, Str(<<>>))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Declarejclcod4f_4(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units1036, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, Str(<<>>))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Assignjclcod4f_5(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units1034, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Ok(t.s, True))
Units1041 == <<4588, 55407, 10, 39>>
Units1042 == StringUnits("#000000")
Calljclcod4f_6(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units32, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units1041, Val(c), Undefined, Ok(c.s, <<Str(Units1042)>>), Units32)
Argumentsjclcod4f_7(s, ctx) ==
  LET a1 == GetValueThen(Calljclcod4f_6(s, ctx)) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units1043 == <<4588, 55407, 10, 14>>
Units1044 == StringUnits("#808080")
Calljclcod4f_8(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units32, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units1043, Val(c), Undefined, Ok(c.s, <<Str(Units1044)>>), Units32)
Memberjclcod4f_9(s, ctx) ==
  LET r == GetValueThen(Calljclcod4f_8(s, ctx)) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units655), TRUE, Empty))
Units1045 == <<4588, 55407, 10, 31>>
Calljclcod4f_10(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_9(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallArgumentsAt(Units1045, Val(c).f, Val(c).this, Argumentsjclcod4f_7(c.s, ctx))
Memberjclcod4f_11(s, ctx) ==
  LET r == GetValueThen(Calljclcod4f_10(s, ctx)) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units829), TRUE, Empty))
Units1046 == <<4588, 55407, 10, 57>>
Calljclcod4f_12(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_11(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallArgumentsAt(Units1046, Val(c).f, Val(c).this, Ok(c.s, <<>>))
Assignjclcod4f_13(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units1035, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), GetValueThen(Calljclcod4f_12(t.s, ctx)))
Statementsjclcod4f_14(s, ctx) ==
  StatementResult(Assignjclcod4f_13(s, ctx), Empty)
Units1047 == StringUnits("error")
Units1048 == StringUnits("TypeError")
Binaryjclcod4f_15(s, ctx) ==
  LET r == LocalValue(s, 1, Units1047) IN IF IsAbrupt(r) THEN r ELSE RelationalRightThen(Val(r), "instanceof", IdentifierValue(r.s, ctx.lex, Units1048, TRUE, <<>>))
Unaryjclcod4f_16(s, ctx) ==
  UnaryThen("!", Binaryjclcod4f_15(s, ctx))
Ifjclcod4f_17(s, ctx) ==
  LET r == Unaryjclcod4f_16(s, ctx) IN IF IsAbrupt(r) THEN r ELSE IF ToBooleanValue(Val(r)) THEN UpdateEmptyThen(Undefined, ThrowAtThen(<<300734575, 1>>, LocalValue(r.s, 1, Units1047))) ELSE Ok(r.s, Undefined)
Assignjclcod4f_18(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units1035, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Ok(t.s, Str(Units1048)))
Statementsjclcod4f_19(s, ctx) ==
  LET q1 == StatementResult(Ifjclcod4f_17(s, ctx), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  StatementResult(Assignjclcod4f_18(q1.s, ctx), Val(q1))
Tryjclcod4f_20(s, ctx) ==
  LET r == Statementsjclcod4f_14(s, ctx) IN
  LET c == IF r.c.type = "throw" THEN IF IsExiting(r.s) THEN r ELSE Statementsjclcod4f_19(LocalInitialize(r.s, 1, r.c.value).s, ctx) ELSE r IN
  UpdateEmptyThen(Undefined, c)
Units1049 == StringUnits("#ffffff80")
Assignjclcod4f_21(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units1036, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Ok(t.s, Str(Units1049)))
Statementsjclcod4f_22(s, ctx) ==
  LET q1 == StatementResult(Assignjclcod4f_5(s, ctx), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  LET q2 == StatementResult(Tryjclcod4f_20(q1.s, ctx), Val(q1)) IN IF IsAbrupt(q2) THEN q2 ELSE
  StatementResult(Assignjclcod4f_21(q2.s, ctx), Val(q2))
Bodyjclcod4f_1(s, f, ctx, args) ==
  LET bodyCtx == [ctx EXCEPT !.var = ctx.lex] IN
  Statementsjclcod4f_22(s, bodyCtx)
CodeRecordjclcod4f_1 == [id |-> CodeBasejclcod4f + 1, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 1, 226>>, naming |-> [naming |-> "static", sfi |-> Units1037, inferred |-> Empty], bare |-> TRUE]
Arrowjclcod4f_23(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_1, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_24(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units1037, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_23(l1.s, ctx, Str(Units1037))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Units1050 == <<4588, 55407, 20, 16>>
Units1051 == StringUnits("#7f7fff")
Calljclcod4f_26(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units32, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units1050, Val(c), Undefined, Ok(c.s, <<Str(Units1051)>>), Units32)
Memberjclcod4f_27(s, ctx) ==
  LET r == GetValueThen(Calljclcod4f_26(s, ctx)) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units10), TRUE, Empty))
Units1052 == <<4588, 55407, 20, 33>>
Calljclcod4f_28(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_27(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallArgumentsAt(Units1052, Val(c).f, Val(c).this, Ok(c.s, <<Num([k |-> "fin", neg |-> FALSE, i |-> 0, m |-> Units607, e |-> -1])>>))
Declarejclcod4f_29(s, ctx) ==
  LET l1 == Ok(s, LocalReference(1, TRUE, Units31, TRUE)) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), GetValueThen(Calljclcod4f_28(l1.s, ctx))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Units1053 == <<4588, 55407, 22, 27>>
Units1054 == StringUnits("#ffffff")
Calljclcod4f_30(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units32, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units1053, Val(c), Undefined, Ok(c.s, <<Str(Units1054)>>), Units32)
Argumentsjclcod4f_31(s, ctx) ==
  LET a1 == GetValueThen(Calljclcod4f_30(s, ctx)) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Memberjclcod4f_32(s, ctx) ==
  LET r == LocalValue(s, 1, Units31) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units655), TRUE, Empty))
Units1055 == <<4588, 55407, 22, 19>>
Units1056 == StringUnits("blue.toAlpha")
Calljclcod4f_33(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_32(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units1055, Val(c).f, Val(c).this, Argumentsjclcod4f_31(c.s, ctx), Units1056)
Memberjclcod4f_34(s, ctx) ==
  LET r == GetValueThen(Calljclcod4f_33(s, ctx)) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units829), TRUE, Empty))
Units1057 == <<4588, 55407, 22, 45>>
Calljclcod4f_35(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_34(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallArgumentsAt(Units1057, Val(c).f, Val(c).this, Ok(c.s, <<>>))
Units1058 == StringUnits(" / ")
Binaryjclcod4f_36(s, ctx) ==
  LET r == GetValueThen(Calljclcod4f_35(s, ctx)) IN IF IsAbrupt(r) THEN r ELSE BinaryRightThen(Val(r), "+", Ok(r.s, Str(Units1058)))
Memberjclcod4f_37(s, ctx) ==
  LET r == LocalValue(s, 1, Units31) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units829), TRUE, Empty))
Units1059 == <<4588, 55407, 22, 67>>
Units1060 == StringUnits("blue.hexa")
Calljclcod4f_38(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_37(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units1059, Val(c).f, Val(c).this, Ok(c.s, <<>>), Units1060)
Binaryjclcod4f_39(s, ctx) ==
  LET r == Binaryjclcod4f_36(s, ctx) IN IF IsAbrupt(r) THEN r ELSE BinaryRightThen(Val(r), "+", GetValueThen(Calljclcod4f_38(r.s, ctx)))
Assignjclcod4f_40(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units1035, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Binaryjclcod4f_39(t.s, ctx))
Statementsjclcod4f_41(s, ctx) ==
  StatementResult(Assignjclcod4f_40(s, ctx), Empty)
Binaryjclcod4f_42(s, ctx) ==
  LET r == LocalValue(s, 2, Units1047) IN IF IsAbrupt(r) THEN r ELSE RelationalRightThen(Val(r), "instanceof", IdentifierValue(r.s, ctx.lex, Units1048, TRUE, <<>>))
Unaryjclcod4f_43(s, ctx) ==
  UnaryThen("!", Binaryjclcod4f_42(s, ctx))
Ifjclcod4f_44(s, ctx) ==
  LET r == Unaryjclcod4f_43(s, ctx) IN IF IsAbrupt(r) THEN r ELSE IF ToBooleanValue(Val(r)) THEN UpdateEmptyThen(Undefined, ThrowAtThen(<<300734575, 2>>, LocalValue(r.s, 2, Units1047))) ELSE Ok(r.s, Undefined)
Statementsjclcod4f_46(s, ctx) ==
  LET q1 == StatementResult(Ifjclcod4f_44(s, ctx), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  StatementResult(Assignjclcod4f_18(q1.s, ctx), Val(q1))
Tryjclcod4f_47(s, ctx) ==
  LET r == Statementsjclcod4f_41(s, ctx) IN
  LET c == IF r.c.type = "throw" THEN IF IsExiting(r.s) THEN r ELSE Statementsjclcod4f_46(LocalInitialize(r.s, 2, r.c.value).s, ctx) ELSE r IN
  UpdateEmptyThen(Undefined, c)
Units1061 == StringUnits("#0000ff40 / #7f7fff80")
Assignjclcod4f_48(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units1036, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Ok(t.s, Str(Units1061)))
Statementsjclcod4f_49(s, ctx) ==
  LET q1 == StatementResult(Assignjclcod4f_5(s, ctx), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  LET q2 == StatementResult(Declarejclcod4f_29(q1.s, ctx), Val(q1)) IN IF IsAbrupt(q2) THEN q2 ELSE
  LET q3 == StatementResult(Tryjclcod4f_47(q2.s, ctx), Val(q2)) IN IF IsAbrupt(q3) THEN q3 ELSE
  StatementResult(Assignjclcod4f_48(q3.s, ctx), Val(q3))
Bodyjclcod4f_2(s, f, ctx, args) ==
  LET bodyCtx == [ctx EXCEPT !.var = ctx.lex] IN
  Statementsjclcod4f_49(s, bodyCtx)
CodeRecordjclcod4f_2 == [id |-> CodeBasejclcod4f + 2, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 227, 518>>, naming |-> [naming |-> "static", sfi |-> Units1038, inferred |-> Empty], bare |-> TRUE]
Arrowjclcod4f_50(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_2, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_51(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units1038, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_50(l1.s, ctx, Str(Units1038))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Units1062 == <<4588, 55407, 32, 16>>
Calljclcod4f_53(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units32, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units1062, Val(c), Undefined, Ok(c.s, <<Str(Units1044)>>), Units32)
Declarejclcod4f_54(s, ctx) ==
  LET l1 == Ok(s, LocalReference(1, TRUE, Units415, TRUE)) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), GetValueThen(Calljclcod4f_53(l1.s, ctx))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Memberjclcod4f_55(s, ctx) ==
  LET r == LocalValue(s, 1, Units415) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units10), TRUE, Empty))
Units1063 == <<4588, 55407, 33, 17>>
Units1064 == StringUnits("grey.alpha")
Calljclcod4f_56(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_55(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units1063, Val(c).f, Val(c).this, Ok(c.s, <<Num([k |-> "fin", neg |-> FALSE, i |-> 0, m |-> Units607, e |-> -1])>>), Units1064)
Memberjclcod4f_57(s, ctx) ==
  LET r == GetValueThen(Calljclcod4f_56(s, ctx)) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units829), TRUE, Empty))
Units1065 == <<4588, 55407, 33, 28>>
Calljclcod4f_58(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_57(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallArgumentsAt(Units1065, Val(c).f, Val(c).this, Ok(c.s, <<>>))
Binaryjclcod4f_59(s, ctx) ==
  LET r == GetValueThen(Calljclcod4f_58(s, ctx)) IN IF IsAbrupt(r) THEN r ELSE BinaryRightThen(Val(r), "+", Ok(r.s, Str(Units1058)))
Memberjclcod4f_60(s, ctx) ==
  LET r == LocalValue(s, 1, Units415) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units829), TRUE, Empty))
Units1066 == <<4588, 55407, 33, 50>>
Units1067 == StringUnits("grey.hexa")
Calljclcod4f_61(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_60(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units1066, Val(c).f, Val(c).this, Ok(c.s, <<>>), Units1067)
Binaryjclcod4f_62(s, ctx) ==
  LET r == Binaryjclcod4f_59(s, ctx) IN IF IsAbrupt(r) THEN r ELSE BinaryRightThen(Val(r), "+", GetValueThen(Calljclcod4f_61(r.s, ctx)))
Assignjclcod4f_63(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units1035, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Binaryjclcod4f_62(t.s, ctx))
Units1068 == StringUnits("#80808080 / #808080ff")
Assignjclcod4f_64(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units1036, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Ok(t.s, Str(Units1068)))
Statementsjclcod4f_65(s, ctx) ==
  LET q1 == StatementResult(Assignjclcod4f_5(s, ctx), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  LET q2 == StatementResult(Declarejclcod4f_54(q1.s, ctx), Val(q1)) IN IF IsAbrupt(q2) THEN q2 ELSE
  LET q3 == StatementResult(Assignjclcod4f_63(q2.s, ctx), Val(q2)) IN IF IsAbrupt(q3) THEN q3 ELSE
  StatementResult(Assignjclcod4f_64(q3.s, ctx), Val(q3))
Bodyjclcod4f_3(s, f, ctx, args) ==
  LET bodyCtx == [ctx EXCEPT !.var = ctx.lex] IN
  Statementsjclcod4f_65(s, bodyCtx)
CodeRecordjclcod4f_3 == [id |-> CodeBasejclcod4f + 3, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 519, 672>>, naming |-> [naming |-> "static", sfi |-> Units1039, inferred |-> Empty], bare |-> TRUE]
Arrowjclcod4f_66(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_3, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_67(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units1039, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_66(l1.s, ctx, Str(Units1039))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Unaryjclcod4f_68(s, ctx) ==
  UnaryThen("!", IdentifierValue(s, ctx.lex, Units1034, TRUE, <<>>))
Binaryjclcod4f_69(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units1035, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE EqualityRightThen(Val(r), "===", IdentifierValue(r.s, ctx.lex, Units1036, TRUE, <<>>))
Logicaljclcod4f_70(s, ctx) ==
  LET r == Unaryjclcod4f_68(s, ctx) IN IF IsAbrupt(r) THEN r ELSE IF ToBooleanValue(Val(r)) THEN r ELSE Binaryjclcod4f_69(r.s, ctx)
CodeRecordjclcod4f_4 == [id |-> CodeBasejclcod4f + 4, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 673, 708>>, naming |-> [naming |-> "static", sfi |-> Units1040, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_71(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_4, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_72(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units1040, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_71(l1.s, ctx, Str(Units1040))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Codejclcod4f_1(s, f, ctx, args) ==
  LET r == Bodyjclcod4f_1([s EXCEPT !.frame = <<Empty>>], f, ctx, args) IN [r EXCEPT !.s.frame = s.frame]
Codejclcod4f_2(s, f, ctx, args) ==
  LET r == Bodyjclcod4f_2([s EXCEPT !.frame = <<Empty, Empty>>], f, ctx, args) IN [r EXCEPT !.s.frame = s.frame]
Codejclcod4f_3(s, f, ctx, args) ==
  LET r == Bodyjclcod4f_3([s EXCEPT !.frame = <<Empty>>], f, ctx, args) IN [r EXCEPT !.s.frame = s.frame]
Codejclcod4f_4(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  LET e == Logicaljclcod4f_70(i.s, i.ctx) IN IF IsAbrupt(e) THEN e ELSE Abrupt(e.s, Completion("return", Val(e), Empty))
VARIABLE heap
vars == <<heap>>
Step1(a) ==
  LET s == StepStart(a[1])
      converted == [s |-> s, args |-> <<>>]
  IN FaultActionOf(s, <<99, 104, 101, 99, 107, 71, 114, 101, 121, 79, 118, 101, 114, 66, 108, 97, 99, 107>>, converted, {}, a, "checkGreyOverBlack throws: ", ", at model.ts:7")
checkGreyOverBlack == heap' \in ApplyTo(Step1, <<heap>>)
Step2(a) ==
  LET s == StepStart(a[1])
      converted == [s |-> s, args |-> <<>>]
  IN FaultActionOf(s, <<99, 104, 101, 99, 107, 66, 108, 117, 101, 79, 118, 101, 114, 87, 104, 105, 116, 101>>, converted, {}, a, "checkBlueOverWhite throws: ", ", at model.ts:18")
checkBlueOverWhite == heap' \in ApplyTo(Step2, <<heap>>)
Step3(a) ==
  LET s == StepStart(a[1])
      converted == [s |-> s, args |-> <<>>]
  IN FaultActionOf(s, <<115, 101, 116, 71, 114, 101, 121, 79, 112, 97, 99, 105, 116, 121>>, converted, {}, a, "setGreyOpacity throws: ", ", at model.ts:30")
setGreyOpacity == heap' \in ApplyTo(Step3, <<heap>>)
Check4(a) ==
  LET converted == [s |-> StepStart(a[1]), args |-> <<>>]
  IN HoldsOf(converted.s, <<116, 117, 114, 110, 115, 66, 108, 97, 99, 107, 73, 110, 116, 111, 65, 108, 112, 104, 97>>, converted.args)
turnsBlackIntoAlpha == ApplyTo(Check4, <<heap>>)
InitialSet == ApplyTo(InitialStates, InitialState)
Init == heap \in InitialSet
Next == \/ checkGreyOverBlack
        \/ checkBlueOverWhite
        \/ setGreyOpacity
Spec == /\ Init
        /\ [][Next]_vars
====