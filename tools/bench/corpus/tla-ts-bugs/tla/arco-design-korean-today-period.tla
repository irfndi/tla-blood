---- MODULE ProgramCode ----
EXTENDS ESRuntime, ESCanonical
CodeBasejclcod4f == 68
Units15 == StringUnits("Calendar")
Units94 == StringUnits("String")
Units97 == StringUnits("length")
Units203 == StringUnits("locale")
Units659 == StringUnits("today")
Units683 == StringUnits("now")
Units767 == StringUnits("DatePicker")
Units780 == StringUnits("tested")
Units781 == StringUnits("result")
Units782 == StringUnits("expected")
Units783 == StringUnits("currentDay")
Units784 == StringUnits("pickerDay")
Units785 == StringUnits("currentMoment")
Units786 == StringUnits("matchesTimeSpan")
Declarejclcod4f_2(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units780, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, False)) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Declarejclcod4f_3(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units781, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, Str(<<>>))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Declarejclcod4f_4(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units782, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, Str(<<>>))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Assignjclcod4f_5(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units780, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Ok(t.s, True))
MemberValuejclcod4f_6(s, ctx, pos) ==
  LET r == IdentifierValue(s, ctx.lex, Units203, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE PropertyValue(r.s, Val(r), Str(Units15), pos)
Units787 == <<4588, 55407, 9, 24>>
MemberValuejclcod4f_7(s, ctx, pos) ==
  LET r == MemberValuejclcod4f_6(s, ctx, Units787) IN IF IsAbrupt(r) THEN r ELSE PropertyValue(r.s, Val(r), Str(Units659), pos)
Units788 == StringUnits("label")
Units789 == <<4588, 55407, 9, 33>>
Declarejclcod4f_8(s, ctx) ==
  LET l1 == Ok(s, LocalReference(1, TRUE, Units788, TRUE)) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), MemberValuejclcod4f_7(l1.s, ctx, Units789)) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Units790 == StringUnits("charCodeAt")
Memberjclcod4f_9(s, ctx) ==
  LET r == LocalValue(s, 1, Units788) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units790), TRUE, Empty))
Units791 == <<4588, 55407, 10, 25>>
Units792 == StringUnits("label.charCodeAt")
Calljclcod4f_10(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_9(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units791, Val(c).f, Val(c).this, Ok(c.s, <<Num([k |-> "int", neg |-> FALSE, i |-> 0, m |-> <<>>, e |-> 0])>>), Units792)
Argumentsjclcod4f_11(s, ctx) ==
  LET a1 == GetValueThen(Calljclcod4f_10(s, ctx)) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units793 == <<4588, 55407, 10, 12>>
Calljclcod4f_12(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units94, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units793, Val(c), Undefined, Argumentsjclcod4f_11(c.s, ctx), Units94)
Units794 == StringUnits(",")
Binaryjclcod4f_13(s, ctx) ==
  LET r == GetValueThen(Calljclcod4f_12(s, ctx)) IN IF IsAbrupt(r) THEN r ELSE BinaryRightThen(Val(r), "+", Ok(r.s, Str(Units794)))
Units795 == <<4588, 55407, 10, 61>>
Calljclcod4f_15(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_9(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units795, Val(c).f, Val(c).this, Ok(c.s, <<Num([k |-> "int", neg |-> FALSE, i |-> 1, m |-> <<>>, e |-> 0])>>), Units792)
Argumentsjclcod4f_16(s, ctx) ==
  LET a1 == GetValueThen(Calljclcod4f_15(s, ctx)) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units796 == <<4588, 55407, 10, 48>>
Calljclcod4f_17(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units94, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units796, Val(c), Undefined, Argumentsjclcod4f_16(c.s, ctx), Units94)
Binaryjclcod4f_18(s, ctx) ==
  LET r == Binaryjclcod4f_13(s, ctx) IN IF IsAbrupt(r) THEN r ELSE BinaryRightThen(Val(r), "+", GetValueThen(Calljclcod4f_17(r.s, ctx)))
Binaryjclcod4f_19(s, ctx) ==
  LET r == Binaryjclcod4f_18(s, ctx) IN IF IsAbrupt(r) THEN r ELSE BinaryRightThen(Val(r), "+", Ok(r.s, Str(Units794)))
MemberValuejclcod4f_20(s, ctx, pos) ==
  LET r == LocalValue(s, 1, Units788) IN IF IsAbrupt(r) THEN r ELSE PropertyValue(r.s, Val(r), Str(Units97), pos)
Units797 == <<4588, 55407, 10, 97>>
Argumentsjclcod4f_21(s, ctx) ==
  LET a1 == MemberValuejclcod4f_20(s, ctx, Units797) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units798 == <<4588, 55407, 10, 84>>
Calljclcod4f_22(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units94, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units798, Val(c), Undefined, Argumentsjclcod4f_21(c.s, ctx), Units94)
Binaryjclcod4f_23(s, ctx) ==
  LET r == Binaryjclcod4f_19(s, ctx) IN IF IsAbrupt(r) THEN r ELSE BinaryRightThen(Val(r), "+", GetValueThen(Calljclcod4f_22(r.s, ctx)))
Assignjclcod4f_24(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units781, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Binaryjclcod4f_23(t.s, ctx))
Units799 == StringUnits("50724,45720,2")
Assignjclcod4f_25(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units782, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Ok(t.s, Str(Units799)))
Statementsjclcod4f_26(s, ctx) ==
  LET q1 == StatementResult(Assignjclcod4f_5(s, ctx), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  LET q2 == StatementResult(Declarejclcod4f_8(q1.s, ctx), Val(q1)) IN IF IsAbrupt(q2) THEN q2 ELSE
  LET q3 == StatementResult(Assignjclcod4f_24(q2.s, ctx), Val(q2)) IN IF IsAbrupt(q3) THEN q3 ELSE
  StatementResult(Assignjclcod4f_25(q3.s, ctx), Val(q3))
Bodyjclcod4f_1(s, f, ctx, args) ==
  LET bodyCtx == [ctx EXCEPT !.var = ctx.lex] IN
  Statementsjclcod4f_26(s, bodyCtx)
CodeRecordjclcod4f_1 == [id |-> CodeBasejclcod4f + 1, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 1, 200>>, naming |-> [naming |-> "static", sfi |-> Units783, inferred |-> Empty], bare |-> TRUE]
Arrowjclcod4f_27(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_1, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_28(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units783, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_27(l1.s, ctx, Str(Units783))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
MemberValuejclcod4f_30(s, ctx, pos) ==
  LET r == IdentifierValue(s, ctx.lex, Units203, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE PropertyValue(r.s, Val(r), Str(Units767), pos)
Units800 == <<4588, 55407, 16, 24>>
MemberValuejclcod4f_31(s, ctx, pos) ==
  LET r == MemberValuejclcod4f_30(s, ctx, Units800) IN IF IsAbrupt(r) THEN r ELSE PropertyValue(r.s, Val(r), Str(Units659), pos)
Units801 == <<4588, 55407, 16, 35>>
Declarejclcod4f_32(s, ctx) ==
  LET l1 == Ok(s, LocalReference(1, TRUE, Units788, TRUE)) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), MemberValuejclcod4f_31(l1.s, ctx, Units801)) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Units802 == <<4588, 55407, 17, 25>>
Calljclcod4f_34(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_9(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units802, Val(c).f, Val(c).this, Ok(c.s, <<Num([k |-> "int", neg |-> FALSE, i |-> 0, m |-> <<>>, e |-> 0])>>), Units792)
Argumentsjclcod4f_35(s, ctx) ==
  LET a1 == GetValueThen(Calljclcod4f_34(s, ctx)) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units803 == <<4588, 55407, 17, 12>>
Calljclcod4f_36(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units94, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units803, Val(c), Undefined, Argumentsjclcod4f_35(c.s, ctx), Units94)
Binaryjclcod4f_37(s, ctx) ==
  LET r == GetValueThen(Calljclcod4f_36(s, ctx)) IN IF IsAbrupt(r) THEN r ELSE BinaryRightThen(Val(r), "+", Ok(r.s, Str(Units794)))
Units804 == <<4588, 55407, 17, 61>>
Calljclcod4f_39(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_9(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units804, Val(c).f, Val(c).this, Ok(c.s, <<Num([k |-> "int", neg |-> FALSE, i |-> 1, m |-> <<>>, e |-> 0])>>), Units792)
Argumentsjclcod4f_40(s, ctx) ==
  LET a1 == GetValueThen(Calljclcod4f_39(s, ctx)) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units805 == <<4588, 55407, 17, 48>>
Calljclcod4f_41(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units94, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units805, Val(c), Undefined, Argumentsjclcod4f_40(c.s, ctx), Units94)
Binaryjclcod4f_42(s, ctx) ==
  LET r == Binaryjclcod4f_37(s, ctx) IN IF IsAbrupt(r) THEN r ELSE BinaryRightThen(Val(r), "+", GetValueThen(Calljclcod4f_41(r.s, ctx)))
Binaryjclcod4f_43(s, ctx) ==
  LET r == Binaryjclcod4f_42(s, ctx) IN IF IsAbrupt(r) THEN r ELSE BinaryRightThen(Val(r), "+", Ok(r.s, Str(Units794)))
Units806 == <<4588, 55407, 17, 97>>
Argumentsjclcod4f_45(s, ctx) ==
  LET a1 == MemberValuejclcod4f_20(s, ctx, Units806) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units807 == <<4588, 55407, 17, 84>>
Calljclcod4f_46(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units94, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units807, Val(c), Undefined, Argumentsjclcod4f_45(c.s, ctx), Units94)
Binaryjclcod4f_47(s, ctx) ==
  LET r == Binaryjclcod4f_43(s, ctx) IN IF IsAbrupt(r) THEN r ELSE BinaryRightThen(Val(r), "+", GetValueThen(Calljclcod4f_46(r.s, ctx)))
Assignjclcod4f_48(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units781, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Binaryjclcod4f_47(t.s, ctx))
Statementsjclcod4f_50(s, ctx) ==
  LET q1 == StatementResult(Assignjclcod4f_5(s, ctx), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  LET q2 == StatementResult(Declarejclcod4f_32(q1.s, ctx), Val(q1)) IN IF IsAbrupt(q2) THEN q2 ELSE
  LET q3 == StatementResult(Assignjclcod4f_48(q2.s, ctx), Val(q2)) IN IF IsAbrupt(q3) THEN q3 ELSE
  StatementResult(Assignjclcod4f_25(q3.s, ctx), Val(q3))
Bodyjclcod4f_2(s, f, ctx, args) ==
  LET bodyCtx == [ctx EXCEPT !.var = ctx.lex] IN
  Statementsjclcod4f_50(s, bodyCtx)
CodeRecordjclcod4f_2 == [id |-> CodeBasejclcod4f + 2, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 201, 402>>, naming |-> [naming |-> "static", sfi |-> Units784, inferred |-> Empty], bare |-> TRUE]
Arrowjclcod4f_51(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_2, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_52(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units784, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_51(l1.s, ctx, Str(Units784))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Units808 == <<4588, 55407, 23, 24>>
MemberValuejclcod4f_55(s, ctx, pos) ==
  LET r == MemberValuejclcod4f_30(s, ctx, Units808) IN IF IsAbrupt(r) THEN r ELSE PropertyValue(r.s, Val(r), Str(Units683), pos)
Units809 == <<4588, 55407, 23, 35>>
Declarejclcod4f_56(s, ctx) ==
  LET l1 == Ok(s, LocalReference(1, TRUE, Units788, TRUE)) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), MemberValuejclcod4f_55(l1.s, ctx, Units809)) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Units810 == <<4588, 55407, 24, 25>>
Calljclcod4f_58(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_9(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units810, Val(c).f, Val(c).this, Ok(c.s, <<Num([k |-> "int", neg |-> FALSE, i |-> 0, m |-> <<>>, e |-> 0])>>), Units792)
Argumentsjclcod4f_59(s, ctx) ==
  LET a1 == GetValueThen(Calljclcod4f_58(s, ctx)) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units811 == <<4588, 55407, 24, 12>>
Calljclcod4f_60(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units94, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units811, Val(c), Undefined, Argumentsjclcod4f_59(c.s, ctx), Units94)
Binaryjclcod4f_61(s, ctx) ==
  LET r == GetValueThen(Calljclcod4f_60(s, ctx)) IN IF IsAbrupt(r) THEN r ELSE BinaryRightThen(Val(r), "+", Ok(r.s, Str(Units794)))
Units812 == <<4588, 55407, 24, 61>>
Calljclcod4f_63(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_9(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units812, Val(c).f, Val(c).this, Ok(c.s, <<Num([k |-> "int", neg |-> FALSE, i |-> 1, m |-> <<>>, e |-> 0])>>), Units792)
Argumentsjclcod4f_64(s, ctx) ==
  LET a1 == GetValueThen(Calljclcod4f_63(s, ctx)) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units813 == <<4588, 55407, 24, 48>>
Calljclcod4f_65(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units94, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units813, Val(c), Undefined, Argumentsjclcod4f_64(c.s, ctx), Units94)
Binaryjclcod4f_66(s, ctx) ==
  LET r == Binaryjclcod4f_61(s, ctx) IN IF IsAbrupt(r) THEN r ELSE BinaryRightThen(Val(r), "+", GetValueThen(Calljclcod4f_65(r.s, ctx)))
Binaryjclcod4f_67(s, ctx) ==
  LET r == Binaryjclcod4f_66(s, ctx) IN IF IsAbrupt(r) THEN r ELSE BinaryRightThen(Val(r), "+", Ok(r.s, Str(Units794)))
Units814 == <<4588, 55407, 24, 97>>
Argumentsjclcod4f_69(s, ctx) ==
  LET a1 == MemberValuejclcod4f_20(s, ctx, Units814) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units815 == <<4588, 55407, 24, 84>>
Calljclcod4f_70(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units94, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units815, Val(c), Undefined, Argumentsjclcod4f_69(c.s, ctx), Units94)
Binaryjclcod4f_71(s, ctx) ==
  LET r == Binaryjclcod4f_67(s, ctx) IN IF IsAbrupt(r) THEN r ELSE BinaryRightThen(Val(r), "+", GetValueThen(Calljclcod4f_70(r.s, ctx)))
Assignjclcod4f_72(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units781, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Binaryjclcod4f_71(t.s, ctx))
Units816 == StringUnits("51648,44552,2")
Assignjclcod4f_73(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units782, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Ok(t.s, Str(Units816)))
Statementsjclcod4f_74(s, ctx) ==
  LET q1 == StatementResult(Assignjclcod4f_5(s, ctx), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  LET q2 == StatementResult(Declarejclcod4f_56(q1.s, ctx), Val(q1)) IN IF IsAbrupt(q2) THEN q2 ELSE
  LET q3 == StatementResult(Assignjclcod4f_72(q2.s, ctx), Val(q2)) IN IF IsAbrupt(q3) THEN q3 ELSE
  StatementResult(Assignjclcod4f_73(q3.s, ctx), Val(q3))
Bodyjclcod4f_3(s, f, ctx, args) ==
  LET bodyCtx == [ctx EXCEPT !.var = ctx.lex] IN
  Statementsjclcod4f_74(s, bodyCtx)
CodeRecordjclcod4f_3 == [id |-> CodeBasejclcod4f + 3, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 403, 602>>, naming |-> [naming |-> "static", sfi |-> Units785, inferred |-> Empty], bare |-> TRUE]
Arrowjclcod4f_75(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_3, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_76(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units785, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_75(l1.s, ctx, Str(Units785))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Unaryjclcod4f_77(s, ctx) ==
  UnaryThen("!", IdentifierValue(s, ctx.lex, Units780, TRUE, <<>>))
Binaryjclcod4f_78(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units781, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE EqualityRightThen(Val(r), "===", IdentifierValue(r.s, ctx.lex, Units782, TRUE, <<>>))
Logicaljclcod4f_79(s, ctx) ==
  LET r == Unaryjclcod4f_77(s, ctx) IN IF IsAbrupt(r) THEN r ELSE IF ToBooleanValue(Val(r)) THEN r ELSE Binaryjclcod4f_78(r.s, ctx)
CodeRecordjclcod4f_4 == [id |-> CodeBasejclcod4f + 4, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 603, 638>>, naming |-> [naming |-> "static", sfi |-> Units786, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_80(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_4, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_81(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units786, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_80(l1.s, ctx, Str(Units786))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Codejclcod4f_1(s, f, ctx, args) ==
  LET r == Bodyjclcod4f_1([s EXCEPT !.frame = <<Empty>>], f, ctx, args) IN [r EXCEPT !.s.frame = s.frame]
Codejclcod4f_2(s, f, ctx, args) ==
  LET r == Bodyjclcod4f_2([s EXCEPT !.frame = <<Empty>>], f, ctx, args) IN [r EXCEPT !.s.frame = s.frame]
Codejclcod4f_3(s, f, ctx, args) ==
  LET r == Bodyjclcod4f_3([s EXCEPT !.frame = <<Empty>>], f, ctx, args) IN [r EXCEPT !.s.frame = s.frame]
Codejclcod4f_4(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  LET e == Logicaljclcod4f_79(i.s, i.ctx) IN IF IsAbrupt(e) THEN e ELSE Abrupt(e.s, Completion("return", Val(e), Empty))
VARIABLE heap
vars == <<heap>>
Step1(a) ==
  LET s == StepStart(a[1])
      converted == [s |-> s, args |-> <<>>]
  IN FaultActionOf(s, <<99, 117, 114, 114, 101, 110, 116, 68, 97, 121>>, converted, {})
currentDay == heap' \in ApplyTo(Step1, <<heap>>)
Step2(a) ==
  LET s == StepStart(a[1])
      converted == [s |-> s, args |-> <<>>]
  IN FaultActionOf(s, <<112, 105, 99, 107, 101, 114, 68, 97, 121>>, converted, {})
pickerDay == heap' \in ApplyTo(Step2, <<heap>>)
Step3(a) ==
  LET s == StepStart(a[1])
      converted == [s |-> s, args |-> <<>>]
  IN FaultActionOf(s, <<99, 117, 114, 114, 101, 110, 116, 77, 111, 109, 101, 110, 116>>, converted, {})
currentMoment == heap' \in ApplyTo(Step3, <<heap>>)
Check4(a) ==
  LET converted == [s |-> StepStart(a[1]), args |-> <<>>]
  IN HoldsOf(converted.s, <<109, 97, 116, 99, 104, 101, 115, 84, 105, 109, 101, 83, 112, 97, 110>>, converted.args)
matchesTimeSpan == ApplyTo(Check4, <<heap>>)
InitialSet == ApplyTo(InitialStates, InitialState)
Init == heap \in InitialSet
Next == \/ currentDay
        \/ pickerDay
        \/ currentMoment
Spec == /\ Init
        /\ [][Next]_vars
====