---- MODULE ProgramCode ----
EXTENDS ESRuntime, ESCanonical
CodeBasejclcod4f == 0
LoopBasejclcod4f == 0
Units51 == StringUnits("locale")
Units87 == StringUnits("previousMonth")
Units88 == StringUnits("Mes anterior (PageUp)")
Units89 == StringUnits("nextMonth")
Units90 == StringUnits("Mes siguiente (PageDown)")
Units105 == StringUnits("lang")
Units222 == StringUnits("DatePicker")
Units224 == StringUnits("Calendar")
Units241 == StringUnits("codes")
Declarejclcod4f_1(s, ctx) ==
  LET l1 == Ok(s, LocalReference(2, FALSE, Units241, TRUE)) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, Str(<<>>))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
LoopIdjclcod4f_1 == LoopBasejclcod4f + 1
Units242 == StringUnits("i")
Binaryjclcod4f_2(s, ctx) ==
  LET r == LocalValue(s, 3, Units242) IN IF IsAbrupt(r) THEN r ELSE RelationalRightThen(Val(r), ">", Ok(r.s, Num([k |-> "int", neg |-> FALSE, i |-> 0, m |-> <<>>, e |-> 0])))
Assignjclcod4f_3(s, ctx) ==
  LET t == Ok(s, LocalReference(2, FALSE, Units241, TRUE)) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE LET old == GetValue(t.s, Val(t)) IN IF IsAbrupt(old) THEN old ELSE CompoundThen(Val(t), Val(old), "+", Ok(old.s, Str(<<44>>)))
Ifjclcod4f_4(s, ctx) ==
  LET r == Binaryjclcod4f_2(s, ctx) IN IF IsAbrupt(r) THEN r ELSE IF ToBooleanValue(Val(r)) THEN UpdateEmptyThen(Undefined, Assignjclcod4f_3(r.s, ctx)) ELSE Ok(r.s, Undefined)
Argumentsjclcod4f_5(s, ctx) ==
  LET a1 == LocalValue(s, 3, Units242) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units243 == StringUnits("label")
Units244 == StringUnits("charCodeAt")
Memberjclcod4f_6(s, ctx) ==
  LET r == LocalValue(s, 1, Units243) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units244), TRUE, Empty))
Units245 == <<4588, 55407, 7, 27>>
Units246 == StringUnits("label.charCodeAt")
Calljclcod4f_7(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_6(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units245, Val(c).f, Val(c).this, Argumentsjclcod4f_5(c.s, ctx), Units246)
Argumentsjclcod4f_8(s, ctx) ==
  LET a1 == GetValueThen(Calljclcod4f_7(s, ctx)) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units247 == StringUnits("String")
Units248 == <<4588, 55407, 7, 14>>
Calljclcod4f_9(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units247, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units248, Val(c), Undefined, Argumentsjclcod4f_8(c.s, ctx), Units247)
Assignjclcod4f_15(s, ctx) ==
  LET t == Ok(s, LocalReference(2, FALSE, Units241, TRUE)) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE LET old == GetValue(t.s, Val(t)) IN IF IsAbrupt(old) THEN old ELSE CompoundThen(Val(t), Val(old), "+", GetValueThen(Calljclcod4f_9(old.s, ctx)))
Statementsjclcod4f_16(s, ctx) ==
  LET q1 == StatementResult(Ifjclcod4f_4(s, ctx), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  StatementResult(Assignjclcod4f_15(q1.s, ctx), Val(q1))
Units249 == StringUnits("length")
MemberValuejclcod4f_17(s, ctx, pos) ==
  LET r == LocalValue(s, 1, Units243) IN IF IsAbrupt(r) THEN r ELSE PropertyValue(r.s, Val(r), Str(Units249), pos)
Units250 == <<4588, 55407, 5, 29>>
Binaryjclcod4f_18(s, ctx) ==
  LET r == LocalValue(s, 3, Units242) IN IF IsAbrupt(r) THEN r ELSE RelationalRightThen(Val(r), "<", MemberValuejclcod4f_17(r.s, ctx, Units250))
Updatejclcod4f_19(s, ctx) ==
  UpdateValueThen(TRUE, TRUE, Ok(s, LocalReference(3, FALSE, Units242, TRUE)))
Declarejclcod4f_20(s, ctx) ==
  LET l1 == Ok(s, LocalReference(3, FALSE, Units242, TRUE)) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, Num([k |-> "int", neg |-> FALSE, i |-> 0, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Forjclcod4f_21(s, ctx) ==
  BreakTargetThen(ForDeclarationThen(ctx, [id |-> LoopIdjclcod4f_1, labels |-> {}, lets |-> <<>>], Declarejclcod4f_20([s EXCEPT !.frame[3] = Empty], ctx)))
Statementsjclcod4f_22(s, ctx) ==
  LET q1 == StatementResult(Declarejclcod4f_1(s, ctx), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  LET q2 == StatementResult(Forjclcod4f_21(q1.s, ctx), Val(q1)) IN IF IsAbrupt(q2) THEN q2 ELSE
  StatementResult(ReturnValueThen(LocalValue(q2.s, 2, Units241)), Val(q2))
Bodyjclcod4f_1(s, f, ctx, args) ==
  LET bodyCtx == [ctx EXCEPT !.var = ctx.lex] IN
  Statementsjclcod4f_22(s, bodyCtx)
Units251 == StringUnits("labelCodes")
CodeRecordjclcod4f_1 == [id |-> CodeBasejclcod4f + 1, strict |-> TRUE, kind |-> "normal", length |-> 1, sourceText |-> <<300734575, 1, 190>>, naming |-> [naming |-> "static", sfi |-> Units251, inferred |-> Empty], bare |-> TRUE]
Instantiatejclcod4f_23(s, ctx) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_1, FALSE, ctx.lex, ctx.priv) IN Ok(GiveFunctionPrototype(SetFunctionName(f.s, f.v, Str(Units251), <<>>), "FunctionDeclaration", f.v), f.v)
Units252 == StringUnits("tested")
Units253 == StringUnits("result")
Units254 == StringUnits("expected")
Units255 == StringUnits("pickerPrevious")
Units256 == StringUnits("pickerNext")
Units257 == StringUnits("monthHintsMatchKeys")
Declarejclcod4f_25(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units252, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, False)) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Declarejclcod4f_26(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units253, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, Str(<<>>))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Declarejclcod4f_27(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units254, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, Str(<<>>))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Assignjclcod4f_28(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units252, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Ok(t.s, True))
MemberValuejclcod4f_29(s, ctx, pos) ==
  LET r == IdentifierValue(s, ctx.lex, Units51, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE PropertyValue(r.s, Val(r), Str(Units224), pos)
Units258 == <<4588, 55407, 18, 30>>
MemberValuejclcod4f_30(s, ctx, pos) ==
  LET r == MemberValuejclcod4f_29(s, ctx, Units258) IN IF IsAbrupt(r) THEN r ELSE PropertyValue(r.s, Val(r), Str(Units105), pos)
Units259 == <<4588, 55407, 18, 39>>
MemberValuejclcod4f_31(s, ctx, pos) ==
  LET r == MemberValuejclcod4f_30(s, ctx, Units259) IN IF IsAbrupt(r) THEN r ELSE PropertyValue(r.s, Val(r), Str(Units87), pos)
Units260 == <<4588, 55407, 18, 44>>
Argumentsjclcod4f_32(s, ctx) ==
  LET a1 == MemberValuejclcod4f_31(s, ctx, Units260) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units261 == <<4588, 55407, 18, 12>>
Calljclcod4f_33(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units251, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units261, Val(c), Undefined, Argumentsjclcod4f_32(c.s, ctx), Units251)
Assignjclcod4f_34(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units253, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), GetValueThen(Calljclcod4f_33(t.s, ctx)))
Units262 == <<4588, 55407, 19, 14>>
Units263 == <<77, 101, 115, 32, 97, 110, 116, 101, 114, 105, 111, 114, 32, 40, 82, 101, 80, 225, 103, 41>>
Calljclcod4f_35(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units251, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units262, Val(c), Undefined, Ok(c.s, <<Str(Units263)>>), Units251)
Assignjclcod4f_36(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units254, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), GetValueThen(Calljclcod4f_35(t.s, ctx)))
Statementsjclcod4f_37(s, ctx) ==
  LET q1 == StatementResult(Assignjclcod4f_28(s, ctx), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  LET q2 == StatementResult(Assignjclcod4f_34(q1.s, ctx), Val(q1)) IN IF IsAbrupt(q2) THEN q2 ELSE
  StatementResult(Assignjclcod4f_36(q2.s, ctx), Val(q2))
CodeRecordjclcod4f_2 == [id |-> CodeBasejclcod4f + 2, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 191, 324>>, naming |-> [naming |-> "static", sfi |-> Units87, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_38(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_2, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_39(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units87, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_38(l1.s, ctx, Str(Units87))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Units264 == <<4588, 55407, 24, 30>>
MemberValuejclcod4f_42(s, ctx, pos) ==
  LET r == MemberValuejclcod4f_29(s, ctx, Units264) IN IF IsAbrupt(r) THEN r ELSE PropertyValue(r.s, Val(r), Str(Units105), pos)
Units265 == <<4588, 55407, 24, 39>>
MemberValuejclcod4f_43(s, ctx, pos) ==
  LET r == MemberValuejclcod4f_42(s, ctx, Units265) IN IF IsAbrupt(r) THEN r ELSE PropertyValue(r.s, Val(r), Str(Units89), pos)
Units266 == <<4588, 55407, 24, 44>>
Argumentsjclcod4f_44(s, ctx) ==
  LET a1 == MemberValuejclcod4f_43(s, ctx, Units266) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units267 == <<4588, 55407, 24, 12>>
Calljclcod4f_45(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units251, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units267, Val(c), Undefined, Argumentsjclcod4f_44(c.s, ctx), Units251)
Assignjclcod4f_46(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units253, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), GetValueThen(Calljclcod4f_45(t.s, ctx)))
Units268 == <<4588, 55407, 25, 14>>
Units269 == <<77, 101, 115, 32, 115, 105, 103, 117, 105, 101, 110, 116, 101, 32, 40, 65, 118, 80, 225, 103, 41>>
Calljclcod4f_47(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units251, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units268, Val(c), Undefined, Ok(c.s, <<Str(Units269)>>), Units251)
Assignjclcod4f_48(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units254, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), GetValueThen(Calljclcod4f_47(t.s, ctx)))
Statementsjclcod4f_49(s, ctx) ==
  LET q1 == StatementResult(Assignjclcod4f_28(s, ctx), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  LET q2 == StatementResult(Assignjclcod4f_46(q1.s, ctx), Val(q1)) IN IF IsAbrupt(q2) THEN q2 ELSE
  StatementResult(Assignjclcod4f_48(q2.s, ctx), Val(q2))
CodeRecordjclcod4f_3 == [id |-> CodeBasejclcod4f + 3, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 325, 455>>, naming |-> [naming |-> "static", sfi |-> Units89, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_50(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_3, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_51(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units89, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_50(l1.s, ctx, Str(Units89))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
MemberValuejclcod4f_53(s, ctx, pos) ==
  LET r == IdentifierValue(s, ctx.lex, Units51, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE PropertyValue(r.s, Val(r), Str(Units222), pos)
Units270 == <<4588, 55407, 30, 30>>
MemberValuejclcod4f_54(s, ctx, pos) ==
  LET r == MemberValuejclcod4f_53(s, ctx, Units270) IN IF IsAbrupt(r) THEN r ELSE PropertyValue(r.s, Val(r), Str(Units105), pos)
Units271 == <<4588, 55407, 30, 41>>
MemberValuejclcod4f_55(s, ctx, pos) ==
  LET r == MemberValuejclcod4f_54(s, ctx, Units271) IN IF IsAbrupt(r) THEN r ELSE PropertyValue(r.s, Val(r), Str(Units87), pos)
Units272 == <<4588, 55407, 30, 46>>
Argumentsjclcod4f_56(s, ctx) ==
  LET a1 == MemberValuejclcod4f_55(s, ctx, Units272) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units273 == <<4588, 55407, 30, 12>>
Calljclcod4f_57(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units251, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units273, Val(c), Undefined, Argumentsjclcod4f_56(c.s, ctx), Units251)
Assignjclcod4f_58(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units253, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), GetValueThen(Calljclcod4f_57(t.s, ctx)))
Units274 == <<4588, 55407, 31, 14>>
Calljclcod4f_59(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units251, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units274, Val(c), Undefined, Ok(c.s, <<Str(Units88)>>), Units251)
Assignjclcod4f_60(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units254, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), GetValueThen(Calljclcod4f_59(t.s, ctx)))
Statementsjclcod4f_61(s, ctx) ==
  LET q1 == StatementResult(Assignjclcod4f_28(s, ctx), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  LET q2 == StatementResult(Assignjclcod4f_58(q1.s, ctx), Val(q1)) IN IF IsAbrupt(q2) THEN q2 ELSE
  StatementResult(Assignjclcod4f_60(q2.s, ctx), Val(q2))
CodeRecordjclcod4f_4 == [id |-> CodeBasejclcod4f + 4, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 456, 592>>, naming |-> [naming |-> "static", sfi |-> Units255, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_62(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_4, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_63(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units255, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_62(l1.s, ctx, Str(Units255))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Units275 == <<4588, 55407, 36, 30>>
MemberValuejclcod4f_66(s, ctx, pos) ==
  LET r == MemberValuejclcod4f_53(s, ctx, Units275) IN IF IsAbrupt(r) THEN r ELSE PropertyValue(r.s, Val(r), Str(Units105), pos)
Units276 == <<4588, 55407, 36, 41>>
MemberValuejclcod4f_67(s, ctx, pos) ==
  LET r == MemberValuejclcod4f_66(s, ctx, Units276) IN IF IsAbrupt(r) THEN r ELSE PropertyValue(r.s, Val(r), Str(Units89), pos)
Units277 == <<4588, 55407, 36, 46>>
Argumentsjclcod4f_68(s, ctx) ==
  LET a1 == MemberValuejclcod4f_67(s, ctx, Units277) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units278 == <<4588, 55407, 36, 12>>
Calljclcod4f_69(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units251, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units278, Val(c), Undefined, Argumentsjclcod4f_68(c.s, ctx), Units251)
Assignjclcod4f_70(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units253, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), GetValueThen(Calljclcod4f_69(t.s, ctx)))
Units279 == <<4588, 55407, 37, 14>>
Calljclcod4f_71(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units251, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units279, Val(c), Undefined, Ok(c.s, <<Str(Units90)>>), Units251)
Assignjclcod4f_72(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units254, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), GetValueThen(Calljclcod4f_71(t.s, ctx)))
Statementsjclcod4f_73(s, ctx) ==
  LET q1 == StatementResult(Assignjclcod4f_28(s, ctx), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  LET q2 == StatementResult(Assignjclcod4f_70(q1.s, ctx), Val(q1)) IN IF IsAbrupt(q2) THEN q2 ELSE
  StatementResult(Assignjclcod4f_72(q2.s, ctx), Val(q2))
CodeRecordjclcod4f_5 == [id |-> CodeBasejclcod4f + 5, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 593, 728>>, naming |-> [naming |-> "static", sfi |-> Units256, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_74(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_5, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_75(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units256, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_74(l1.s, ctx, Str(Units256))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Unaryjclcod4f_76(s, ctx) ==
  UnaryThen("!", IdentifierValue(s, ctx.lex, Units252, TRUE, <<>>))
Binaryjclcod4f_77(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units253, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE EqualityRightThen(Val(r), "===", IdentifierValue(r.s, ctx.lex, Units254, TRUE, <<>>))
Logicaljclcod4f_78(s, ctx) ==
  LET r == Unaryjclcod4f_76(s, ctx) IN IF IsAbrupt(r) THEN r ELSE IF ToBooleanValue(Val(r)) THEN r ELSE Binaryjclcod4f_77(r.s, ctx)
CodeRecordjclcod4f_6 == [id |-> CodeBasejclcod4f + 6, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 729, 764>>, naming |-> [naming |-> "static", sfi |-> Units257, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_79(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_6, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_80(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units257, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_79(l1.s, ctx, Str(Units257))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Codejclcod4f_1(s, f, ctx, args) ==
  LET r == Bodyjclcod4f_1([s EXCEPT !.frame = <<Arg(args, 1), Empty, Empty>>], f, ctx, args) IN [r EXCEPT !.s.frame = s.frame]
Codejclcod4f_2(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  Statementsjclcod4f_37(i.s, i.ctx)
Codejclcod4f_3(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  Statementsjclcod4f_49(i.s, i.ctx)
Codejclcod4f_4(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  Statementsjclcod4f_61(i.s, i.ctx)
Codejclcod4f_5(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  Statementsjclcod4f_73(i.s, i.ctx)
Codejclcod4f_6(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  LET e == Logicaljclcod4f_78(i.s, i.ctx) IN IF IsAbrupt(e) THEN e ELSE Abrupt(e.s, Completion("return", Val(e), Empty))
Loopjclcod4f_1(s, ctx, loop, v) ==
  LET r == Binaryjclcod4f_18(s, ctx) IN IF IsAbrupt(r) THEN r ELSE IF ~ToBooleanValue(Val(r)) THEN Ok(r.s, v) ELSE LET b == Statementsjclcod4f_16(r.s, ctx) IN IF IterationEnd(b, loop.labels, v) # Empty THEN IterationEnd(b, loop.labels, v) ELSE LET p == CreatePerIterationEnvironment(b.s, ctx, loop.lets) IN IF IsAbrupt(p) THEN p ELSE ForIncrementThen(Val(p), loop, NextIterationValue(b.c, v), Updatejclcod4f_19(p.s, Val(p)))
VARIABLE heap
vars == <<heap>>
Step1(a) ==
  LET s == StepStart(a[1])
      converted == [s |-> s, args |-> <<>>]
  IN FaultActionOf(s, <<112, 114, 101, 118, 105, 111, 117, 115, 77, 111, 110, 116, 104>>, converted, {})
previousMonth == heap' \in ApplyTo(Step1, <<heap>>)
Step2(a) ==
  LET s == StepStart(a[1])
      converted == [s |-> s, args |-> <<>>]
  IN FaultActionOf(s, <<110, 101, 120, 116, 77, 111, 110, 116, 104>>, converted, {})
nextMonth == heap' \in ApplyTo(Step2, <<heap>>)
Step3(a) ==
  LET s == StepStart(a[1])
      converted == [s |-> s, args |-> <<>>]
  IN FaultActionOf(s, <<112, 105, 99, 107, 101, 114, 80, 114, 101, 118, 105, 111, 117, 115>>, converted, {})
pickerPrevious == heap' \in ApplyTo(Step3, <<heap>>)
Step4(a) ==
  LET s == StepStart(a[1])
      converted == [s |-> s, args |-> <<>>]
  IN FaultActionOf(s, <<112, 105, 99, 107, 101, 114, 78, 101, 120, 116>>, converted, {})
pickerNext == heap' \in ApplyTo(Step4, <<heap>>)
Check5(a) ==
  LET converted == [s |-> StepStart(a[1]), args |-> <<>>]
  IN HoldsOf(converted.s, <<109, 111, 110, 116, 104, 72, 105, 110, 116, 115, 77, 97, 116, 99, 104, 75, 101, 121, 115>>, converted.args)
monthHintsMatchKeys == ApplyTo(Check5, <<heap>>)
InitialSet == ApplyTo(InitialStates, InitialState)
Init == heap \in InitialSet
Next == \/ previousMonth
        \/ nextMonth
        \/ pickerPrevious
        \/ pickerNext
Spec == /\ Init
        /\ [][Next]_vars
====