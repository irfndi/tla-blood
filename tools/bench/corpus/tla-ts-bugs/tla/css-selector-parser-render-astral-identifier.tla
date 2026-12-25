---- MODULE ProgramCode ----
EXTENDS ESRuntime, ESCanonical
CodeBasejclcod4f == 25
Units47 == StringUnits("0")
Units65 == StringUnits("name")
Units187 == StringUnits("String")
Units193 == StringUnits("render")
Units194 == StringUnits("rules")
Units203 == StringUnits("items")
Units205 == StringUnits("nestedRule")
Units281 == StringUnits("selector")
Units304 == StringUnits("ast")
Units452 == StringUnits("rule")
Units463 == StringUnits("className")
Units512 == StringUnits("expected")
Units513 == StringUnits("text")
Units514 == StringUnits("renderClass")
Units515 == StringUnits("checkAstralClass")
Units516 == StringUnits("checkLatinClass")
Units517 == StringUnits("checkAstralAncestor")
Units518 == StringUnits("classNamesRender")
Declarejclcod4f_2(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units512, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, Str(<<>>))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Declarejclcod4f_3(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units513, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, Str(<<>>))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Objectjclcod4f_4(s, ctx) ==
  LET o == OrdinaryObjectCreate(s, Intrinsic(s, "ObjectPrototype")) IN
  LET p1 == CreateDataThen(Val(o), Str(Units65), LocalValue(o.s, 1, Units65)) IN IF IsAbrupt(p1) THEN p1 ELSE
  Ok(p1.s, Val(o))
Argumentsjclcod4f_5(s, ctx) ==
  LET a1 == Objectjclcod4f_4(s, ctx) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Memberjclcod4f_6(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units304, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units463), TRUE, Empty))
Units519 == <<4588, 55407, 8, 65>>
Units520 == StringUnits("ast.className")
Calljclcod4f_7(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_6(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units519, Val(c).f, Val(c).this, Argumentsjclcod4f_5(c.s, ctx), Units520)
Arrayjclcod4f_8(s, ctx) ==
  LET a == ArrayCreate(s, 0, Intrinsic(s, "ArrayPrototype")) IN
  ArrayLiteralThen(Val(a), LET e1 == ArrayElementResult(Val(a), Str(Units47), GetValueThen(Calljclcod4f_7(a.s, ctx))) IN IF IsAbrupt(e1) THEN e1 ELSE
  Ok(e1.s, 1))
Objectjclcod4f_9(s, ctx) ==
  LET o == OrdinaryObjectCreate(s, Intrinsic(s, "ObjectPrototype")) IN
  LET p1 == CreateDataThen(Val(o), Str(Units203), Arrayjclcod4f_8(o.s, ctx)) IN IF IsAbrupt(p1) THEN p1 ELSE
  Ok(p1.s, Val(o))
Argumentsjclcod4f_10(s, ctx) ==
  LET a1 == Objectjclcod4f_9(s, ctx) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Memberjclcod4f_11(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units304, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units452), TRUE, Empty))
Units521 == <<4588, 55407, 8, 46>>
Units522 == StringUnits("ast.rule")
Calljclcod4f_12(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_11(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units521, Val(c).f, Val(c).this, Argumentsjclcod4f_10(c.s, ctx), Units522)
Arrayjclcod4f_13(s, ctx) ==
  LET a == ArrayCreate(s, 0, Intrinsic(s, "ArrayPrototype")) IN
  ArrayLiteralThen(Val(a), LET e1 == ArrayElementResult(Val(a), Str(Units47), GetValueThen(Calljclcod4f_12(a.s, ctx))) IN IF IsAbrupt(e1) THEN e1 ELSE
  Ok(e1.s, 1))
Objectjclcod4f_14(s, ctx) ==
  LET o == OrdinaryObjectCreate(s, Intrinsic(s, "ObjectPrototype")) IN
  LET p1 == CreateDataThen(Val(o), Str(Units194), Arrayjclcod4f_13(o.s, ctx)) IN IF IsAbrupt(p1) THEN p1 ELSE
  Ok(p1.s, Val(o))
Argumentsjclcod4f_15(s, ctx) ==
  LET a1 == Objectjclcod4f_14(s, ctx) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Memberjclcod4f_16(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units304, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units281), TRUE, Empty))
Units523 == <<4588, 55407, 8, 23>>
Units524 == StringUnits("ast.selector")
Calljclcod4f_17(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_16(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units523, Val(c).f, Val(c).this, Argumentsjclcod4f_15(c.s, ctx), Units524)
Argumentsjclcod4f_18(s, ctx) ==
  LET a1 == GetValueThen(Calljclcod4f_17(s, ctx)) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units525 == <<4588, 55407, 8, 12>>
Calljclcod4f_19(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units193, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units525, Val(c), Undefined, Argumentsjclcod4f_18(c.s, ctx), Units193)
Statementsjclcod4f_20(s, ctx) ==
  StatementResult(ReturnValueThen(GetValueThen(Calljclcod4f_19(s, ctx))), Empty)
Units526 == StringUnits("error")
Argumentsjclcod4f_21(s, ctx) ==
  LET a1 == LocalValue(s, 2, Units526) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units527 == <<4588, 55407, 10, 12>>
Calljclcod4f_22(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units187, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units527, Val(c), Undefined, Argumentsjclcod4f_21(c.s, ctx), Units187)
Statementsjclcod4f_23(s, ctx) ==
  StatementResult(ReturnValueThen(GetValueThen(Calljclcod4f_22(s, ctx))), Empty)
Tryjclcod4f_24(s, ctx) ==
  LET r == Statementsjclcod4f_20(s, ctx) IN
  LET c == IF r.c.type = "throw" THEN IF IsExiting(r.s) THEN r ELSE Statementsjclcod4f_23(LocalInitialize(r.s, 2, r.c.value).s, ctx) ELSE r IN
  UpdateEmptyThen(Undefined, c)
Statementsjclcod4f_25(s, ctx) ==
  StatementResult(Tryjclcod4f_24(s, ctx), Empty)
Bodyjclcod4f_1(s, f, ctx, args) ==
  LET bodyCtx == [ctx EXCEPT !.var = ctx.lex] IN
  Statementsjclcod4f_25(s, bodyCtx)
CodeRecordjclcod4f_1 == [id |-> CodeBasejclcod4f + 1, strict |-> TRUE, kind |-> "normal", length |-> 1, sourceText |-> <<300734575, 1, 173>>, naming |-> [naming |-> "static", sfi |-> Units514, inferred |-> Empty], bare |-> TRUE]
Arrowjclcod4f_26(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_1, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_27(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units514, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_26(l1.s, ctx, Str(Units514))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Units528 == StringUnits(".\\1f600")
Assignjclcod4f_28(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units512, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Ok(t.s, Str(Units528)))
Units529 == StringUnits("fromCodePoint")
Memberjclcod4f_29(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units187, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units529), TRUE, Empty))
Units530 == <<4588, 55407, 16, 29>>
Units531 == StringUnits("String.fromCodePoint")
Calljclcod4f_30(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_29(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units530, Val(c).f, Val(c).this, Ok(c.s, <<Num([k |-> "int", neg |-> FALSE, i |-> 128512, m |-> <<>>, e |-> 0])>>), Units531)
Argumentsjclcod4f_31(s, ctx) ==
  LET a1 == GetValueThen(Calljclcod4f_30(s, ctx)) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units532 == <<4588, 55407, 16, 10>>
Calljclcod4f_32(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units514, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units532, Val(c), Undefined, Argumentsjclcod4f_31(c.s, ctx), Units514)
Assignjclcod4f_33(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units513, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), GetValueThen(Calljclcod4f_32(t.s, ctx)))
Statementsjclcod4f_34(s, ctx) ==
  LET q1 == StatementResult(Assignjclcod4f_28(s, ctx), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  StatementResult(Assignjclcod4f_33(q1.s, ctx), Val(q1))
CodeRecordjclcod4f_2 == [id |-> CodeBasejclcod4f + 2, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 174, 260>>, naming |-> [naming |-> "static", sfi |-> Units515, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_35(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_2, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_36(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units515, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_35(l1.s, ctx, Str(Units515))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Units533 == StringUnits(".\\e9")
Assignjclcod4f_37(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units512, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Ok(t.s, Str(Units533)))
Units534 == <<4588, 55407, 21, 29>>
Calljclcod4f_39(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_29(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units534, Val(c).f, Val(c).this, Ok(c.s, <<Num([k |-> "int", neg |-> FALSE, i |-> 233, m |-> <<>>, e |-> 0])>>), Units531)
Argumentsjclcod4f_40(s, ctx) ==
  LET a1 == GetValueThen(Calljclcod4f_39(s, ctx)) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units535 == <<4588, 55407, 21, 10>>
Calljclcod4f_41(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units514, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units535, Val(c), Undefined, Argumentsjclcod4f_40(c.s, ctx), Units514)
Assignjclcod4f_42(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units513, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), GetValueThen(Calljclcod4f_41(t.s, ctx)))
Statementsjclcod4f_43(s, ctx) ==
  LET q1 == StatementResult(Assignjclcod4f_37(s, ctx), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  StatementResult(Assignjclcod4f_42(q1.s, ctx), Val(q1))
CodeRecordjclcod4f_3 == [id |-> CodeBasejclcod4f + 3, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 261, 341>>, naming |-> [naming |-> "static", sfi |-> Units516, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_44(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_3, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_45(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units516, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_44(l1.s, ctx, Str(Units516))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Units536 == StringUnits(".\\1f600  .x")
Assignjclcod4f_46(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units512, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Ok(t.s, Str(Units536)))
Units537 == <<4588, 55407, 26, 23>>
Calljclcod4f_48(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_29(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units537, Val(c).f, Val(c).this, Ok(c.s, <<Num([k |-> "int", neg |-> FALSE, i |-> 128512, m |-> <<>>, e |-> 0])>>), Units531)
Declarejclcod4f_49(s, ctx) ==
  LET l1 == Ok(s, LocalReference(1, TRUE, Units65, TRUE)) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), GetValueThen(Calljclcod4f_48(l1.s, ctx))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Units538 == <<4588, 55407, 30, 21>>
Calljclcod4f_53(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_6(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units538, Val(c).f, Val(c).this, Argumentsjclcod4f_5(c.s, ctx), Units520)
Arrayjclcod4f_54(s, ctx) ==
  LET a == ArrayCreate(s, 0, Intrinsic(s, "ArrayPrototype")) IN
  ArrayLiteralThen(Val(a), LET e1 == ArrayElementResult(Val(a), Str(Units47), GetValueThen(Calljclcod4f_53(a.s, ctx))) IN IF IsAbrupt(e1) THEN e1 ELSE
  Ok(e1.s, 1))
Objectjclcod4f_55(s, ctx) ==
  LET o == OrdinaryObjectCreate(s, Intrinsic(s, "ObjectPrototype")) IN
  LET p1 == CreateDataThen(Val(o), Str(Units65), Ok(o.s, Str(<<120>>))) IN IF IsAbrupt(p1) THEN p1 ELSE
  Ok(p1.s, Val(o))
Argumentsjclcod4f_56(s, ctx) ==
  LET a1 == Objectjclcod4f_55(s, ctx) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units539 == <<4588, 55407, 31, 44>>
Calljclcod4f_58(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_6(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units539, Val(c).f, Val(c).this, Argumentsjclcod4f_56(c.s, ctx), Units520)
Arrayjclcod4f_59(s, ctx) ==
  LET a == ArrayCreate(s, 0, Intrinsic(s, "ArrayPrototype")) IN
  ArrayLiteralThen(Val(a), LET e1 == ArrayElementResult(Val(a), Str(Units47), GetValueThen(Calljclcod4f_58(a.s, ctx))) IN IF IsAbrupt(e1) THEN e1 ELSE
  Ok(e1.s, 1))
Objectjclcod4f_60(s, ctx) ==
  LET o == OrdinaryObjectCreate(s, Intrinsic(s, "ObjectPrototype")) IN
  LET p1 == CreateDataThen(Val(o), Str(Units203), Arrayjclcod4f_59(o.s, ctx)) IN IF IsAbrupt(p1) THEN p1 ELSE
  Ok(p1.s, Val(o))
Argumentsjclcod4f_61(s, ctx) ==
  LET a1 == Objectjclcod4f_60(s, ctx) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units540 == <<4588, 55407, 31, 25>>
Calljclcod4f_63(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_11(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units540, Val(c).f, Val(c).this, Argumentsjclcod4f_61(c.s, ctx), Units522)
Objectjclcod4f_64(s, ctx) ==
  LET o == OrdinaryObjectCreate(s, Intrinsic(s, "ObjectPrototype")) IN
  LET p1 == CreateDataThen(Val(o), Str(Units203), Arrayjclcod4f_54(o.s, ctx)) IN IF IsAbrupt(p1) THEN p1 ELSE
  LET p2 == CreateDataThen(Val(o), Str(Units205), GetValueThen(Calljclcod4f_63(p1.s, ctx))) IN IF IsAbrupt(p2) THEN p2 ELSE
  Ok(p2.s, Val(o))
Argumentsjclcod4f_65(s, ctx) ==
  LET a1 == Objectjclcod4f_64(s, ctx) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units541 == <<4588, 55407, 29, 19>>
Calljclcod4f_67(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_11(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units541, Val(c).f, Val(c).this, Argumentsjclcod4f_65(c.s, ctx), Units522)
Arrayjclcod4f_68(s, ctx) ==
  LET a == ArrayCreate(s, 0, Intrinsic(s, "ArrayPrototype")) IN
  ArrayLiteralThen(Val(a), LET e1 == ArrayElementResult(Val(a), Str(Units47), GetValueThen(Calljclcod4f_67(a.s, ctx))) IN IF IsAbrupt(e1) THEN e1 ELSE
  Ok(e1.s, 1))
Objectjclcod4f_69(s, ctx) ==
  LET o == OrdinaryObjectCreate(s, Intrinsic(s, "ObjectPrototype")) IN
  LET p1 == CreateDataThen(Val(o), Str(Units194), Arrayjclcod4f_68(o.s, ctx)) IN IF IsAbrupt(p1) THEN p1 ELSE
  Ok(p1.s, Val(o))
Argumentsjclcod4f_70(s, ctx) ==
  LET a1 == Objectjclcod4f_69(s, ctx) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units542 == <<4588, 55407, 28, 23>>
Calljclcod4f_72(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_16(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units542, Val(c).f, Val(c).this, Argumentsjclcod4f_70(c.s, ctx), Units524)
Argumentsjclcod4f_73(s, ctx) ==
  LET a1 == GetValueThen(Calljclcod4f_72(s, ctx)) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units543 == <<4588, 55407, 28, 12>>
Calljclcod4f_74(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units193, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units543, Val(c), Undefined, Argumentsjclcod4f_73(c.s, ctx), Units193)
Assignjclcod4f_75(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units513, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), GetValueThen(Calljclcod4f_74(t.s, ctx)))
Statementsjclcod4f_76(s, ctx) ==
  StatementResult(Assignjclcod4f_75(s, ctx), Empty)
Units544 == <<4588, 55407, 35, 12>>
Calljclcod4f_78(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units187, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units544, Val(c), Undefined, Argumentsjclcod4f_21(c.s, ctx), Units187)
Assignjclcod4f_79(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units513, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), GetValueThen(Calljclcod4f_78(t.s, ctx)))
Statementsjclcod4f_80(s, ctx) ==
  StatementResult(Assignjclcod4f_79(s, ctx), Empty)
Tryjclcod4f_81(s, ctx) ==
  LET r == Statementsjclcod4f_76(s, ctx) IN
  LET c == IF r.c.type = "throw" THEN IF IsExiting(r.s) THEN r ELSE Statementsjclcod4f_80(LocalInitialize(r.s, 2, r.c.value).s, ctx) ELSE r IN
  UpdateEmptyThen(Undefined, c)
Statementsjclcod4f_82(s, ctx) ==
  LET q1 == StatementResult(Assignjclcod4f_46(s, ctx), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  LET q2 == StatementResult(Declarejclcod4f_49(q1.s, ctx), Val(q1)) IN IF IsAbrupt(q2) THEN q2 ELSE
  StatementResult(Tryjclcod4f_81(q2.s, ctx), Val(q2))
Bodyjclcod4f_4(s, f, ctx, args) ==
  LET bodyCtx == [ctx EXCEPT !.var = ctx.lex] IN
  Statementsjclcod4f_82(s, bodyCtx)
CodeRecordjclcod4f_4 == [id |-> CodeBasejclcod4f + 4, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 342, 674>>, naming |-> [naming |-> "static", sfi |-> Units517, inferred |-> Empty], bare |-> TRUE]
Arrowjclcod4f_83(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_4, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_84(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units517, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_83(l1.s, ctx, Str(Units517))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Binaryjclcod4f_85(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units513, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE EqualityRightThen(Val(r), "===", IdentifierValue(r.s, ctx.lex, Units512, TRUE, <<>>))
CodeRecordjclcod4f_5 == [id |-> CodeBasejclcod4f + 5, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 675, 697>>, naming |-> [naming |-> "static", sfi |-> Units518, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_86(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_5, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_87(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units518, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_86(l1.s, ctx, Str(Units518))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Codejclcod4f_1(s, f, ctx, args) ==
  LET r == Bodyjclcod4f_1([s EXCEPT !.frame = <<Arg(args, 1), Empty>>], f, ctx, args) IN [r EXCEPT !.s.frame = s.frame]
Codejclcod4f_2(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  Statementsjclcod4f_34(i.s, i.ctx)
Codejclcod4f_3(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  Statementsjclcod4f_43(i.s, i.ctx)
Codejclcod4f_4(s, f, ctx, args) ==
  LET r == Bodyjclcod4f_4([s EXCEPT !.frame = <<Empty, Empty>>], f, ctx, args) IN [r EXCEPT !.s.frame = s.frame]
Codejclcod4f_5(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  LET e == Binaryjclcod4f_85(i.s, i.ctx) IN IF IsAbrupt(e) THEN e ELSE Abrupt(e.s, Completion("return", Val(e), Empty))
VARIABLE heap
vars == <<heap>>
Step1(a) ==
  LET s == StepStart(a[1])
      converted == [s |-> s, args |-> <<>>]
  IN FaultActionOf(s, <<99, 104, 101, 99, 107, 65, 115, 116, 114, 97, 108, 67, 108, 97, 115, 115>>, converted, {}, a, "checkAstralClass throws: ", ", at model.ts:14")
checkAstralClass == heap' \in ApplyTo(Step1, <<heap>>)
Step2(a) ==
  LET s == StepStart(a[1])
      converted == [s |-> s, args |-> <<>>]
  IN FaultActionOf(s, <<99, 104, 101, 99, 107, 76, 97, 116, 105, 110, 67, 108, 97, 115, 115>>, converted, {}, a, "checkLatinClass throws: ", ", at model.ts:19")
checkLatinClass == heap' \in ApplyTo(Step2, <<heap>>)
Step3(a) ==
  LET s == StepStart(a[1])
      converted == [s |-> s, args |-> <<>>]
  IN FaultActionOf(s, <<99, 104, 101, 99, 107, 65, 115, 116, 114, 97, 108, 65, 110, 99, 101, 115, 116, 111, 114>>, converted, {}, a, "checkAstralAncestor throws: ", ", at model.ts:24")
checkAstralAncestor == heap' \in ApplyTo(Step3, <<heap>>)
Check4(a) ==
  LET converted == [s |-> StepStart(a[1]), args |-> <<>>]
  IN HoldsOf(converted.s, <<99, 108, 97, 115, 115, 78, 97, 109, 101, 115, 82, 101, 110, 100, 101, 114>>, converted.args)
classNamesRender == ApplyTo(Check4, <<heap>>)
InitialSet == ApplyTo(InitialStates, InitialState)
Init == heap \in InitialSet
Next == \/ checkAstralClass
        \/ checkLatinClass
        \/ checkAstralAncestor
Spec == /\ Init
        /\ [][Next]_vars
====