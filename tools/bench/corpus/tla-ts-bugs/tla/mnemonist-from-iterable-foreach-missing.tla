---- MODULE ProgramCode ----
EXTENDS ESRuntime, ESCanonical
CodeBasejclcod4f == 71
Units24 == StringUnits("Array")
Units172 == StringUnits("toArray")
Units180 == StringUnits("0")
Units181 == StringUnits("1")
Units432 == StringUnits("FixedStack")
Units347 == StringUnits("from")
Units507 == StringUnits("stack")
Units514 == StringUnits("FixedStack.from")
Units200 == StringUnits("FixedDeque")
Units353 == StringUnits("deque")
Units362 == StringUnits("FixedDeque.from")
Units374 == StringUnits("CircularBuffer")
Units415 == StringUnits("buffer")
Units422 == StringUnits("CircularBuffer.from")
Units516 == StringUnits("tested")
Units517 == StringUnits("fromArray")
Units518 == StringUnits("didBuildFromArray")
Units519 == StringUnits("buildFromSet")
Units520 == StringUnits("buildFromArray")
Units521 == StringUnits("acceptsAnyIterable")
Declarejclcod4f_2(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units516, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, False)) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Declarejclcod4f_3(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units507, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, Str(<<>>))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Declarejclcod4f_4(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units353, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, Str(<<>>))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Declarejclcod4f_5(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units415, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, Str(<<>>))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Declarejclcod4f_6(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units517, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, Str(<<>>))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Declarejclcod4f_7(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units518, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, False)) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Assignjclcod4f_8(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units516, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Ok(t.s, True))
Arrayjclcod4f_9(s, ctx) ==
  LET a == ArrayCreate(s, 0, Intrinsic(s, "ArrayPrototype")) IN
  ArrayLiteralThen(Val(a), LET e1 == ArrayElementResult(Val(a), Str(Units180), Ok(a.s, Num([k |-> "int", neg |-> FALSE, i |-> 1, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(e1) THEN e1 ELSE
  LET e2 == ArrayElementResult(Val(a), Str(Units181), Ok(e1.s, Num([k |-> "int", neg |-> FALSE, i |-> 2, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(e2) THEN e2 ELSE
  LET e3 == ArrayElementResult(Val(a), Str(<<50>>), Ok(e2.s, Num([k |-> "int", neg |-> FALSE, i |-> 3, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(e3) THEN e3 ELSE
  Ok(e3.s, 3))
Argumentsjclcod4f_10(s, ctx) ==
  LET a1 == Arrayjclcod4f_9(s, ctx) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units522 == StringUnits("Set")
Units523 == <<4588, 55407, 15, 55>>
Newjclcod4f_11(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units522, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE NewNamedAt(Units523, Val(r), Argumentsjclcod4f_10(r.s, ctx), Units522)
Argumentsjclcod4f_12(s, ctx) ==
  LET a1 == Newjclcod4f_11(s, ctx) IN IF IsAbrupt(a1) THEN a1 ELSE
  LET a2 == IdentifierValue(a1.s, ctx.lex, Units24, TRUE, <<>>) IN IF IsAbrupt(a2) THEN a2 ELSE
  Ok(a2.s, <<Val(a1), Val(a2)>>)
Memberjclcod4f_13(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units432, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units347), TRUE, Empty))
Units524 == <<4588, 55407, 15, 50>>
Calljclcod4f_14(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_13(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units524, Val(c).f, Val(c).this, Argumentsjclcod4f_12(c.s, ctx), Units514)
Memberjclcod4f_15(s, ctx) ==
  LET r == GetValueThen(Calljclcod4f_14(s, ctx)) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units172), TRUE, Empty))
Units525 == <<4588, 55407, 15, 82>>
Calljclcod4f_16(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_15(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallArgumentsAt(Units525, Val(c).f, Val(c).this, Ok(c.s, <<>>))
Argumentsjclcod4f_17(s, ctx) ==
  LET a1 == GetValueThen(Calljclcod4f_16(s, ctx)) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Memberjclcod4f_18(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units24, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units347), TRUE, Empty))
Units526 == <<4588, 55407, 15, 34>>
Units527 == StringUnits("Array.from")
Calljclcod4f_19(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_18(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units526, Val(c).f, Val(c).this, Argumentsjclcod4f_17(c.s, ctx), Units527)
Argumentsjclcod4f_20(s, ctx) ==
  LET a1 == GetValueThen(Calljclcod4f_19(s, ctx)) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units528 == StringUnits("JSON")
Units529 == StringUnits("stringify")
Memberjclcod4f_21(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units528, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units529), TRUE, Empty))
Units530 == <<4588, 55407, 15, 18>>
Units531 == StringUnits("JSON.stringify")
Calljclcod4f_22(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_21(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units530, Val(c).f, Val(c).this, Argumentsjclcod4f_20(c.s, ctx), Units531)
Assignjclcod4f_23(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units507, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), GetValueThen(Calljclcod4f_22(t.s, ctx)))
Statementsjclcod4f_24(s, ctx) ==
  StatementResult(Assignjclcod4f_23(s, ctx), Empty)
Units532 == StringUnits("error")
Units533 == StringUnits("message")
MemberValuejclcod4f_25(s, ctx, pos) ==
  LET r == LocalValue(s, 1, Units532) IN IF IsAbrupt(r) THEN r ELSE PropertyValue(r.s, Val(r), Str(Units533), pos)
Units534 == <<4588, 55407, 17, 26>>
Argumentsjclcod4f_26(s, ctx) ==
  LET a1 == MemberValuejclcod4f_25(s, ctx, Units534) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units535 == StringUnits("String")
Units536 == <<4588, 55407, 17, 13>>
Calljclcod4f_27(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units535, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units536, Val(c), Undefined, Argumentsjclcod4f_26(c.s, ctx), Units535)
Assignjclcod4f_28(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units507, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), GetValueThen(Calljclcod4f_27(t.s, ctx)))
Statementsjclcod4f_29(s, ctx) ==
  StatementResult(Assignjclcod4f_28(s, ctx), Empty)
Tryjclcod4f_30(s, ctx) ==
  LET r == Statementsjclcod4f_24(s, ctx) IN
  LET c == IF r.c.type = "throw" THEN IF IsExiting(r.s) THEN r ELSE Statementsjclcod4f_29(LocalInitialize(r.s, 1, r.c.value).s, ctx) ELSE r IN
  UpdateEmptyThen(Undefined, c)
Units537 == <<4588, 55407, 20, 55>>
Newjclcod4f_33(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units522, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE NewNamedAt(Units537, Val(r), Argumentsjclcod4f_10(r.s, ctx), Units522)
Argumentsjclcod4f_34(s, ctx) ==
  LET a1 == Newjclcod4f_33(s, ctx) IN IF IsAbrupt(a1) THEN a1 ELSE
  LET a2 == IdentifierValue(a1.s, ctx.lex, Units24, TRUE, <<>>) IN IF IsAbrupt(a2) THEN a2 ELSE
  Ok(a2.s, <<Val(a1), Val(a2)>>)
Memberjclcod4f_35(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units200, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units347), TRUE, Empty))
Units538 == <<4588, 55407, 20, 50>>
Calljclcod4f_36(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_35(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units538, Val(c).f, Val(c).this, Argumentsjclcod4f_34(c.s, ctx), Units362)
Memberjclcod4f_37(s, ctx) ==
  LET r == GetValueThen(Calljclcod4f_36(s, ctx)) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units172), TRUE, Empty))
Units539 == <<4588, 55407, 20, 82>>
Calljclcod4f_38(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_37(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallArgumentsAt(Units539, Val(c).f, Val(c).this, Ok(c.s, <<>>))
Argumentsjclcod4f_39(s, ctx) ==
  LET a1 == GetValueThen(Calljclcod4f_38(s, ctx)) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units540 == <<4588, 55407, 20, 34>>
Calljclcod4f_41(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_18(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units540, Val(c).f, Val(c).this, Argumentsjclcod4f_39(c.s, ctx), Units527)
Argumentsjclcod4f_42(s, ctx) ==
  LET a1 == GetValueThen(Calljclcod4f_41(s, ctx)) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units541 == <<4588, 55407, 20, 18>>
Calljclcod4f_44(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_21(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units541, Val(c).f, Val(c).this, Argumentsjclcod4f_42(c.s, ctx), Units531)
Assignjclcod4f_45(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units353, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), GetValueThen(Calljclcod4f_44(t.s, ctx)))
Statementsjclcod4f_46(s, ctx) ==
  StatementResult(Assignjclcod4f_45(s, ctx), Empty)
MemberValuejclcod4f_47(s, ctx, pos) ==
  LET r == LocalValue(s, 2, Units532) IN IF IsAbrupt(r) THEN r ELSE PropertyValue(r.s, Val(r), Str(Units533), pos)
Units542 == <<4588, 55407, 22, 26>>
Argumentsjclcod4f_48(s, ctx) ==
  LET a1 == MemberValuejclcod4f_47(s, ctx, Units542) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units543 == <<4588, 55407, 22, 13>>
Calljclcod4f_49(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units535, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units543, Val(c), Undefined, Argumentsjclcod4f_48(c.s, ctx), Units535)
Assignjclcod4f_50(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units353, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), GetValueThen(Calljclcod4f_49(t.s, ctx)))
Statementsjclcod4f_51(s, ctx) ==
  StatementResult(Assignjclcod4f_50(s, ctx), Empty)
Tryjclcod4f_52(s, ctx) ==
  LET r == Statementsjclcod4f_46(s, ctx) IN
  LET c == IF r.c.type = "throw" THEN IF IsExiting(r.s) THEN r ELSE Statementsjclcod4f_51(LocalInitialize(r.s, 2, r.c.value).s, ctx) ELSE r IN
  UpdateEmptyThen(Undefined, c)
Units544 == <<4588, 55407, 25, 60>>
Newjclcod4f_55(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units522, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE NewNamedAt(Units544, Val(r), Argumentsjclcod4f_10(r.s, ctx), Units522)
Argumentsjclcod4f_56(s, ctx) ==
  LET a1 == Newjclcod4f_55(s, ctx) IN IF IsAbrupt(a1) THEN a1 ELSE
  LET a2 == IdentifierValue(a1.s, ctx.lex, Units24, TRUE, <<>>) IN IF IsAbrupt(a2) THEN a2 ELSE
  Ok(a2.s, <<Val(a1), Val(a2)>>)
Memberjclcod4f_57(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units374, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units347), TRUE, Empty))
Units545 == <<4588, 55407, 25, 55>>
Calljclcod4f_58(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_57(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units545, Val(c).f, Val(c).this, Argumentsjclcod4f_56(c.s, ctx), Units422)
Memberjclcod4f_59(s, ctx) ==
  LET r == GetValueThen(Calljclcod4f_58(s, ctx)) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units172), TRUE, Empty))
Units546 == <<4588, 55407, 25, 87>>
Calljclcod4f_60(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_59(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallArgumentsAt(Units546, Val(c).f, Val(c).this, Ok(c.s, <<>>))
Argumentsjclcod4f_61(s, ctx) ==
  LET a1 == GetValueThen(Calljclcod4f_60(s, ctx)) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units547 == <<4588, 55407, 25, 35>>
Calljclcod4f_63(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_18(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units547, Val(c).f, Val(c).this, Argumentsjclcod4f_61(c.s, ctx), Units527)
Argumentsjclcod4f_64(s, ctx) ==
  LET a1 == GetValueThen(Calljclcod4f_63(s, ctx)) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units548 == <<4588, 55407, 25, 19>>
Calljclcod4f_66(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_21(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units548, Val(c).f, Val(c).this, Argumentsjclcod4f_64(c.s, ctx), Units531)
Assignjclcod4f_67(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units415, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), GetValueThen(Calljclcod4f_66(t.s, ctx)))
Statementsjclcod4f_68(s, ctx) ==
  StatementResult(Assignjclcod4f_67(s, ctx), Empty)
MemberValuejclcod4f_69(s, ctx, pos) ==
  LET r == LocalValue(s, 3, Units532) IN IF IsAbrupt(r) THEN r ELSE PropertyValue(r.s, Val(r), Str(Units533), pos)
Units549 == <<4588, 55407, 27, 27>>
Argumentsjclcod4f_70(s, ctx) ==
  LET a1 == MemberValuejclcod4f_69(s, ctx, Units549) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units550 == <<4588, 55407, 27, 14>>
Calljclcod4f_71(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units535, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units550, Val(c), Undefined, Argumentsjclcod4f_70(c.s, ctx), Units535)
Assignjclcod4f_72(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units415, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), GetValueThen(Calljclcod4f_71(t.s, ctx)))
Statementsjclcod4f_73(s, ctx) ==
  StatementResult(Assignjclcod4f_72(s, ctx), Empty)
Tryjclcod4f_74(s, ctx) ==
  LET r == Statementsjclcod4f_68(s, ctx) IN
  LET c == IF r.c.type = "throw" THEN IF IsExiting(r.s) THEN r ELSE Statementsjclcod4f_73(LocalInitialize(r.s, 3, r.c.value).s, ctx) ELSE r IN
  UpdateEmptyThen(Undefined, c)
Statementsjclcod4f_75(s, ctx) ==
  LET q1 == StatementResult(Assignjclcod4f_8(s, ctx), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  LET q2 == StatementResult(Tryjclcod4f_30(q1.s, ctx), Val(q1)) IN IF IsAbrupt(q2) THEN q2 ELSE
  LET q3 == StatementResult(Tryjclcod4f_52(q2.s, ctx), Val(q2)) IN IF IsAbrupt(q3) THEN q3 ELSE
  StatementResult(Tryjclcod4f_74(q3.s, ctx), Val(q3))
Bodyjclcod4f_1(s, f, ctx, args) ==
  LET bodyCtx == [ctx EXCEPT !.var = ctx.lex] IN
  Statementsjclcod4f_75(s, bodyCtx)
CodeRecordjclcod4f_1 == [id |-> CodeBasejclcod4f + 1, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 1, 515>>, naming |-> [naming |-> "static", sfi |-> Units519, inferred |-> Empty], bare |-> TRUE]
Arrowjclcod4f_76(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_1, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_77(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units519, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_76(l1.s, ctx, Str(Units519))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Assignjclcod4f_78(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units518, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Ok(t.s, True))
Argumentsjclcod4f_80(s, ctx) ==
  LET a1 == Arrayjclcod4f_9(s, ctx) IN IF IsAbrupt(a1) THEN a1 ELSE
  LET a2 == IdentifierValue(a1.s, ctx.lex, Units24, TRUE, <<>>) IN IF IsAbrupt(a2) THEN a2 ELSE
  Ok(a2.s, <<Val(a1), Val(a2)>>)
Units551 == <<4588, 55407, 33, 52>>
Calljclcod4f_82(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_13(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units551, Val(c).f, Val(c).this, Argumentsjclcod4f_80(c.s, ctx), Units514)
Memberjclcod4f_83(s, ctx) ==
  LET r == GetValueThen(Calljclcod4f_82(s, ctx)) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units172), TRUE, Empty))
Units552 == <<4588, 55407, 33, 75>>
Calljclcod4f_84(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_83(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallArgumentsAt(Units552, Val(c).f, Val(c).this, Ok(c.s, <<>>))
Argumentsjclcod4f_85(s, ctx) ==
  LET a1 == GetValueThen(Calljclcod4f_84(s, ctx)) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units553 == <<4588, 55407, 33, 36>>
Calljclcod4f_87(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_18(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units553, Val(c).f, Val(c).this, Argumentsjclcod4f_85(c.s, ctx), Units527)
Argumentsjclcod4f_88(s, ctx) ==
  LET a1 == GetValueThen(Calljclcod4f_87(s, ctx)) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units554 == <<4588, 55407, 33, 20>>
Calljclcod4f_90(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_21(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units554, Val(c).f, Val(c).this, Argumentsjclcod4f_88(c.s, ctx), Units531)
Assignjclcod4f_91(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units517, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), GetValueThen(Calljclcod4f_90(t.s, ctx)))
Statementsjclcod4f_92(s, ctx) ==
  LET q1 == StatementResult(Assignjclcod4f_78(s, ctx), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  StatementResult(Assignjclcod4f_91(q1.s, ctx), Val(q1))
CodeRecordjclcod4f_2 == [id |-> CodeBasejclcod4f + 2, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 516, 639>>, naming |-> [naming |-> "static", sfi |-> Units520, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_93(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_2, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_94(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units520, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_93(l1.s, ctx, Str(Units520))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Unaryjclcod4f_95(s, ctx) ==
  UnaryThen("!", IdentifierValue(s, ctx.lex, Units516, TRUE, <<>>))
Units555 == StringUnits("[3,2,1]")
Binaryjclcod4f_96(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units507, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE EqualityRightThen(Val(r), "===", Ok(r.s, Str(Units555)))
Units556 == StringUnits("[1,2,3]")
Binaryjclcod4f_97(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units353, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE EqualityRightThen(Val(r), "===", Ok(r.s, Str(Units556)))
Logicaljclcod4f_98(s, ctx) ==
  LET r == Binaryjclcod4f_96(s, ctx) IN IF IsAbrupt(r) THEN r ELSE IF ~ToBooleanValue(Val(r)) THEN r ELSE Binaryjclcod4f_97(r.s, ctx)
Binaryjclcod4f_99(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units415, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE EqualityRightThen(Val(r), "===", Ok(r.s, Str(Units556)))
Logicaljclcod4f_100(s, ctx) ==
  LET r == Logicaljclcod4f_98(s, ctx) IN IF IsAbrupt(r) THEN r ELSE IF ~ToBooleanValue(Val(r)) THEN r ELSE Binaryjclcod4f_99(r.s, ctx)
Logicaljclcod4f_101(s, ctx) ==
  LET r == Unaryjclcod4f_95(s, ctx) IN IF IsAbrupt(r) THEN r ELSE IF ToBooleanValue(Val(r)) THEN r ELSE Logicaljclcod4f_100(r.s, ctx)
Unaryjclcod4f_102(s, ctx) ==
  UnaryThen("!", IdentifierValue(s, ctx.lex, Units518, TRUE, <<>>))
Binaryjclcod4f_103(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units517, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE EqualityRightThen(Val(r), "===", Ok(r.s, Str(Units555)))
Logicaljclcod4f_104(s, ctx) ==
  LET r == Unaryjclcod4f_102(s, ctx) IN IF IsAbrupt(r) THEN r ELSE IF ToBooleanValue(Val(r)) THEN r ELSE Binaryjclcod4f_103(r.s, ctx)
Logicaljclcod4f_105(s, ctx) ==
  LET r == Logicaljclcod4f_101(s, ctx) IN IF IsAbrupt(r) THEN r ELSE IF ~ToBooleanValue(Val(r)) THEN r ELSE Logicaljclcod4f_104(r.s, ctx)
CodeRecordjclcod4f_3 == [id |-> CodeBasejclcod4f + 3, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 640, 781>>, naming |-> [naming |-> "static", sfi |-> Units521, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_106(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_3, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_107(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units521, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_106(l1.s, ctx, Str(Units521))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Codejclcod4f_1(s, f, ctx, args) ==
  LET r == Bodyjclcod4f_1([s EXCEPT !.frame = <<Empty, Empty, Empty>>], f, ctx, args) IN [r EXCEPT !.s.frame = s.frame]
Codejclcod4f_2(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  Statementsjclcod4f_92(i.s, i.ctx)
Codejclcod4f_3(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  LET e == Logicaljclcod4f_105(i.s, i.ctx) IN IF IsAbrupt(e) THEN e ELSE Abrupt(e.s, Completion("return", Val(e), Empty))
VARIABLE heap
vars == <<heap>>
Step1(a) ==
  LET s == StepStart(a[1])
      converted == [s |-> s, args |-> <<>>]
  IN FaultActionOf(s, <<98, 117, 105, 108, 100, 70, 114, 111, 109, 83, 101, 116>>, converted, {}, a, "buildFromSet throws: ", ", at model.ts:12")
buildFromSet == heap' \in ApplyTo(Step1, <<heap>>)
Step2(a) ==
  LET s == StepStart(a[1])
      converted == [s |-> s, args |-> <<>>]
  IN FaultActionOf(s, <<98, 117, 105, 108, 100, 70, 114, 111, 109, 65, 114, 114, 97, 121>>, converted, {}, a, "buildFromArray throws: ", ", at model.ts:31")
buildFromArray == heap' \in ApplyTo(Step2, <<heap>>)
Check3(a) ==
  LET converted == [s |-> StepStart(a[1]), args |-> <<>>]
  IN HoldsOf(converted.s, <<97, 99, 99, 101, 112, 116, 115, 65, 110, 121, 73, 116, 101, 114, 97, 98, 108, 101>>, converted.args)
acceptsAnyIterable == ApplyTo(Check3, <<heap>>)
InitialSet == ApplyTo(InitialStates, InitialState)
Init == heap \in InitialSet
Next == \/ buildFromSet
        \/ buildFromArray
Spec == /\ Init
        /\ [][Next]_vars
====