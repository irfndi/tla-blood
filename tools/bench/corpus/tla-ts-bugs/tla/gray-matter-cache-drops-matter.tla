---- MODULE ProgramCode ----
EXTENDS ESRuntime, ESCanonical
CodeBasejclcod4f == 713
Units207 == StringUnits("function")
Units290 == StringUnits("data")
Units935 == StringUnits("first")
Object74j0ustb_3997(s, ctx) ==
  LET o == OrdinaryObjectCreate(s, Intrinsic(s, "ObjectPrototype")) IN
  Ok(o.s, Val(o))
Units1296 == StringUnits("next")
Units1466 == StringUnits("\n")
Units1487 == StringUnits("source")
Units1952 == StringUnits("second")
Units2237 == StringUnits("\"")
Units3665 == StringUnits("yaml")
Units3668 == StringUnits("engines")
Units3676 == StringUnits("stringify")
Units3759 == StringUnits("language")
Units3812 == StringUnits("matter")
Membernve86xys_8171(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units3812, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units3676), TRUE, Empty))
Units3961 == StringUnits("matter.stringify")
Units5743 == StringUnits("tested")
Units5744 == StringUnits("firstMatter")
Units5745 == StringUnits("secondMatter")
Units5746 == StringUnits("secondLanguage")
Units5747 == StringUnits("secondStringify")
Units5748 == StringUnits("checkSecondCall")
Units5749 == StringUnits("conversionChecked")
Units5750 == StringUnits("writesYaml")
Units5751 == StringUnits("checkConversion")
Units5752 == StringUnits("keepsFileProperties")
Declarejclcod4f_7(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units5743, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, False)) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Declarejclcod4f_8(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units5744, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, Str(<<>>))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Declarejclcod4f_9(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units5745, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, Str(<<>>))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Declarejclcod4f_10(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units5746, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, Str(<<>>))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Declarejclcod4f_11(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units5747, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, Str(<<>>))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Ifjclcod4f_12(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units5743, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE IF ToBooleanValue(Val(r)) THEN UpdateEmptyThen(Undefined, Abrupt(r.s, Completion("return", Undefined, Empty))) ELSE Ok(r.s, Undefined)
Units5756 == StringUnits("---\ntitle: Home\n---\nbody")
Declarejclcod4f_13(s, ctx) ==
  LET l1 == Ok(s, LocalReference(1, TRUE, Units1487, TRUE)) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, Str(Units5756))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Units5757 == <<4588, 55407, 15, 17>>
Argumentsxlkiwmgz_276(s, ctx) ==
  LET a1 == LocalValue(s, 1, Units1487) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Calljclcod4f_15(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units3812, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units5757, Val(c), Undefined, Argumentsxlkiwmgz_276(c.s, ctx), Units3812)
Declarejclcod4f_16(s, ctx) ==
  LET l1 == Ok(s, LocalReference(2, TRUE, Units935, TRUE)) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), GetValueThen(Calljclcod4f_15(l1.s, ctx))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Units5758 == <<4588, 55407, 16, 18>>
Calljclcod4f_18(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units3812, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units5758, Val(c), Undefined, Argumentsxlkiwmgz_276(c.s, ctx), Units3812)
Declarejclcod4f_19(s, ctx) ==
  LET l1 == Ok(s, LocalReference(3, TRUE, Units1952, TRUE)) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), GetValueThen(Calljclcod4f_18(l1.s, ctx))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Assignjclcod4f_20(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units5743, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Ok(t.s, True))
MemberValuejclcod4f_21(s, ctx, pos) ==
  LET r == LocalValue(s, 2, Units935) IN IF IsAbrupt(r) THEN r ELSE PropertyValue(r.s, Val(r), Str(Units3812), pos)
Units5759 == <<4588, 55407, 18, 23>>
Units5760 == StringUnits("missing")
Logicaljclcod4f_22(s, ctx) ==
  LET r == MemberValuejclcod4f_21(s, ctx, Units5759) IN IF IsAbrupt(r) THEN r ELSE IF ~IsNullish(Val(r)) THEN r ELSE Ok(r.s, Str(Units5760))
Assignjclcod4f_23(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units5744, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Logicaljclcod4f_22(t.s, ctx))
MemberValuejclcod4f_24(s, ctx, pos) ==
  LET r == LocalValue(s, 3, Units1952) IN IF IsAbrupt(r) THEN r ELSE PropertyValue(r.s, Val(r), Str(Units3812), pos)
Units5761 == <<4588, 55407, 19, 25>>
Logicaljclcod4f_25(s, ctx) ==
  LET r == MemberValuejclcod4f_24(s, ctx, Units5761) IN IF IsAbrupt(r) THEN r ELSE IF ~IsNullish(Val(r)) THEN r ELSE Ok(r.s, Str(Units5760))
Assignjclcod4f_26(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units5745, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Logicaljclcod4f_25(t.s, ctx))
MemberValuejclcod4f_27(s, ctx, pos) ==
  LET r == LocalValue(s, 3, Units1952) IN IF IsAbrupt(r) THEN r ELSE PropertyValue(r.s, Val(r), Str(Units3759), pos)
Units5762 == <<4588, 55407, 20, 27>>
Logicaljclcod4f_28(s, ctx) ==
  LET r == MemberValuejclcod4f_27(s, ctx, Units5762) IN IF IsAbrupt(r) THEN r ELSE IF ~IsNullish(Val(r)) THEN r ELSE Ok(r.s, Str(Units5760))
Assignjclcod4f_29(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units5746, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Logicaljclcod4f_28(t.s, ctx))
Memberjclcod4f_30(s, ctx) ==
  LET r == LocalValue(s, 3, Units1952) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units3676), TRUE, Empty))
Typeofjclcod4f_31(s, ctx) ==
  TypeofThen(Memberjclcod4f_30(s, ctx))
Assignjclcod4f_32(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units5747, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Typeofjclcod4f_31(t.s, ctx))
Statementsjclcod4f_33(s, ctx) ==
  LET q1 == StatementResult(Ifjclcod4f_12(s, ctx), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  LET q2 == StatementResult(Declarejclcod4f_13(q1.s, ctx), Val(q1)) IN IF IsAbrupt(q2) THEN q2 ELSE
  LET q3 == StatementResult(Declarejclcod4f_16(q2.s, ctx), Val(q2)) IN IF IsAbrupt(q3) THEN q3 ELSE
  LET q4 == StatementResult(Declarejclcod4f_19(q3.s, ctx), Val(q3)) IN IF IsAbrupt(q4) THEN q4 ELSE
  LET q5 == StatementResult(Assignjclcod4f_20(q4.s, ctx), Val(q4)) IN IF IsAbrupt(q5) THEN q5 ELSE
  LET q6 == StatementResult(Assignjclcod4f_23(q5.s, ctx), Val(q5)) IN IF IsAbrupt(q6) THEN q6 ELSE
  LET q7 == StatementResult(Assignjclcod4f_26(q6.s, ctx), Val(q6)) IN IF IsAbrupt(q7) THEN q7 ELSE
  LET q8 == StatementResult(Assignjclcod4f_29(q7.s, ctx), Val(q7)) IN IF IsAbrupt(q8) THEN q8 ELSE
  StatementResult(Assignjclcod4f_32(q8.s, ctx), Val(q8))
Bodyjclcod4f_1(s, f, ctx, args) ==
  LET bodyCtx == [ctx EXCEPT !.var = ctx.lex] IN
  Statementsjclcod4f_33(s, bodyCtx)
CodeRecordjclcod4f_1 == [id |-> CodeBasejclcod4f + 1, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 1, 343>>, naming |-> [naming |-> "static", sfi |-> Units5748, inferred |-> Empty], bare |-> TRUE]
Arrowjclcod4f_34(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_1, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_35(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units5748, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_34(l1.s, ctx, Str(Units5748))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Declarejclcod4f_36(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units5749, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, False)) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Declarejclcod4f_37(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units5750, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, False)) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Ifjclcod4f_38(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units5749, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE IF ToBooleanValue(Val(r)) THEN UpdateEmptyThen(Undefined, Abrupt(r.s, Completion("return", Undefined, Empty))) ELSE Ok(r.s, Undefined)
Units5763 == StringUnits("---\ntitle: Book\n---\nIntro")
Declarejclcod4f_39(s, ctx) ==
  LET l1 == Ok(s, LocalReference(1, TRUE, Units1487, TRUE)) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, Str(Units5763))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Units5764 == <<4588, 55407, 30, 17>>
Calljclcod4f_41(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units3812, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units5764, Val(c), Undefined, Argumentsxlkiwmgz_276(c.s, ctx), Units3812)
Declarejclcod4f_42(s, ctx) ==
  LET l1 == Ok(s, LocalReference(2, TRUE, Units935, TRUE)) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), GetValueThen(Calljclcod4f_41(l1.s, ctx))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Assignjclcod4f_43(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units5749, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Ok(t.s, True))
Units5765 == StringUnits("title")
MemberValuejclcod4f_45(s, ctx, pos) ==
  LET r == LocalValue(s, 1, Units290) IN IF IsAbrupt(r) THEN r ELSE PropertyValue(r.s, Val(r), Str(Units5765), pos)
Units5766 == StringUnits("title = \"")
Units5767 == <<4588, 55407, 35, 64>>
Binaryjclcod4f_46(s, ctx) ==
  LET r == Ok(s, Str(Units5766)) IN IF IsAbrupt(r) THEN r ELSE BinaryRightThen(Val(r), "+", MemberValuejclcod4f_45(r.s, ctx, Units5767))
Binaryjclcod4f_47(s, ctx) ==
  LET r == Binaryjclcod4f_46(s, ctx) IN IF IsAbrupt(r) THEN r ELSE BinaryRightThen(Val(r), "+", Ok(r.s, Str(Units2237)))
Bodyjclcod4f_3(s, f, ctx, args) ==
  LET bodyCtx == [ctx EXCEPT !.var = ctx.lex] IN
  LET e == Binaryjclcod4f_47(s, bodyCtx) IN IF IsAbrupt(e) THEN e ELSE Abrupt(e.s, Completion("return", Val(e), Empty))
CodeRecordjclcod4f_3 == [id |-> CodeBasejclcod4f + 3, strict |-> TRUE, kind |-> "normal", length |-> 1, sourceText |-> <<300734575, 601, 638>>, naming |-> [naming |-> "static", sfi |-> Units3676, inferred |-> Empty], bare |-> TRUE]
Arrowjclcod4f_48(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_3, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Objectjclcod4f_49(s, ctx) ==
  LET o == OrdinaryObjectCreate(s, Intrinsic(s, "ObjectPrototype")) IN
  LET p1 == CreateDataThen(Val(o), Str(Units3676), Arrowjclcod4f_48(o.s, ctx, Str(Units3676))) IN IF IsAbrupt(p1) THEN p1 ELSE
  Ok(p1.s, Val(o))
Units5768 == StringUnits("toml")
Objectjclcod4f_50(s, ctx) ==
  LET o == OrdinaryObjectCreate(s, Intrinsic(s, "ObjectPrototype")) IN
  LET p1 == CreateDataThen(Val(o), Str(Units5768), Objectjclcod4f_49(o.s, ctx)) IN IF IsAbrupt(p1) THEN p1 ELSE
  Ok(p1.s, Val(o))
Objectjclcod4f_51(s, ctx) ==
  LET o == OrdinaryObjectCreate(s, Intrinsic(s, "ObjectPrototype")) IN
  LET p1 == CreateDataThen(Val(o), Str(Units3759), Ok(o.s, Str(Units5768))) IN IF IsAbrupt(p1) THEN p1 ELSE
  LET p2 == CreateDataThen(Val(o), Str(Units3668), Objectjclcod4f_50(p1.s, ctx)) IN IF IsAbrupt(p2) THEN p2 ELSE
  Ok(p2.s, Val(o))
Argumentsjclcod4f_52(s, ctx) ==
  LET a1 == Object74j0ustb_3997(s, ctx) IN IF IsAbrupt(a1) THEN a1 ELSE
  LET a2 == Objectjclcod4f_51(a1.s, ctx) IN IF IsAbrupt(a2) THEN a2 ELSE
  Ok(a2.s, <<Val(a1), Val(a2)>>)
Memberjclcod4f_53(s, ctx) ==
  LET r == LocalValue(s, 2, Units935) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units3676), TRUE, Empty))
Units5769 == <<4588, 55407, 33, 24>>
Units5770 == StringUnits("first.stringify")
Calljclcod4f_54(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_53(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units5769, Val(c).f, Val(c).this, Argumentsjclcod4f_52(c.s, ctx), Units5770)
Declarejclcod4f_55(s, ctx) ==
  LET l1 == Ok(s, LocalReference(3, TRUE, Units5768, TRUE)) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), GetValueThen(Calljclcod4f_54(l1.s, ctx))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Units5771 == <<4588, 55407, 37, 18>>
Calljclcod4f_57(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units3812, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units5771, Val(c), Undefined, Argumentsxlkiwmgz_276(c.s, ctx), Units3812)
Declarejclcod4f_58(s, ctx) ==
  LET l1 == Ok(s, LocalReference(4, TRUE, Units1296, TRUE)) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), GetValueThen(Calljclcod4f_57(l1.s, ctx))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Argumentsjclcod4f_60(s, ctx) ==
  LET a1 == LocalValue(s, 4, Units1296) IN IF IsAbrupt(a1) THEN a1 ELSE
  LET a2 == Object74j0ustb_3997(a1.s, ctx) IN IF IsAbrupt(a2) THEN a2 ELSE
  Ok(a2.s, <<Val(a1), Val(a2)>>)
Units5772 == <<4588, 55407, 38, 25>>
Calljclcod4f_62(s, ctx) ==
  LET c == CalleeThen(Membernve86xys_8171(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units5772, Val(c).f, Val(c).this, Argumentsjclcod4f_60(c.s, ctx), Units3961)
Declarejclcod4f_63(s, ctx) ==
  LET l1 == Ok(s, LocalReference(5, TRUE, Units3665, TRUE)) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), GetValueThen(Calljclcod4f_62(l1.s, ctx))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Units5773 == StringUnits("---\ntitle = \"Book\"\n---\nIntro\n")
Binaryjclcod4f_64(s, ctx) ==
  LET r == LocalValue(s, 3, Units5768) IN IF IsAbrupt(r) THEN r ELSE EqualityRightThen(Val(r), "===", Ok(r.s, Str(Units5773)))
Binaryjclcod4f_65(s, ctx) ==
  LET r == LocalValue(s, 1, Units1487) IN IF IsAbrupt(r) THEN r ELSE BinaryRightThen(Val(r), "+", Ok(r.s, Str(Units1466)))
Binaryjclcod4f_66(s, ctx) ==
  LET r == LocalValue(s, 5, Units3665) IN IF IsAbrupt(r) THEN r ELSE EqualityRightThen(Val(r), "===", Binaryjclcod4f_65(r.s, ctx))
Logicaljclcod4f_67(s, ctx) ==
  LET r == Binaryjclcod4f_64(s, ctx) IN IF IsAbrupt(r) THEN r ELSE IF ~ToBooleanValue(Val(r)) THEN r ELSE Binaryjclcod4f_66(r.s, ctx)
Assignjclcod4f_68(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units5750, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Logicaljclcod4f_67(t.s, ctx))
Statementsjclcod4f_69(s, ctx) ==
  LET q1 == StatementResult(Declarejclcod4f_55(s, ctx), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  LET q2 == StatementResult(Declarejclcod4f_58(q1.s, ctx), Val(q1)) IN IF IsAbrupt(q2) THEN q2 ELSE
  LET q3 == StatementResult(Declarejclcod4f_63(q2.s, ctx), Val(q2)) IN IF IsAbrupt(q3) THEN q3 ELSE
  StatementResult(Assignjclcod4f_68(q3.s, ctx), Val(q3))
Declarationsjclcod4f_70(s, ctx) ==
  LET b1 == [s EXCEPT !.frame[3] = Empty] IN
  LET b2 == [b1 EXCEPT !.frame[4] = Empty] IN
  LET b3 == [b2 EXCEPT !.frame[5] = Empty] IN
  b3
Blockjclcod4f_71(s, ctx) ==
  Statementsjclcod4f_69(Declarationsjclcod4f_70(s, ctx), ctx)
Assignjclcod4f_72(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units5750, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Ok(t.s, False))
Statementsjclcod4f_73(s, ctx) ==
  StatementResult(Assignjclcod4f_72(s, ctx), Empty)
Tryjclcod4f_74(s, ctx) ==
  LET r == Blockjclcod4f_71(s, ctx) IN
  LET c == IF r.c.type = "throw" THEN IF IsExiting(r.s) THEN r ELSE Statementsjclcod4f_73(r.s, ctx) ELSE r IN
  UpdateEmptyThen(Undefined, c)
Statementsjclcod4f_75(s, ctx) ==
  LET q1 == StatementResult(Ifjclcod4f_38(s, ctx), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  LET q2 == StatementResult(Declarejclcod4f_39(q1.s, ctx), Val(q1)) IN IF IsAbrupt(q2) THEN q2 ELSE
  LET q3 == StatementResult(Declarejclcod4f_42(q2.s, ctx), Val(q2)) IN IF IsAbrupt(q3) THEN q3 ELSE
  LET q4 == StatementResult(Assignjclcod4f_43(q3.s, ctx), Val(q3)) IN IF IsAbrupt(q4) THEN q4 ELSE
  StatementResult(Tryjclcod4f_74(q4.s, ctx), Val(q4))
Bodyjclcod4f_2(s, f, ctx, args) ==
  LET bodyCtx == [ctx EXCEPT !.var = ctx.lex] IN
  Statementsjclcod4f_75(s, bodyCtx)
CodeRecordjclcod4f_2 == [id |-> CodeBasejclcod4f + 2, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 344, 860>>, naming |-> [naming |-> "static", sfi |-> Units5751, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_76(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_2, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_77(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units5751, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_76(l1.s, ctx, Str(Units5751))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Unaryjclcod4f_78(s, ctx) ==
  UnaryThen("!", IdentifierValue(s, ctx.lex, Units5749, TRUE, <<>>))
Logicaljclcod4f_79(s, ctx) ==
  LET r == Unaryjclcod4f_78(s, ctx) IN IF IsAbrupt(r) THEN r ELSE IF ToBooleanValue(Val(r)) THEN r ELSE IdentifierValue(r.s, ctx.lex, Units5750, TRUE, <<>>)
Unaryjclcod4f_80(s, ctx) ==
  UnaryThen("!", IdentifierValue(s, ctx.lex, Units5743, TRUE, <<>>))
Binaryjclcod4f_81(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units5745, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE EqualityRightThen(Val(r), "===", IdentifierValue(r.s, ctx.lex, Units5744, TRUE, <<>>))
Binaryjclcod4f_82(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units5746, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE EqualityRightThen(Val(r), "===", Ok(r.s, Str(Units3665)))
Logicaljclcod4f_83(s, ctx) ==
  LET r == Binaryjclcod4f_81(s, ctx) IN IF IsAbrupt(r) THEN r ELSE IF ~ToBooleanValue(Val(r)) THEN r ELSE Binaryjclcod4f_82(r.s, ctx)
Binaryjclcod4f_84(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units5747, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE EqualityRightThen(Val(r), "===", Ok(r.s, Str(Units207)))
Logicaljclcod4f_85(s, ctx) ==
  LET r == Logicaljclcod4f_83(s, ctx) IN IF IsAbrupt(r) THEN r ELSE IF ~ToBooleanValue(Val(r)) THEN r ELSE Binaryjclcod4f_84(r.s, ctx)
Logicaljclcod4f_86(s, ctx) ==
  LET r == Unaryjclcod4f_80(s, ctx) IN IF IsAbrupt(r) THEN r ELSE IF ToBooleanValue(Val(r)) THEN r ELSE Logicaljclcod4f_85(r.s, ctx)
Logicaljclcod4f_87(s, ctx) ==
  LET r == Logicaljclcod4f_79(s, ctx) IN IF IsAbrupt(r) THEN r ELSE IF ~ToBooleanValue(Val(r)) THEN r ELSE Logicaljclcod4f_86(r.s, ctx)
CodeRecordjclcod4f_4 == [id |-> CodeBasejclcod4f + 4, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 861, 1014>>, naming |-> [naming |-> "static", sfi |-> Units5752, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_88(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_4, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_89(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units5752, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_88(l1.s, ctx, Str(Units5752))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Codejclcod4f_1(s, f, ctx, args) ==
  LET r == Bodyjclcod4f_1([s EXCEPT !.frame = <<Empty, Empty, Empty>>], f, ctx, args) IN [r EXCEPT !.s.frame = s.frame]
Codejclcod4f_2(s, f, ctx, args) ==
  LET r == Bodyjclcod4f_2([s EXCEPT !.frame = <<Empty, Empty, Empty, Empty, Empty>>], f, ctx, args) IN [r EXCEPT !.s.frame = s.frame]
Codejclcod4f_3(s, f, ctx, args) ==
  LET r == Bodyjclcod4f_3([s EXCEPT !.frame = <<Arg(args, 1)>>], f, ctx, args) IN [r EXCEPT !.s.frame = s.frame]
Codejclcod4f_4(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  LET e == Logicaljclcod4f_87(i.s, i.ctx) IN IF IsAbrupt(e) THEN e ELSE Abrupt(e.s, Completion("return", Val(e), Empty))
VARIABLE heap
vars == <<heap>>
Step1(a) ==
  LET s == StepStart(a[1])
      converted == [s |-> s, args |-> <<>>]
  IN FaultActionOf(s, <<99, 104, 101, 99, 107, 83, 101, 99, 111, 110, 100, 67, 97, 108, 108>>, converted, {}, a, "checkSecondCall throws: ", ", at model.ts:12")
checkSecondCall == heap' \in ApplyTo(Step1, <<heap>>)
Step2(a) ==
  LET s == StepStart(a[1])
      converted == [s |-> s, args |-> <<>>]
  IN FaultActionOf(s, <<99, 104, 101, 99, 107, 67, 111, 110, 118, 101, 114, 115, 105, 111, 110>>, converted, {}, a, "checkConversion throws: ", ", at model.ts:27")
checkConversion == heap' \in ApplyTo(Step2, <<heap>>)
Check3(a) ==
  LET converted == [s |-> StepStart(a[1]), args |-> <<>>]
  IN HoldsOf(converted.s, <<107, 101, 101, 112, 115, 70, 105, 108, 101, 80, 114, 111, 112, 101, 114, 116, 105, 101, 115>>, converted.args)
keepsFileProperties == ApplyTo(Check3, <<heap>>)
InitialSet == ApplyTo(InitialStates, InitialState)
Init == heap \in InitialSet
Next == \/ checkSecondCall
        \/ checkConversion
Spec == /\ Init
        /\ [][Next]_vars
====