---- MODULE ProgramCode ----
EXTENDS ESRuntime, ESCanonical
CodeBasejclcod4f == 1395
Units564 == StringUnits("length")
Units972 == StringUnits("create")
Units1213 == StringUnits("TextDocument")
Units1299 == StringUnits("number")
Units9 == StringUnits("undefined")
Units1386 == StringUnits("red")
Units1387 == StringUnits("green")
Units1388 == StringUnits("blue")
Units1402 == StringUnits("color")
Units2011 == StringUnits("css")
Units2524 == StringUnits("document")
Units3589 == StringUnits(" ")
Units3798 == StringUnits("none")
Units3335 == StringUnits("types")
Memberm4z0znr2_468(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units2633, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units3930), TRUE, Empty))
Units3932 == StringUnits("Math.round")
Units5909 == StringUnits("CSSNavigation")
Units6117 == StringUnits("findDocumentColors")
Units6981 == StringUnits("Parser")
Units7214 == StringUnits("parseStylesheet")
Units10719 == StringUnits("percent")
Units10720 == StringUnits("didCheckPercentChroma")
Units10721 == StringUnits("didCheckNumberChroma")
Units10722 == StringUnits("parser")
Units10723 == StringUnits("navigation")
Units10724 == StringUnits("getFirstColor")
Units10725 == StringUnits("checkPercentChroma")
Units10726 == StringUnits("checkNumberChroma")
Units10727 == StringUnits("chromaPercentIsOf150")
Declarejclcod4f_2(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units10719, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, Str(<<>>))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Declarejclcod4f_3(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units1299, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, Str(<<>>))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Declarejclcod4f_4(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units10720, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, False)) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Declarejclcod4f_5(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units10721, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, False)) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Units10728 == StringUnits("parserModule")
MemberValuejclcod4f_6(s, ctx, pos) ==
  LET r == IdentifierValue(s, ctx.lex, Units10728, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE PropertyValue(r.s, Val(r), Str(Units6981), pos)
Units10729 == <<4588, 55407, 10, 33>>
Units10730 == <<4588, 55407, 10, 16>>
Units10731 == StringUnits("parserModule.Parser")
Newjclcod4f_7(s, ctx) ==
  LET r == MemberValuejclcod4f_6(s, ctx, Units10729) IN IF IsAbrupt(r) THEN r ELSE NewNamedAt(Units10730, Val(r), Ok(r.s, <<>>), Units10731)
Declarejclcod4f_8(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units10722, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Newjclcod4f_7(l1.s, ctx)) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Units10732 == StringUnits("navigationModule")
MemberValuejclcod4f_9(s, ctx, pos) ==
  LET r == IdentifierValue(s, ctx.lex, Units10732, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE PropertyValue(r.s, Val(r), Str(Units5909), pos)
Argumentsjclcod4f_10(s, ctx) ==
  LET a1 == IdentifierValue(s, ctx.lex, Units9, TRUE, <<>>) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1), False>>)
Units10733 == <<4588, 55407, 11, 41>>
Units10734 == <<4588, 55407, 11, 20>>
Units10735 == StringUnits("navigationModule.CSSNavigation")
Newjclcod4f_11(s, ctx) ==
  LET r == MemberValuejclcod4f_9(s, ctx, Units10733) IN IF IsAbrupt(r) THEN r ELSE NewNamedAt(Units10734, Val(r), Argumentsjclcod4f_10(r.s, ctx), Units10735)
Declarejclcod4f_12(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units10723, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Newjclcod4f_11(l1.s, ctx)) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Units10736 == StringUnits("file:///site/main.css")
Argumentsjclcod4f_13(s, ctx) ==
  LET a4 == LocalValue(s, 1, Units2011) IN IF IsAbrupt(a4) THEN a4 ELSE
  Ok(a4.s, <<Str(Units10736), Str(Units2011), Num([k |-> "int", neg |-> FALSE, i |-> 0, m |-> <<>>, e |-> 0]), Val(a4)>>)
MemberValuejclcod4f_14(s, ctx, pos) ==
  LET r == IdentifierValue(s, ctx.lex, Units3335, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE PropertyValue(r.s, Val(r), Str(Units1213), pos)
Units10737 == <<4588, 55407, 14, 26>>
Memberjclcod4f_15(s, ctx) ==
  LET r == MemberValuejclcod4f_14(s, ctx, Units10737) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units972), TRUE, Empty))
Units10738 == <<4588, 55407, 14, 39>>
Units10739 == StringUnits("types.TextDocument.create")
Calljclcod4f_16(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_15(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units10738, Val(c).f, Val(c).this, Argumentsjclcod4f_13(c.s, ctx), Units10739)
Declarejclcod4f_17(s, ctx) ==
  LET l1 == Ok(s, LocalReference(2, TRUE, Units2524, TRUE)) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), GetValueThen(Calljclcod4f_16(l1.s, ctx))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Argumentsjclcod4f_18(s, ctx) ==
  LET a1 == LocalValue(s, 2, Units2524) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Memberjclcod4f_19(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units10722, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units7214), TRUE, Empty))
Units10740 == <<4588, 55407, 15, 64>>
Units10741 == StringUnits("parser.parseStylesheet")
Calljclcod4f_20(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_19(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units10740, Val(c).f, Val(c).this, Argumentsjclcod4f_18(c.s, ctx), Units10741)
Argumentsjclcod4f_21(s, ctx) ==
  LET a1 == LocalValue(s, 2, Units2524) IN IF IsAbrupt(a1) THEN a1 ELSE
  LET a2 == GetValueThen(Calljclcod4f_20(a1.s, ctx)) IN IF IsAbrupt(a2) THEN a2 ELSE
  Ok(a2.s, <<Val(a1), Val(a2)>>)
Memberjclcod4f_22(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units10723, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units6117), TRUE, Empty))
Units10742 == <<4588, 55407, 15, 28>>
Units10743 == StringUnits("navigation.findDocumentColors")
Calljclcod4f_23(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_22(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units10742, Val(c).f, Val(c).this, Argumentsjclcod4f_21(c.s, ctx), Units10743)
Units10744 == StringUnits("found")
Declarejclcod4f_24(s, ctx) ==
  LET l1 == Ok(s, LocalReference(3, TRUE, Units10744, TRUE)) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), GetValueThen(Calljclcod4f_23(l1.s, ctx))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
MemberValuejclcod4f_25(s, ctx, pos) ==
  LET r == LocalValue(s, 3, Units10744) IN IF IsAbrupt(r) THEN r ELSE PropertyValue(r.s, Val(r), Str(Units564), pos)
Units10745 == <<4588, 55407, 16, 13>>
Binaryjclcod4f_26(s, ctx) ==
  LET r == MemberValuejclcod4f_25(s, ctx, Units10745) IN IF IsAbrupt(r) THEN r ELSE EqualityRightThen(Val(r), "===", Ok(r.s, Num([k |-> "int", neg |-> FALSE, i |-> 0, m |-> <<>>, e |-> 0])))
Ifjclcod4f_27(s, ctx) ==
  LET r == Binaryjclcod4f_26(s, ctx) IN IF IsAbrupt(r) THEN r ELSE IF ToBooleanValue(Val(r)) THEN UpdateEmptyThen(Undefined, ReturnValueThen(Ok(r.s, Str(Units3798)))) ELSE Ok(r.s, Undefined)
Memberjclcod4f_28(s, ctx) ==
  LET r == LocalValue(s, 3, Units10744) IN IF IsAbrupt(r) THEN r ELSE MemberKeyThen(Val(r), TRUE, Ok(r.s, Num([k |-> "int", neg |-> FALSE, i |-> 0, m |-> <<>>, e |-> 0])))
MemberValuejclcod4f_29(s, ctx, pos) ==
  LET r == GetValueThen(Memberjclcod4f_28(s, ctx)) IN IF IsAbrupt(r) THEN r ELSE PropertyValue(r.s, Val(r), Str(Units1402), pos)
Units10746 == <<4588, 55407, 17, 26>>
Declarejclcod4f_30(s, ctx) ==
  LET l1 == Ok(s, LocalReference(4, TRUE, Units1402, TRUE)) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), MemberValuejclcod4f_29(l1.s, ctx, Units10746)) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
MemberValuejclcod4f_31(s, ctx, pos) ==
  LET r == LocalValue(s, 4, Units1402) IN IF IsAbrupt(r) THEN r ELSE PropertyValue(r.s, Val(r), Str(Units1386), pos)
Units10747 == <<4588, 55407, 18, 30>>
Binaryjclcod4f_32(s, ctx) ==
  LET r == MemberValuejclcod4f_31(s, ctx, Units10747) IN IF IsAbrupt(r) THEN r ELSE BinaryRightThen(Val(r), "*", Ok(r.s, Num([k |-> "int", neg |-> FALSE, i |-> 255, m |-> <<>>, e |-> 0])))
Argumentsjclcod4f_33(s, ctx) ==
  LET a1 == Binaryjclcod4f_32(s, ctx) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units10748 == <<4588, 55407, 18, 18>>
Calljclcod4f_35(s, ctx) ==
  LET c == CalleeThen(Memberm4z0znr2_468(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units10748, Val(c).f, Val(c).this, Argumentsjclcod4f_33(c.s, ctx), Units3932)
MemberValuejclcod4f_36(s, ctx, pos) ==
  LET r == LocalValue(s, 4, Units1402) IN IF IsAbrupt(r) THEN r ELSE PropertyValue(r.s, Val(r), Str(Units1387), pos)
Units10749 == <<4588, 55407, 18, 61>>
Binaryjclcod4f_37(s, ctx) ==
  LET r == MemberValuejclcod4f_36(s, ctx, Units10749) IN IF IsAbrupt(r) THEN r ELSE BinaryRightThen(Val(r), "*", Ok(r.s, Num([k |-> "int", neg |-> FALSE, i |-> 255, m |-> <<>>, e |-> 0])))
Argumentsjclcod4f_38(s, ctx) ==
  LET a1 == Binaryjclcod4f_37(s, ctx) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units10750 == <<4588, 55407, 18, 49>>
Calljclcod4f_40(s, ctx) ==
  LET c == CalleeThen(Memberm4z0znr2_468(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units10750, Val(c).f, Val(c).this, Argumentsjclcod4f_38(c.s, ctx), Units3932)
MemberValuejclcod4f_41(s, ctx, pos) ==
  LET r == LocalValue(s, 4, Units1402) IN IF IsAbrupt(r) THEN r ELSE PropertyValue(r.s, Val(r), Str(Units1388), pos)
Units10751 == <<4588, 55407, 18, 94>>
Binaryjclcod4f_42(s, ctx) ==
  LET r == MemberValuejclcod4f_41(s, ctx, Units10751) IN IF IsAbrupt(r) THEN r ELSE BinaryRightThen(Val(r), "*", Ok(r.s, Num([k |-> "int", neg |-> FALSE, i |-> 255, m |-> <<>>, e |-> 0])))
Argumentsjclcod4f_43(s, ctx) ==
  LET a1 == Binaryjclcod4f_42(s, ctx) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units10752 == <<4588, 55407, 18, 82>>
Calljclcod4f_45(s, ctx) ==
  LET c == CalleeThen(Memberm4z0znr2_468(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units10752, Val(c).f, Val(c).this, Argumentsjclcod4f_43(c.s, ctx), Units3932)
Templatejclcod4f_46(s, ctx) ==
  LET t1v == GetValueThen(Calljclcod4f_35(s, ctx)) IN IF IsAbrupt(t1v) THEN t1v ELSE
  LET t1 == ToStr(t1v.s, Val(t1v)) IN IF IsAbrupt(t1) THEN t1 ELSE
  LET t1m == BinaryRightThen(Val(t1), "+", Ok(t1.s, Str(Units3589))) IN IF IsAbrupt(t1m) THEN t1m ELSE
  LET t2v == GetValueThen(Calljclcod4f_40(t1m.s, ctx)) IN IF IsAbrupt(t2v) THEN t2v ELSE
  LET t2 == ToStr(t2v.s, Val(t2v)) IN IF IsAbrupt(t2) THEN t2 ELSE
  LET t2j == BinaryRightThen(Val(t1m), "+", t2) IN IF IsAbrupt(t2j) THEN t2j ELSE
  LET t2m == BinaryRightThen(Val(t2j), "+", Ok(t2j.s, Str(Units3589))) IN IF IsAbrupt(t2m) THEN t2m ELSE
  LET t3v == GetValueThen(Calljclcod4f_45(t2m.s, ctx)) IN IF IsAbrupt(t3v) THEN t3v ELSE
  LET t3 == ToStr(t3v.s, Val(t3v)) IN IF IsAbrupt(t3) THEN t3 ELSE
  LET t3j == BinaryRightThen(Val(t2m), "+", t3) IN IF IsAbrupt(t3j) THEN t3j ELSE
  t3j
Statementsjclcod4f_47(s, ctx) ==
  LET q1 == StatementResult(Declarejclcod4f_17(s, ctx), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  LET q2 == StatementResult(Declarejclcod4f_24(q1.s, ctx), Val(q1)) IN IF IsAbrupt(q2) THEN q2 ELSE
  LET q3 == StatementResult(Ifjclcod4f_27(q2.s, ctx), Val(q2)) IN IF IsAbrupt(q3) THEN q3 ELSE
  LET q4 == StatementResult(Declarejclcod4f_30(q3.s, ctx), Val(q3)) IN IF IsAbrupt(q4) THEN q4 ELSE
  StatementResult(ReturnValueThen(Templatejclcod4f_46(q4.s, ctx)), Val(q4))
Bodyjclcod4f_1(s, f, ctx, args) ==
  LET bodyCtx == [ctx EXCEPT !.var = ctx.lex] IN
  Statementsjclcod4f_47(s, bodyCtx)
CodeRecordjclcod4f_1 == [id |-> CodeBasejclcod4f + 1, strict |-> TRUE, kind |-> "normal", length |-> 1, sourceText |-> <<300734575, 1, 378>>, naming |-> [naming |-> "static", sfi |-> Units10724, inferred |-> Empty], bare |-> TRUE]
Arrowjclcod4f_48(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_1, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_49(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units10724, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_48(l1.s, ctx, Str(Units10724))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Assignjclcod4f_50(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units10720, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Ok(t.s, True))
Units10753 == <<4588, 55407, 23, 13>>
Units10754 == StringUnits("a { color: lch(50% 50% 40) }")
Calljclcod4f_51(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units10724, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units10753, Val(c), Undefined, Ok(c.s, <<Str(Units10754)>>), Units10724)
Assignjclcod4f_52(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units10719, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), GetValueThen(Calljclcod4f_51(t.s, ctx)))
Statementsjclcod4f_53(s, ctx) ==
  LET q1 == StatementResult(Assignjclcod4f_50(s, ctx), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  StatementResult(Assignjclcod4f_52(q1.s, ctx), Val(q1))
CodeRecordjclcod4f_2 == [id |-> CodeBasejclcod4f + 2, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 379, 478>>, naming |-> [naming |-> "static", sfi |-> Units10725, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_54(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_2, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_55(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units10725, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_54(l1.s, ctx, Str(Units10725))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Assignjclcod4f_56(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units10721, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Ok(t.s, True))
Units10755 == <<4588, 55407, 28, 12>>
Units10756 == StringUnits("a { color: lch(50% 75 40) }")
Calljclcod4f_57(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units10724, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units10755, Val(c), Undefined, Ok(c.s, <<Str(Units10756)>>), Units10724)
Assignjclcod4f_58(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units1299, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), GetValueThen(Calljclcod4f_57(t.s, ctx)))
Statementsjclcod4f_59(s, ctx) ==
  LET q1 == StatementResult(Assignjclcod4f_56(s, ctx), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  StatementResult(Assignjclcod4f_58(q1.s, ctx), Val(q1))
CodeRecordjclcod4f_3 == [id |-> CodeBasejclcod4f + 3, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 479, 575>>, naming |-> [naming |-> "static", sfi |-> Units10726, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_60(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_3, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_61(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units10726, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_60(l1.s, ctx, Str(Units10726))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Unaryjclcod4f_62(s, ctx) ==
  UnaryThen("!", IdentifierValue(s, ctx.lex, Units10720, TRUE, <<>>))
Units10757 == StringUnits("215 65 39")
Binaryjclcod4f_63(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units10719, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE EqualityRightThen(Val(r), "===", Ok(r.s, Str(Units10757)))
Logicaljclcod4f_64(s, ctx) ==
  LET r == Unaryjclcod4f_62(s, ctx) IN IF IsAbrupt(r) THEN r ELSE IF ToBooleanValue(Val(r)) THEN r ELSE Binaryjclcod4f_63(r.s, ctx)
Unaryjclcod4f_65(s, ctx) ==
  UnaryThen("!", IdentifierValue(s, ctx.lex, Units10721, TRUE, <<>>))
Binaryjclcod4f_66(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units1299, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE EqualityRightThen(Val(r), "===", Ok(r.s, Str(Units10757)))
Logicaljclcod4f_67(s, ctx) ==
  LET r == Unaryjclcod4f_65(s, ctx) IN IF IsAbrupt(r) THEN r ELSE IF ToBooleanValue(Val(r)) THEN r ELSE Binaryjclcod4f_66(r.s, ctx)
Logicaljclcod4f_68(s, ctx) ==
  LET r == Logicaljclcod4f_64(s, ctx) IN IF IsAbrupt(r) THEN r ELSE IF ~ToBooleanValue(Val(r)) THEN r ELSE Logicaljclcod4f_67(r.s, ctx)
CodeRecordjclcod4f_4 == [id |-> CodeBasejclcod4f + 4, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 576, 689>>, naming |-> [naming |-> "static", sfi |-> Units10727, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_69(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_4, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_70(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units10727, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_69(l1.s, ctx, Str(Units10727))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Codejclcod4f_1(s, f, ctx, args) ==
  LET r == Bodyjclcod4f_1([s EXCEPT !.frame = <<Arg(args, 1), Empty, Empty, Empty>>], f, ctx, args) IN [r EXCEPT !.s.frame = s.frame]
Codejclcod4f_2(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  Statementsjclcod4f_53(i.s, i.ctx)
Codejclcod4f_3(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  Statementsjclcod4f_59(i.s, i.ctx)
Codejclcod4f_4(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  LET e == Logicaljclcod4f_68(i.s, i.ctx) IN IF IsAbrupt(e) THEN e ELSE Abrupt(e.s, Completion("return", Val(e), Empty))
VARIABLE heap
vars == <<heap>>
Step1(a) ==
  LET s == StepStart(a[1])
      converted == [s |-> s, args |-> <<>>]
  IN FaultActionOf(s, <<99, 104, 101, 99, 107, 80, 101, 114, 99, 101, 110, 116, 67, 104, 114, 111, 109, 97>>, converted, {}, a, "checkPercentChroma throws: ", ", at model.ts:21")
checkPercentChroma == heap' \in ApplyTo(Step1, <<heap>>)
Step2(a) ==
  LET s == StepStart(a[1])
      converted == [s |-> s, args |-> <<>>]
  IN FaultActionOf(s, <<99, 104, 101, 99, 107, 78, 117, 109, 98, 101, 114, 67, 104, 114, 111, 109, 97>>, converted, {}, a, "checkNumberChroma throws: ", ", at model.ts:26")
checkNumberChroma == heap' \in ApplyTo(Step2, <<heap>>)
Check3(a) ==
  LET converted == [s |-> StepStart(a[1]), args |-> <<>>]
  IN HoldsOf(converted.s, <<99, 104, 114, 111, 109, 97, 80, 101, 114, 99, 101, 110, 116, 73, 115, 79, 102, 49, 53, 48>>, converted.args)
chromaPercentIsOf150 == ApplyTo(Check3, <<heap>>)
InitialSet == ApplyTo(InitialStates, InitialState)
Init == heap \in InitialSet
Next == \/ checkPercentChroma
        \/ checkNumberChroma
Spec == /\ Init
        /\ [][Next]_vars
====