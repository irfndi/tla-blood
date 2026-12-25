---- MODULE ProgramCode ----
EXTENDS ESRuntime, ESCanonical
CodeBasejclcod4f == 76
Units10 == StringUnits("type")
Units63 == StringUnits("trim")
Units79 == StringUnits("value")
Units95 == StringUnits("kind")
Units105 == StringUnits("options")
Units113 == StringUnits("generate")
Units146 == StringUnits("Identifier")
Units148 == StringUnits("Literal")
Units159 == StringUnits("ObjectExpression")
Units176 == StringUnits("body")
Units191 == StringUnits("Program")
Units224 == StringUnits("expression")
Units245 == StringUnits("ExpressionStatement")
Units291 == StringUnits("name")
Units308 == StringUnits("init")
Units342 == StringUnits("key")
Units354 == StringUnits("source")
Units360 == StringUnits("ImportExpression")
Units377 == StringUnits("computed")
Units455 == StringUnits("raw")
Units489 == StringUnits("properties")
Units497 == StringUnits("property")
Units525 == StringUnits("method")
Units530 == StringUnits("shorthand")
Units548 == StringUnits("Property")
Units779 == StringUnits("code")
Units807 == StringUnits("makeImport")
Units808 == StringUnits("tested")
Units809 == StringUnits("plainCode")
Units810 == StringUnits("didCheckPlainImport")
Units811 == StringUnits("checkImportOptions")
Units812 == StringUnits("checkPlainImport")
Units813 == StringUnits("keepsImportOptions")
Objectjclcod4f_2(s, ctx) ==
  LET o == OrdinaryObjectCreate(s, Intrinsic(s, "ObjectPrototype")) IN
  LET p1 == CreateDataThen(Val(o), Str(Units10), Ok(o.s, Str(Units146))) IN IF IsAbrupt(p1) THEN p1 ELSE
  LET p2 == CreateDataThen(Val(o), Str(Units291), LocalValue(p1.s, 1, Units291)) IN IF IsAbrupt(p2) THEN p2 ELSE
  Ok(p2.s, Val(o))
Objectjclcod4f_3(s, ctx) ==
  LET o == OrdinaryObjectCreate(s, Intrinsic(s, "ObjectPrototype")) IN
  LET p1 == CreateDataThen(Val(o), Str(Units10), Ok(o.s, Str(Units548))) IN IF IsAbrupt(p1) THEN p1 ELSE
  LET p2 == CreateDataThen(Val(o), Str(Units525), Ok(p1.s, False)) IN IF IsAbrupt(p2) THEN p2 ELSE
  LET p3 == CreateDataThen(Val(o), Str(Units530), Ok(p2.s, False)) IN IF IsAbrupt(p3) THEN p3 ELSE
  LET p4 == CreateDataThen(Val(o), Str(Units377), Ok(p3.s, False)) IN IF IsAbrupt(p4) THEN p4 ELSE
  LET p5 == CreateDataThen(Val(o), Str(Units342), Objectjclcod4f_2(p4.s, ctx)) IN IF IsAbrupt(p5) THEN p5 ELSE
  LET p6 == CreateDataThen(Val(o), Str(Units79), LocalValue(p5.s, 2, Units79)) IN IF IsAbrupt(p6) THEN p6 ELSE
  LET p7 == CreateDataThen(Val(o), Str(Units95), Ok(p6.s, Str(Units308))) IN IF IsAbrupt(p7) THEN p7 ELSE
  Ok(p7.s, Val(o))
Bodyjclcod4f_1(s, f, ctx, args) ==
  LET bodyCtx == [ctx EXCEPT !.var = ctx.lex] IN
  LET e == Objectjclcod4f_3(s, bodyCtx) IN IF IsAbrupt(e) THEN e ELSE Abrupt(e.s, Completion("return", Val(e), Empty))
CodeRecordjclcod4f_1 == [id |-> CodeBasejclcod4f + 1, strict |-> TRUE, kind |-> "normal", length |-> 2, sourceText |-> <<300734575, 1, 176>>, naming |-> [naming |-> "static", sfi |-> Units497, inferred |-> Empty], bare |-> TRUE]
Arrowjclcod4f_4(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_1, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_5(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units497, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_4(l1.s, ctx, Str(Units497))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Units814 == StringUnits("./data.json")
Units815 == StringUnits("\"./data.json\"")
Objectjclcod4f_6(s, ctx) ==
  LET o == OrdinaryObjectCreate(s, Intrinsic(s, "ObjectPrototype")) IN
  LET p1 == CreateDataThen(Val(o), Str(Units10), Ok(o.s, Str(Units148))) IN IF IsAbrupt(p1) THEN p1 ELSE
  LET p2 == CreateDataThen(Val(o), Str(Units79), Ok(p1.s, Str(Units814))) IN IF IsAbrupt(p2) THEN p2 ELSE
  LET p3 == CreateDataThen(Val(o), Str(Units455), Ok(p2.s, Str(Units815))) IN IF IsAbrupt(p3) THEN p3 ELSE
  Ok(p3.s, Val(o))
Objectjclcod4f_7(s, ctx) ==
  LET o == OrdinaryObjectCreate(s, Intrinsic(s, "ObjectPrototype")) IN
  LET p1 == CreateDataThen(Val(o), Str(Units10), Ok(o.s, Str(Units360))) IN IF IsAbrupt(p1) THEN p1 ELSE
  LET p2 == CreateDataThen(Val(o), Str(Units354), Objectjclcod4f_6(p1.s, ctx)) IN IF IsAbrupt(p2) THEN p2 ELSE
  LET p3 == CreateDataThen(Val(o), Str(Units105), LocalValue(p2.s, 1, Units105)) IN IF IsAbrupt(p3) THEN p3 ELSE
  Ok(p3.s, Val(o))
Objectjclcod4f_8(s, ctx) ==
  LET o == OrdinaryObjectCreate(s, Intrinsic(s, "ObjectPrototype")) IN
  LET p1 == CreateDataThen(Val(o), Str(Units10), Ok(o.s, Str(Units245))) IN IF IsAbrupt(p1) THEN p1 ELSE
  LET p2 == CreateDataThen(Val(o), Str(Units224), Objectjclcod4f_7(p1.s, ctx)) IN IF IsAbrupt(p2) THEN p2 ELSE
  Ok(p2.s, Val(o))
Units816 == StringUnits("0")
Arrayjclcod4f_9(s, ctx) ==
  LET a == ArrayCreate(s, 0, Intrinsic(s, "ArrayPrototype")) IN
  ArrayLiteralThen(Val(a), LET e1 == ArrayElementResult(Val(a), Str(Units816), Objectjclcod4f_8(a.s, ctx)) IN IF IsAbrupt(e1) THEN e1 ELSE
  Ok(e1.s, 1))
Units817 == StringUnits("sourceType")
Units818 == StringUnits("module")
Objectjclcod4f_10(s, ctx) ==
  LET o == OrdinaryObjectCreate(s, Intrinsic(s, "ObjectPrototype")) IN
  LET p1 == CreateDataThen(Val(o), Str(Units10), Ok(o.s, Str(Units191))) IN IF IsAbrupt(p1) THEN p1 ELSE
  LET p2 == CreateDataThen(Val(o), Str(Units817), Ok(p1.s, Str(Units818))) IN IF IsAbrupt(p2) THEN p2 ELSE
  LET p3 == CreateDataThen(Val(o), Str(Units176), Arrayjclcod4f_9(p2.s, ctx)) IN IF IsAbrupt(p3) THEN p3 ELSE
  Ok(p3.s, Val(o))
Bodyjclcod4f_2(s, f, ctx, args) ==
  LET bodyCtx == [ctx EXCEPT !.var = ctx.lex] IN
  LET e == Objectjclcod4f_10(s, bodyCtx) IN IF IsAbrupt(e) THEN e ELSE Abrupt(e.s, Completion("return", Val(e), Empty))
CodeRecordjclcod4f_2 == [id |-> CodeBasejclcod4f + 2, strict |-> TRUE, kind |-> "normal", length |-> 1, sourceText |-> <<300734575, 177, 476>>, naming |-> [naming |-> "static", sfi |-> Units807, inferred |-> Empty], bare |-> TRUE]
Arrowjclcod4f_11(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_2, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_12(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units807, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_11(l1.s, ctx, Str(Units807))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Declarejclcod4f_13(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units808, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, False)) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Declarejclcod4f_14(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units779, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, Str(<<>>))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Declarejclcod4f_15(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units809, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, Str(<<>>))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Declarejclcod4f_16(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units810, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, False)) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Assignjclcod4f_17(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units808, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Ok(t.s, True))
Units819 == StringUnits("json")
Units820 == StringUnits("\"json\"")
Objectjclcod4f_18(s, ctx) ==
  LET o == OrdinaryObjectCreate(s, Intrinsic(s, "ObjectPrototype")) IN
  LET p1 == CreateDataThen(Val(o), Str(Units10), Ok(o.s, Str(Units148))) IN IF IsAbrupt(p1) THEN p1 ELSE
  LET p2 == CreateDataThen(Val(o), Str(Units79), Ok(p1.s, Str(Units819))) IN IF IsAbrupt(p2) THEN p2 ELSE
  LET p3 == CreateDataThen(Val(o), Str(Units455), Ok(p2.s, Str(Units820))) IN IF IsAbrupt(p3) THEN p3 ELSE
  Ok(p3.s, Val(o))
Argumentsjclcod4f_19(s, ctx) ==
  LET a2 == Objectjclcod4f_18(s, ctx) IN IF IsAbrupt(a2) THEN a2 ELSE
  Ok(a2.s, <<Str(Units10), Val(a2)>>)
Units821 == <<4588, 55407, 41, 24>>
Calljclcod4f_20(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units497, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units821, Val(c), Undefined, Argumentsjclcod4f_19(c.s, ctx), Units497)
Arrayjclcod4f_21(s, ctx) ==
  LET a == ArrayCreate(s, 0, Intrinsic(s, "ArrayPrototype")) IN
  ArrayLiteralThen(Val(a), LET e1 == ArrayElementResult(Val(a), Str(Units816), GetValueThen(Calljclcod4f_20(a.s, ctx))) IN IF IsAbrupt(e1) THEN e1 ELSE
  Ok(e1.s, 1))
Objectjclcod4f_22(s, ctx) ==
  LET o == OrdinaryObjectCreate(s, Intrinsic(s, "ObjectPrototype")) IN
  LET p1 == CreateDataThen(Val(o), Str(Units10), Ok(o.s, Str(Units159))) IN IF IsAbrupt(p1) THEN p1 ELSE
  LET p2 == CreateDataThen(Val(o), Str(Units489), Arrayjclcod4f_21(p1.s, ctx)) IN IF IsAbrupt(p2) THEN p2 ELSE
  Ok(p2.s, Val(o))
Units822 == StringUnits("with")
Argumentsjclcod4f_23(s, ctx) ==
  LET a2 == Objectjclcod4f_22(s, ctx) IN IF IsAbrupt(a2) THEN a2 ELSE
  Ok(a2.s, <<Str(Units822), Val(a2)>>)
Units823 == <<4588, 55407, 39, 9>>
Calljclcod4f_24(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units497, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units823, Val(c), Undefined, Argumentsjclcod4f_23(c.s, ctx), Units497)
Arrayjclcod4f_25(s, ctx) ==
  LET a == ArrayCreate(s, 0, Intrinsic(s, "ArrayPrototype")) IN
  ArrayLiteralThen(Val(a), LET e1 == ArrayElementResult(Val(a), Str(Units816), GetValueThen(Calljclcod4f_24(a.s, ctx))) IN IF IsAbrupt(e1) THEN e1 ELSE
  Ok(e1.s, 1))
Objectjclcod4f_26(s, ctx) ==
  LET o == OrdinaryObjectCreate(s, Intrinsic(s, "ObjectPrototype")) IN
  LET p1 == CreateDataThen(Val(o), Str(Units10), Ok(o.s, Str(Units159))) IN IF IsAbrupt(p1) THEN p1 ELSE
  LET p2 == CreateDataThen(Val(o), Str(Units489), Arrayjclcod4f_25(p1.s, ctx)) IN IF IsAbrupt(p2) THEN p2 ELSE
  Ok(p2.s, Val(o))
Argumentsjclcod4f_27(s, ctx) ==
  LET a1 == Objectjclcod4f_26(s, ctx) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units824 == <<4588, 55407, 36, 5>>
Calljclcod4f_28(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units807, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units824, Val(c), Undefined, Argumentsjclcod4f_27(c.s, ctx), Units807)
Argumentsjclcod4f_29(s, ctx) ==
  LET a1 == GetValueThen(Calljclcod4f_28(s, ctx)) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units825 == <<4588, 55407, 35, 10>>
Calljclcod4f_30(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units113, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units825, Val(c), Undefined, Argumentsjclcod4f_29(c.s, ctx), Units113)
Memberjclcod4f_31(s, ctx) ==
  LET r == GetValueThen(Calljclcod4f_30(s, ctx)) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units63), TRUE, Empty))
Units826 == <<4588, 55407, 45, 5>>
Calljclcod4f_32(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_31(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallArgumentsAt(Units826, Val(c).f, Val(c).this, Ok(c.s, <<>>))
Assignjclcod4f_33(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units779, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), GetValueThen(Calljclcod4f_32(t.s, ctx)))
Statementsjclcod4f_34(s, ctx) ==
  LET q1 == StatementResult(Assignjclcod4f_17(s, ctx), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  StatementResult(Assignjclcod4f_33(q1.s, ctx), Val(q1))
CodeRecordjclcod4f_3 == [id |-> CodeBasejclcod4f + 3, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 477, 787>>, naming |-> [naming |-> "static", sfi |-> Units811, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_35(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_3, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_36(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units811, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_35(l1.s, ctx, Str(Units811))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Assignjclcod4f_37(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units810, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Ok(t.s, True))
Units827 == <<4588, 55407, 50, 24>>
Calljclcod4f_38(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units807, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units827, Val(c), Undefined, Ok(c.s, <<Null>>), Units807)
Argumentsjclcod4f_39(s, ctx) ==
  LET a1 == GetValueThen(Calljclcod4f_38(s, ctx)) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units828 == <<4588, 55407, 50, 15>>
Calljclcod4f_40(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units113, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units828, Val(c), Undefined, Argumentsjclcod4f_39(c.s, ctx), Units113)
Memberjclcod4f_41(s, ctx) ==
  LET r == GetValueThen(Calljclcod4f_40(s, ctx)) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units63), TRUE, Empty))
Units829 == <<4588, 55407, 50, 42>>
Calljclcod4f_42(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_41(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallArgumentsAt(Units829, Val(c).f, Val(c).this, Ok(c.s, <<>>))
Assignjclcod4f_43(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units809, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), GetValueThen(Calljclcod4f_42(t.s, ctx)))
Statementsjclcod4f_44(s, ctx) ==
  LET q1 == StatementResult(Assignjclcod4f_37(s, ctx), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  StatementResult(Assignjclcod4f_43(q1.s, ctx), Val(q1))
CodeRecordjclcod4f_4 == [id |-> CodeBasejclcod4f + 4, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 788, 875>>, naming |-> [naming |-> "static", sfi |-> Units812, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_45(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_4, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_46(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units812, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_45(l1.s, ctx, Str(Units812))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Unaryjclcod4f_47(s, ctx) ==
  UnaryThen("!", IdentifierValue(s, ctx.lex, Units808, TRUE, <<>>))
Units830 == StringUnits("import(\"./data.json\", {\n  with: {\n    type: \"json\"\n  }\n});")
Binaryjclcod4f_48(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units779, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE EqualityRightThen(Val(r), "===", Ok(r.s, Str(Units830)))
Logicaljclcod4f_49(s, ctx) ==
  LET r == Unaryjclcod4f_47(s, ctx) IN IF IsAbrupt(r) THEN r ELSE IF ToBooleanValue(Val(r)) THEN r ELSE Binaryjclcod4f_48(r.s, ctx)
Unaryjclcod4f_50(s, ctx) ==
  UnaryThen("!", IdentifierValue(s, ctx.lex, Units810, TRUE, <<>>))
Units831 == StringUnits("import(\"./data.json\");")
Binaryjclcod4f_51(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units809, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE EqualityRightThen(Val(r), "===", Ok(r.s, Str(Units831)))
Logicaljclcod4f_52(s, ctx) ==
  LET r == Unaryjclcod4f_50(s, ctx) IN IF IsAbrupt(r) THEN r ELSE IF ToBooleanValue(Val(r)) THEN r ELSE Binaryjclcod4f_51(r.s, ctx)
Logicaljclcod4f_53(s, ctx) ==
  LET r == Logicaljclcod4f_49(s, ctx) IN IF IsAbrupt(r) THEN r ELSE IF ~ToBooleanValue(Val(r)) THEN r ELSE Logicaljclcod4f_52(r.s, ctx)
CodeRecordjclcod4f_5 == [id |-> CodeBasejclcod4f + 5, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 876, 1039>>, naming |-> [naming |-> "static", sfi |-> Units813, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_54(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_5, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_55(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units813, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_54(l1.s, ctx, Str(Units813))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Codejclcod4f_1(s, f, ctx, args) ==
  LET r == Bodyjclcod4f_1([s EXCEPT !.frame = <<Arg(args, 1), Arg(args, 2)>>], f, ctx, args) IN [r EXCEPT !.s.frame = s.frame]
Codejclcod4f_2(s, f, ctx, args) ==
  LET r == Bodyjclcod4f_2([s EXCEPT !.frame = <<Arg(args, 1)>>], f, ctx, args) IN [r EXCEPT !.s.frame = s.frame]
Codejclcod4f_3(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  Statementsjclcod4f_34(i.s, i.ctx)
Codejclcod4f_4(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  Statementsjclcod4f_44(i.s, i.ctx)
Codejclcod4f_5(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  LET e == Logicaljclcod4f_53(i.s, i.ctx) IN IF IsAbrupt(e) THEN e ELSE Abrupt(e.s, Completion("return", Val(e), Empty))
VARIABLE heap
vars == <<heap>>
Step1(a) ==
  LET s == StepStart(a[1])
      converted == [s |-> s, args |-> <<>>]
  IN FaultActionOf(s, <<99, 104, 101, 99, 107, 73, 109, 112, 111, 114, 116, 79, 112, 116, 105, 111, 110, 115>>, converted, {}, a, "checkImportOptions throws: ", ", at model.ts:33")
checkImportOptions == heap' \in ApplyTo(Step1, <<heap>>)
Step2(a) ==
  LET s == StepStart(a[1])
      converted == [s |-> s, args |-> <<>>]
  IN FaultActionOf(s, <<99, 104, 101, 99, 107, 80, 108, 97, 105, 110, 73, 109, 112, 111, 114, 116>>, converted, {}, a, "checkPlainImport throws: ", ", at model.ts:48")
checkPlainImport == heap' \in ApplyTo(Step2, <<heap>>)
Check3(a) ==
  LET converted == [s |-> StepStart(a[1]), args |-> <<>>]
  IN HoldsOf(converted.s, <<107, 101, 101, 112, 115, 73, 109, 112, 111, 114, 116, 79, 112, 116, 105, 111, 110, 115>>, converted.args)
keepsImportOptions == ApplyTo(Check3, <<heap>>)
InitialSet == ApplyTo(InitialStates, InitialState)
Init == heap \in InitialSet
Next == \/ checkImportOptions
        \/ checkPlainImport
Spec == /\ Init
        /\ [][Next]_vars
====