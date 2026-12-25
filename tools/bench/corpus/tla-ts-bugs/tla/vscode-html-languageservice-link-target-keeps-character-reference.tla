---- MODULE ProgramCode ----
EXTENDS ESRuntime, ESCanonical
CodeBasejclcod4f == 963
Units8 == StringUnits("TextDocument")
Objectnqq2vdeq_177(s, ctx) ==
  LET o == OrdinaryObjectCreate(s, Intrinsic(s, "ObjectPrototype")) IN
  Ok(o.s, Val(o))
Units113 == StringUnits("create")
Units864 == StringUnits("html")
Units1179 == StringUnits("target")
Units1362 == StringUnits("document")
Units1408 == StringUnits("slice")
Units3579 == StringUnits("context")
Units5405 == StringUnits("/")
Units6816 == StringUnits("lastIndexOf")
Units2063 == StringUnits("base")
Units7367 == StringUnits("resolveReference")
Units7412 == StringUnits("HTMLDocumentLinks")
Units7473 == StringUnits("findDocumentLinks")
Units3809 == StringUnits("HTMLDataManager")
Units7476 == StringUnits("escaped")
Units7477 == StringUnits("plain")
Units7478 == StringUnits("didCheckEscapedAmpersand")
Units7479 == StringUnits("didCheckPlainLink")
Units7480 == StringUnits("service")
Units7481 == StringUnits("getFirstTarget")
Units7482 == StringUnits("checkEscapedAmpersand")
Units7483 == StringUnits("checkPlainLink")
Units7484 == StringUnits("linkTargetIsDecoded")
Declarejclcod4f_2(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units7476, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, Str(<<>>))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Declarejclcod4f_3(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units7477, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, Str(<<>>))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Declarejclcod4f_4(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units7478, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, False)) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Declarejclcod4f_5(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units7479, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, False)) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Units7485 == StringUnits("links")
MemberValuejclcod4f_6(s, ctx, pos) ==
  LET r == IdentifierValue(s, ctx.lex, Units7485, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE PropertyValue(r.s, Val(r), Str(Units7412), pos)
Units7486 == StringUnits("facts")
MemberValuejclcod4f_7(s, ctx, pos) ==
  LET r == IdentifierValue(s, ctx.lex, Units7486, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE PropertyValue(r.s, Val(r), Str(Units3809), pos)
Argumentsjclcod4f_9(s, ctx) ==
  LET a1 == Objectnqq2vdeq_177(s, ctx) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units7487 == <<4588, 55407, 10, 55>>
Units7488 == <<4588, 55407, 10, 45>>
Units7489 == StringUnits("facts.HTMLDataManager")
Newjclcod4f_10(s, ctx) ==
  LET r == MemberValuejclcod4f_7(s, ctx, Units7487) IN IF IsAbrupt(r) THEN r ELSE NewNamedAt(Units7488, Val(r), Argumentsjclcod4f_9(r.s, ctx), Units7489)
Argumentsjclcod4f_11(s, ctx) ==
  LET a1 == Newjclcod4f_10(s, ctx) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units7490 == <<4588, 55407, 10, 27>>
Units7491 == <<4588, 55407, 10, 17>>
Units7492 == StringUnits("links.HTMLDocumentLinks")
Newjclcod4f_12(s, ctx) ==
  LET r == MemberValuejclcod4f_6(s, ctx, Units7490) IN IF IsAbrupt(r) THEN r ELSE NewNamedAt(Units7491, Val(r), Argumentsjclcod4f_11(r.s, ctx), Units7492)
Declarejclcod4f_13(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units7480, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Newjclcod4f_12(l1.s, ctx)) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Memberjclcod4f_14(s, ctx) ==
  LET r == LocalValue(s, 2, Units2063) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units6816), TRUE, Empty))
Units7493 == <<4588, 55407, 11, 93>>
Units7494 == StringUnits("base.lastIndexOf")
Calljclcod4f_15(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_14(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units7493, Val(c).f, Val(c).this, Ok(c.s, <<Str(Units5405)>>), Units7494)
Binaryjclcod4f_16(s, ctx) ==
  LET r == GetValueThen(Calljclcod4f_15(s, ctx)) IN IF IsAbrupt(r) THEN r ELSE BinaryRightThen(Val(r), "+", Ok(r.s, Num([k |-> "int", neg |-> FALSE, i |-> 1, m |-> <<>>, e |-> 0])))
Argumentsjclcod4f_17(s, ctx) ==
  LET a2 == Binaryjclcod4f_16(s, ctx) IN IF IsAbrupt(a2) THEN a2 ELSE
  Ok(a2.s, <<Num([k |-> "int", neg |-> FALSE, i |-> 0, m |-> <<>>, e |-> 0]), Val(a2)>>)
Memberjclcod4f_18(s, ctx) ==
  LET r == LocalValue(s, 2, Units2063) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units1408), TRUE, Empty))
Units7495 == <<4588, 55407, 11, 79>>
Units7496 == StringUnits("base.slice")
Calljclcod4f_19(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_18(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units7495, Val(c).f, Val(c).this, Argumentsjclcod4f_17(c.s, ctx), Units7496)
Units7497 == StringUnits("reference")
Binaryjclcod4f_20(s, ctx) ==
  LET r == GetValueThen(Calljclcod4f_19(s, ctx)) IN IF IsAbrupt(r) THEN r ELSE BinaryRightThen(Val(r), "+", LocalValue(r.s, 1, Units7497))
Bodyjclcod4f_1(s, f, ctx, args) ==
  LET bodyCtx == [ctx EXCEPT !.var = ctx.lex] IN
  LET e == Binaryjclcod4f_20(s, bodyCtx) IN IF IsAbrupt(e) THEN e ELSE Abrupt(e.s, Completion("return", Val(e), Empty))
CodeRecordjclcod4f_1 == [id |-> CodeBasejclcod4f + 1, strict |-> TRUE, kind |-> "normal", length |-> 2, sourceText |-> <<300734575, 1, 89>>, naming |-> [naming |-> "static", sfi |-> Units7367, inferred |-> Empty], bare |-> TRUE]
Arrowjclcod4f_21(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_1, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Objectjclcod4f_22(s, ctx) ==
  LET o == OrdinaryObjectCreate(s, Intrinsic(s, "ObjectPrototype")) IN
  LET p1 == CreateDataThen(Val(o), Str(Units7367), Arrowjclcod4f_21(o.s, ctx, Str(Units7367))) IN IF IsAbrupt(p1) THEN p1 ELSE
  Ok(p1.s, Val(o))
Declarejclcod4f_23(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units3579, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Objectjclcod4f_22(l1.s, ctx)) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Units7498 == StringUnits("file:///site/index.html")
Argumentsjclcod4f_24(s, ctx) ==
  LET a4 == LocalValue(s, 1, Units864) IN IF IsAbrupt(a4) THEN a4 ELSE
  Ok(a4.s, <<Str(Units7498), Str(Units864), Num([k |-> "int", neg |-> FALSE, i |-> 0, m |-> <<>>, e |-> 0]), Val(a4)>>)
Units7499 == StringUnits("types")
MemberValuejclcod4f_25(s, ctx, pos) ==
  LET r == IdentifierValue(s, ctx.lex, Units7499, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE PropertyValue(r.s, Val(r), Str(Units8), pos)
Units7500 == <<4588, 55407, 14, 26>>
Memberjclcod4f_26(s, ctx) ==
  LET r == MemberValuejclcod4f_25(s, ctx, Units7500) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units113), TRUE, Empty))
Units7501 == <<4588, 55407, 14, 39>>
Units7502 == StringUnits("types.TextDocument.create")
Calljclcod4f_27(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_26(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units7501, Val(c).f, Val(c).this, Argumentsjclcod4f_24(c.s, ctx), Units7502)
Declarejclcod4f_28(s, ctx) ==
  LET l1 == Ok(s, LocalReference(2, TRUE, Units1362, TRUE)) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), GetValueThen(Calljclcod4f_27(l1.s, ctx))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Argumentsjclcod4f_29(s, ctx) ==
  LET a1 == LocalValue(s, 2, Units1362) IN IF IsAbrupt(a1) THEN a1 ELSE
  LET a2 == IdentifierValue(a1.s, ctx.lex, Units3579, TRUE, <<>>) IN IF IsAbrupt(a2) THEN a2 ELSE
  Ok(a2.s, <<Val(a1), Val(a2)>>)
Memberjclcod4f_30(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units7480, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units7473), TRUE, Empty))
Units7503 == <<4588, 55407, 15, 18>>
Units7504 == StringUnits("service.findDocumentLinks")
Calljclcod4f_31(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_30(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units7503, Val(c).f, Val(c).this, Argumentsjclcod4f_29(c.s, ctx), Units7504)
Memberjclcod4f_32(s, ctx) ==
  LET r == GetValueThen(Calljclcod4f_31(s, ctx)) IN IF IsAbrupt(r) THEN r ELSE MemberKeyThen(Val(r), TRUE, Ok(r.s, Num([k |-> "int", neg |-> FALSE, i |-> 0, m |-> <<>>, e |-> 0])))
MemberValuejclcod4f_33(s, ctx, pos) ==
  LET r == GetValueThen(Memberjclcod4f_32(s, ctx)) IN IF IsAbrupt(r) THEN r ELSE PropertyValue(r.s, Val(r), Str(Units1179), pos)
Units7505 == <<4588, 55407, 15, 58>>
Logicaljclcod4f_34(s, ctx) ==
  LET r == MemberValuejclcod4f_33(s, ctx, Units7505) IN IF IsAbrupt(r) THEN r ELSE IF ~IsNullish(Val(r)) THEN r ELSE Ok(r.s, Str(<<>>))
Statementsjclcod4f_35(s, ctx) ==
  LET q1 == StatementResult(Declarejclcod4f_28(s, ctx), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  StatementResult(ReturnValueThen(Logicaljclcod4f_34(q1.s, ctx)), Val(q1))
Bodyjclcod4f_2(s, f, ctx, args) ==
  LET bodyCtx == [ctx EXCEPT !.var = ctx.lex] IN
  Statementsjclcod4f_35(s, bodyCtx)
CodeRecordjclcod4f_2 == [id |-> CodeBasejclcod4f + 2, strict |-> TRUE, kind |-> "normal", length |-> 1, sourceText |-> <<300734575, 90, 271>>, naming |-> [naming |-> "static", sfi |-> Units7481, inferred |-> Empty], bare |-> TRUE]
Arrowjclcod4f_36(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_2, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_37(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units7481, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_36(l1.s, ctx, Str(Units7481))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Assignjclcod4f_38(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units7478, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Ok(t.s, True))
Units7506 == <<4588, 55407, 20, 13>>
Units7507 == StringUnits("<a href=\"https://example.com/search?q=1&amp;page=2\">next</a>")
Calljclcod4f_39(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units7481, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units7506, Val(c), Undefined, Ok(c.s, <<Str(Units7507)>>), Units7481)
Assignjclcod4f_40(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units7476, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), GetValueThen(Calljclcod4f_39(t.s, ctx)))
Statementsjclcod4f_41(s, ctx) ==
  LET q1 == StatementResult(Assignjclcod4f_38(s, ctx), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  StatementResult(Assignjclcod4f_40(q1.s, ctx), Val(q1))
CodeRecordjclcod4f_3 == [id |-> CodeBasejclcod4f + 3, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 272, 407>>, naming |-> [naming |-> "static", sfi |-> Units7482, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_42(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_3, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_43(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units7482, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_42(l1.s, ctx, Str(Units7482))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Assignjclcod4f_44(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units7479, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Ok(t.s, True))
Units7508 == <<4588, 55407, 25, 11>>
Units7509 == StringUnits("<a href=\"https://example.com/search?q=1\">first</a>")
Calljclcod4f_45(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units7481, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units7508, Val(c), Undefined, Ok(c.s, <<Str(Units7509)>>), Units7481)
Assignjclcod4f_46(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units7477, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), GetValueThen(Calljclcod4f_45(t.s, ctx)))
Statementsjclcod4f_47(s, ctx) ==
  LET q1 == StatementResult(Assignjclcod4f_44(s, ctx), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  StatementResult(Assignjclcod4f_46(q1.s, ctx), Val(q1))
CodeRecordjclcod4f_4 == [id |-> CodeBasejclcod4f + 4, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 408, 524>>, naming |-> [naming |-> "static", sfi |-> Units7483, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_48(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_4, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_49(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units7483, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_48(l1.s, ctx, Str(Units7483))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Unaryjclcod4f_50(s, ctx) ==
  UnaryThen("!", IdentifierValue(s, ctx.lex, Units7478, TRUE, <<>>))
Units7510 == StringUnits("https://example.com/search?q=1&page=2")
Binaryjclcod4f_51(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units7476, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE EqualityRightThen(Val(r), "===", Ok(r.s, Str(Units7510)))
Logicaljclcod4f_52(s, ctx) ==
  LET r == Unaryjclcod4f_50(s, ctx) IN IF IsAbrupt(r) THEN r ELSE IF ToBooleanValue(Val(r)) THEN r ELSE Binaryjclcod4f_51(r.s, ctx)
Unaryjclcod4f_53(s, ctx) ==
  UnaryThen("!", IdentifierValue(s, ctx.lex, Units7479, TRUE, <<>>))
Units7511 == StringUnits("https://example.com/search?q=1")
Binaryjclcod4f_54(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units7477, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE EqualityRightThen(Val(r), "===", Ok(r.s, Str(Units7511)))
Logicaljclcod4f_55(s, ctx) ==
  LET r == Unaryjclcod4f_53(s, ctx) IN IF IsAbrupt(r) THEN r ELSE IF ToBooleanValue(Val(r)) THEN r ELSE Binaryjclcod4f_54(r.s, ctx)
Logicaljclcod4f_56(s, ctx) ==
  LET r == Logicaljclcod4f_52(s, ctx) IN IF IsAbrupt(r) THEN r ELSE IF ~ToBooleanValue(Val(r)) THEN r ELSE Logicaljclcod4f_55(r.s, ctx)
CodeRecordjclcod4f_5 == [id |-> CodeBasejclcod4f + 5, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 525, 686>>, naming |-> [naming |-> "static", sfi |-> Units7484, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_57(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_5, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_58(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units7484, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_57(l1.s, ctx, Str(Units7484))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Codejclcod4f_1(s, f, ctx, args) ==
  LET r == Bodyjclcod4f_1([s EXCEPT !.frame = <<Arg(args, 1), Arg(args, 2)>>], f, ctx, args) IN [r EXCEPT !.s.frame = s.frame]
Codejclcod4f_2(s, f, ctx, args) ==
  LET r == Bodyjclcod4f_2([s EXCEPT !.frame = <<Arg(args, 1), Empty>>], f, ctx, args) IN [r EXCEPT !.s.frame = s.frame]
Codejclcod4f_3(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  Statementsjclcod4f_41(i.s, i.ctx)
Codejclcod4f_4(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  Statementsjclcod4f_47(i.s, i.ctx)
Codejclcod4f_5(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  LET e == Logicaljclcod4f_56(i.s, i.ctx) IN IF IsAbrupt(e) THEN e ELSE Abrupt(e.s, Completion("return", Val(e), Empty))
VARIABLE heap
vars == <<heap>>
Step1(a) ==
  LET s == StepStart(a[1])
      converted == [s |-> s, args |-> <<>>]
  IN FaultActionOf(s, <<99, 104, 101, 99, 107, 69, 115, 99, 97, 112, 101, 100, 65, 109, 112, 101, 114, 115, 97, 110, 100>>, converted, {}, a, "checkEscapedAmpersand throws: ", ", at model.ts:18")
checkEscapedAmpersand == heap' \in ApplyTo(Step1, <<heap>>)
Step2(a) ==
  LET s == StepStart(a[1])
      converted == [s |-> s, args |-> <<>>]
  IN FaultActionOf(s, <<99, 104, 101, 99, 107, 80, 108, 97, 105, 110, 76, 105, 110, 107>>, converted, {}, a, "checkPlainLink throws: ", ", at model.ts:23")
checkPlainLink == heap' \in ApplyTo(Step2, <<heap>>)
Check3(a) ==
  LET converted == [s |-> StepStart(a[1]), args |-> <<>>]
  IN HoldsOf(converted.s, <<108, 105, 110, 107, 84, 97, 114, 103, 101, 116, 73, 115, 68, 101, 99, 111, 100, 101, 100>>, converted.args)
linkTargetIsDecoded == ApplyTo(Check3, <<heap>>)
InitialSet == ApplyTo(InitialStates, InitialState)
Init == heap \in InitialSet
Next == \/ checkEscapedAmpersand
        \/ checkPlainLink
Spec == /\ Init
        /\ [][Next]_vars
====