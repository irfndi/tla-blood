---- MODULE ProgramCode ----
EXTENDS ESRuntime, ESCanonical
CodeBasejclcod4f == 306
Units23 == StringUnits("join")
Units31 == StringUnits("push")
Units203 == StringUnits("name")
Units264 == StringUnits("error")
Units323 == StringUnits("target")
Array3apg5vfi_590(s, ctx) ==
  LET a == ArrayCreate(s, 0, Intrinsic(s, "ArrayPrototype")) IN
  ArrayLiteralThen(Val(a), Ok(a.s, 0))
Units424 == StringUnits("EventTarget")
Units467 == StringUnits("once")
Units477 == StringUnits("removeEventListener")
Units487 == StringUnits("addEventListener")
Units1093 == StringUnits("Event")
Units1391 == StringUnits("dispatchEvent")
Units1996 == StringUnits("tested")
Units1997 == StringUnits("removesSecond")
Units1998 == StringUnits("firstDispatch")
Units1999 == StringUnits("secondDispatch")
Units2000 == StringUnits("check")
Units2001 == StringUnits("checkWithoutRemoval")
Units2002 == StringUnits("holds")
Declarejclcod4f_2(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units1996, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, False)) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Declarejclcod4f_3(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units1997, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, False)) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Declarejclcod4f_4(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units1998, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, Str(<<>>))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Declarejclcod4f_5(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units1999, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, Str(<<>>))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Assignjclcod4f_6(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units1996, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Ok(t.s, True))
Assignjclcod4f_7(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units1997, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Ok(t.s, True))
Units2003 == <<4588, 55407, 11, 18>>
Newjclcod4f_8(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units424, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE NewNamedAt(Units2003, Val(r), Ok(r.s, <<>>), Units424)
Declarejclcod4f_9(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units323, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Newjclcod4f_8(l1.s, ctx)) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Units2004 == StringUnits("calls")
Declarejclcod4f_11(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units2004, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Array3apg5vfi_590(l1.s, ctx)) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Memberjclcod4f_12(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units2004, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units31), TRUE, Empty))
Units2005 == <<4588, 55407, 13, 30>>
Units2006 == StringUnits("second")
Units2007 == StringUnits("calls.push")
Calljclcod4f_13(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_12(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units2005, Val(c).f, Val(c).this, Ok(c.s, <<Str(Units2006)>>), Units2007)
CodeRecordjclcod4f_2 == [id |-> CodeBasejclcod4f + 2, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 121, 146>>, naming |-> [naming |-> "static", sfi |-> Units2006, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_14(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_2, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_15(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units2006, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_14(l1.s, ctx, Str(Units2006))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Units2008 == <<4588, 55407, 15, 11>>
Units2009 == StringUnits("first")
Calljclcod4f_17(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_12(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units2008, Val(c).f, Val(c).this, Ok(c.s, <<Str(Units2009)>>), Units2007)
Units2010 == StringUnits("ping")
Argumentsjclcod4f_18(s, ctx) ==
  LET a2 == IdentifierValue(s, ctx.lex, Units2006, TRUE, <<>>) IN IF IsAbrupt(a2) THEN a2 ELSE
  Ok(a2.s, <<Str(Units2010), Val(a2)>>)
Memberjclcod4f_19(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units323, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units477), TRUE, Empty))
Units2011 == <<4588, 55407, 16, 12>>
Units2012 == StringUnits("target.removeEventListener")
Calljclcod4f_20(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_19(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units2011, Val(c).f, Val(c).this, Argumentsjclcod4f_18(c.s, ctx), Units2012)
Statementsjclcod4f_21(s, ctx) ==
  LET q1 == StatementResult(GetValueThen(Calljclcod4f_17(s, ctx)), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  StatementResult(GetValueThen(Calljclcod4f_20(q1.s, ctx)), Val(q1))
CodeRecordjclcod4f_3 == [id |-> CodeBasejclcod4f + 3, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 165, 248>>, naming |-> [naming |-> "static", sfi |-> Units2009, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_22(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_3, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_23(s, ctx) ==
  LET l1 == Ok(s, LocalReference(1, TRUE, Units2009, TRUE)) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_22(l1.s, ctx, Str(Units2009))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Units2013 == <<4588, 55407, 18, 29>>
Units2014 == StringUnits("third")
Calljclcod4f_25(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_12(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units2013, Val(c).f, Val(c).this, Ok(c.s, <<Str(Units2014)>>), Units2007)
CodeRecordjclcod4f_4 == [id |-> CodeBasejclcod4f + 4, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 267, 291>>, naming |-> [naming |-> "static", sfi |-> Units2014, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_26(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_4, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_27(s, ctx) ==
  LET l1 == Ok(s, LocalReference(2, TRUE, Units2014, TRUE)) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_26(l1.s, ctx, Str(Units2014))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Argumentsjclcod4f_28(s, ctx) ==
  LET a2 == LocalValue(s, 1, Units2009) IN IF IsAbrupt(a2) THEN a2 ELSE
  Ok(a2.s, <<Str(Units2010), Val(a2)>>)
Memberjclcod4f_29(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units323, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units487), TRUE, Empty))
Units2015 == <<4588, 55407, 19, 10>>
Units2016 == StringUnits("target.addEventListener")
Calljclcod4f_30(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_29(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units2015, Val(c).f, Val(c).this, Argumentsjclcod4f_28(c.s, ctx), Units2016)
Units2017 == <<4588, 55407, 20, 10>>
Calljclcod4f_33(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_29(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units2017, Val(c).f, Val(c).this, Argumentsjclcod4f_18(c.s, ctx), Units2016)
Objectjclcod4f_34(s, ctx) ==
  LET o == OrdinaryObjectCreate(s, Intrinsic(s, "ObjectPrototype")) IN
  LET p1 == CreateDataThen(Val(o), Str(Units467), Ok(o.s, True)) IN IF IsAbrupt(p1) THEN p1 ELSE
  Ok(p1.s, Val(o))
Argumentsjclcod4f_35(s, ctx) ==
  LET a2 == LocalValue(s, 2, Units2014) IN IF IsAbrupt(a2) THEN a2 ELSE
  LET a3 == Objectjclcod4f_34(a2.s, ctx) IN IF IsAbrupt(a3) THEN a3 ELSE
  Ok(a3.s, <<Str(Units2010), Val(a2), Val(a3)>>)
Units2018 == <<4588, 55407, 21, 10>>
Calljclcod4f_37(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_29(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units2018, Val(c).f, Val(c).this, Argumentsjclcod4f_35(c.s, ctx), Units2016)
Assignjclcod4f_39(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units2004, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Array3apg5vfi_590(t.s, ctx))
Units2019 == <<4588, 55407, 25, 28>>
Newjclcod4f_40(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units1093, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE NewNamedAt(Units2019, Val(r), Ok(r.s, <<Str(Units2010)>>), Units1093)
Argumentsjclcod4f_41(s, ctx) ==
  LET a1 == Newjclcod4f_40(s, ctx) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Memberjclcod4f_42(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units323, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units1391), TRUE, Empty))
Units2020 == <<4588, 55407, 25, 14>>
Units2021 == StringUnits("target.dispatchEvent")
Calljclcod4f_43(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_42(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units2020, Val(c).f, Val(c).this, Argumentsjclcod4f_41(c.s, ctx), Units2021)
Statementsjclcod4f_44(s, ctx) ==
  StatementResult(GetValueThen(Calljclcod4f_43(s, ctx)), Empty)
MemberValuejclcod4f_45(s, ctx, pos) ==
  LET r == LocalValue(s, 1, Units264) IN IF IsAbrupt(r) THEN r ELSE PropertyValue(r.s, Val(r), Str(Units203), pos)
Units2022 == StringUnits("threw ")
Units2023 == <<4588, 55407, 27, 35>>
Binaryjclcod4f_46(s, ctx) ==
  LET r == Ok(s, Str(Units2022)) IN IF IsAbrupt(r) THEN r ELSE BinaryRightThen(Val(r), "+", MemberValuejclcod4f_45(r.s, ctx, Units2023))
Argumentsjclcod4f_47(s, ctx) ==
  LET a1 == Binaryjclcod4f_46(s, ctx) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units2024 == <<4588, 55407, 27, 13>>
Calljclcod4f_49(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_12(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units2024, Val(c).f, Val(c).this, Argumentsjclcod4f_47(c.s, ctx), Units2007)
Statementsjclcod4f_50(s, ctx) ==
  StatementResult(GetValueThen(Calljclcod4f_49(s, ctx)), Empty)
Tryjclcod4f_51(s, ctx) ==
  LET r == Statementsjclcod4f_44(s, ctx) IN
  LET c == IF r.c.type = "throw" THEN IF IsExiting(r.s) THEN r ELSE Statementsjclcod4f_50(LocalInitialize(r.s, 1, r.c.value).s, ctx) ELSE r IN
  UpdateEmptyThen(Undefined, c)
Memberjclcod4f_52(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units2004, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units23), TRUE, Empty))
Units2025 == <<4588, 55407, 29, 18>>
Units2026 == StringUnits(",")
Units2027 == StringUnits("calls.join")
Calljclcod4f_53(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_52(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units2025, Val(c).f, Val(c).this, Ok(c.s, <<Str(Units2026)>>), Units2027)
Statementsjclcod4f_54(s, ctx) ==
  LET q1 == StatementResult(Assignjclcod4f_39(s, ctx), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  LET q2 == StatementResult(Tryjclcod4f_51(q1.s, ctx), Val(q1)) IN IF IsAbrupt(q2) THEN q2 ELSE
  StatementResult(ReturnValueThen(GetValueThen(Calljclcod4f_53(q2.s, ctx))), Val(q2))
Bodyjclcod4f_5(s, f, ctx, args) ==
  LET bodyCtx == [ctx EXCEPT !.var = ctx.lex] IN
  Statementsjclcod4f_54(s, bodyCtx)
Units2028 == StringUnits("dispatch")
CodeRecordjclcod4f_5 == [id |-> CodeBasejclcod4f + 5, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 456, 636>>, naming |-> [naming |-> "static", sfi |-> Units2028, inferred |-> Empty], bare |-> TRUE]
Arrowjclcod4f_55(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_5, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_56(s, ctx) ==
  LET l1 == Ok(s, LocalReference(3, TRUE, Units2028, TRUE)) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_55(l1.s, ctx, Str(Units2028))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Units2029 == <<4588, 55407, 31, 19>>
Calljclcod4f_57(s, ctx) ==
  LET c == LocalValue(s, 3, Units2028) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units2029, Val(c), Undefined, Ok(c.s, <<>>), Units2028)
Assignjclcod4f_58(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units1998, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), GetValueThen(Calljclcod4f_57(t.s, ctx)))
Units2030 == <<4588, 55407, 32, 20>>
Calljclcod4f_59(s, ctx) ==
  LET c == LocalValue(s, 3, Units2028) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units2030, Val(c), Undefined, Ok(c.s, <<>>), Units2028)
Assignjclcod4f_60(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units1999, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), GetValueThen(Calljclcod4f_59(t.s, ctx)))
Statementsjclcod4f_61(s, ctx) ==
  LET q1 == StatementResult(Assignjclcod4f_6(s, ctx), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  LET q2 == StatementResult(Assignjclcod4f_7(q1.s, ctx), Val(q1)) IN IF IsAbrupt(q2) THEN q2 ELSE
  LET q3 == StatementResult(Declarejclcod4f_9(q2.s, ctx), Val(q2)) IN IF IsAbrupt(q3) THEN q3 ELSE
  LET q4 == StatementResult(Declarejclcod4f_11(q3.s, ctx), Val(q3)) IN IF IsAbrupt(q4) THEN q4 ELSE
  LET q5 == StatementResult(Declarejclcod4f_15(q4.s, ctx), Val(q4)) IN IF IsAbrupt(q5) THEN q5 ELSE
  LET q6 == StatementResult(Declarejclcod4f_23(q5.s, ctx), Val(q5)) IN IF IsAbrupt(q6) THEN q6 ELSE
  LET q7 == StatementResult(Declarejclcod4f_27(q6.s, ctx), Val(q6)) IN IF IsAbrupt(q7) THEN q7 ELSE
  LET q8 == StatementResult(GetValueThen(Calljclcod4f_30(q7.s, ctx)), Val(q7)) IN IF IsAbrupt(q8) THEN q8 ELSE
  LET q9 == StatementResult(GetValueThen(Calljclcod4f_33(q8.s, ctx)), Val(q8)) IN IF IsAbrupt(q9) THEN q9 ELSE
  LET q10 == StatementResult(GetValueThen(Calljclcod4f_37(q9.s, ctx)), Val(q9)) IN IF IsAbrupt(q10) THEN q10 ELSE
  LET q11 == StatementResult(Declarejclcod4f_56(q10.s, ctx), Val(q10)) IN IF IsAbrupt(q11) THEN q11 ELSE
  LET q12 == StatementResult(Assignjclcod4f_58(q11.s, ctx), Val(q11)) IN IF IsAbrupt(q12) THEN q12 ELSE
  StatementResult(Assignjclcod4f_60(q12.s, ctx), Val(q12))
Bodyjclcod4f_1(s, f, ctx, args) ==
  LET env == ctx.lex s1 == CreateBindings(s, env, <<>>, TRUE, FALSE) IN
  LET varEnv == env s4 == CreateVarBindings(s1, env, <<>>, env, FALSE, {}) IN
  LET bodyCtx == [ctx EXCEPT !.lex = varEnv, !.var = varEnv] IN
  LET s6 == CreateLexicalDeclarations(s4, varEnv, <<[names |-> <<Units323>>, isConst |-> TRUE], [names |-> <<Units2004>>, isConst |-> FALSE], [names |-> <<Units2006>>, isConst |-> TRUE], [names |-> <<>>, isConst |-> TRUE], [names |-> <<>>, isConst |-> TRUE], [names |-> <<>>, isConst |-> TRUE]>>, 1) IN
  Statementsjclcod4f_61(s6, bodyCtx)
CodeRecordjclcod4f_1 == [id |-> CodeBasejclcod4f + 1, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 1, 700>>, naming |-> [naming |-> "static", sfi |-> Units2000, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_62(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_1, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_63(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units2000, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_62(l1.s, ctx, Str(Units2000))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Assignjclcod4f_65(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units1997, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Ok(t.s, False))
Units2031 == <<4588, 55407, 38, 18>>
Newjclcod4f_66(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units424, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE NewNamedAt(Units2031, Val(r), Ok(r.s, <<>>), Units424)
Declarejclcod4f_67(s, ctx) ==
  LET l1 == Ok(s, LocalReference(1, TRUE, Units323, TRUE)) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Newjclcod4f_66(l1.s, ctx)) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Units2032 == <<4588, 55407, 40, 47>>
Calljclcod4f_71(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_12(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units2032, Val(c).f, Val(c).this, Ok(c.s, <<Str(Units2009)>>), Units2007)
CodeRecordjclcod4f_7 == [id |-> CodeBasejclcod4f + 7, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 839, 863>>, naming |-> [naming |-> "anonymous", sfi |-> <<>>, inferred |-> <<>>], bare |-> FALSE]
Arrowjclcod4f_72(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_7, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Argumentsjclcod4f_73(s, ctx) ==
  LET a2 == Arrowjclcod4f_72(s, ctx, EmptyStr) IN IF IsAbrupt(a2) THEN a2 ELSE
  Ok(a2.s, <<Str(Units2010), Val(a2)>>)
Memberjclcod4f_74(s, ctx) ==
  LET r == LocalValue(s, 1, Units323) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units487), TRUE, Empty))
Units2033 == <<4588, 55407, 40, 10>>
Calljclcod4f_75(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_74(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units2033, Val(c).f, Val(c).this, Argumentsjclcod4f_73(c.s, ctx), Units2016)
Units2034 == <<4588, 55407, 41, 47>>
Calljclcod4f_77(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_12(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units2034, Val(c).f, Val(c).this, Ok(c.s, <<Str(Units2006)>>), Units2007)
CodeRecordjclcod4f_8 == [id |-> CodeBasejclcod4f + 8, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 901, 926>>, naming |-> [naming |-> "anonymous", sfi |-> <<>>, inferred |-> <<>>], bare |-> FALSE]
Arrowjclcod4f_78(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_8, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Argumentsjclcod4f_79(s, ctx) ==
  LET a2 == Arrowjclcod4f_78(s, ctx, EmptyStr) IN IF IsAbrupt(a2) THEN a2 ELSE
  Ok(a2.s, <<Str(Units2010), Val(a2)>>)
Units2035 == <<4588, 55407, 41, 10>>
Calljclcod4f_81(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_74(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units2035, Val(c).f, Val(c).this, Argumentsjclcod4f_79(c.s, ctx), Units2016)
Units2036 == <<4588, 55407, 42, 47>>
Calljclcod4f_83(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_12(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units2036, Val(c).f, Val(c).this, Ok(c.s, <<Str(Units2014)>>), Units2007)
Units2037 == StringUnits("target.addEventListener.once")
CodeRecordjclcod4f_9 == [id |-> CodeBasejclcod4f + 9, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 964, 988>>, naming |-> [naming |-> "anonymous", sfi |-> <<>>, inferred |-> Units2037], bare |-> FALSE]
Arrowjclcod4f_84(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_9, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Argumentsjclcod4f_86(s, ctx) ==
  LET a2 == Arrowjclcod4f_84(s, ctx, EmptyStr) IN IF IsAbrupt(a2) THEN a2 ELSE
  LET a3 == Objectjclcod4f_34(a2.s, ctx) IN IF IsAbrupt(a3) THEN a3 ELSE
  Ok(a3.s, <<Str(Units2010), Val(a2), Val(a3)>>)
Units2038 == <<4588, 55407, 42, 10>>
Calljclcod4f_88(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_74(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units2038, Val(c).f, Val(c).this, Argumentsjclcod4f_86(c.s, ctx), Units2016)
Units2039 == <<4588, 55407, 43, 24>>
Newjclcod4f_89(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units1093, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE NewNamedAt(Units2039, Val(r), Ok(r.s, <<Str(Units2010)>>), Units1093)
Argumentsjclcod4f_90(s, ctx) ==
  LET a1 == Newjclcod4f_89(s, ctx) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Memberjclcod4f_91(s, ctx) ==
  LET r == LocalValue(s, 1, Units323) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units1391), TRUE, Empty))
Units2040 == <<4588, 55407, 43, 10>>
Calljclcod4f_92(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_91(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units2040, Val(c).f, Val(c).this, Argumentsjclcod4f_90(c.s, ctx), Units2021)
Units2041 == <<4588, 55407, 44, 25>>
Calljclcod4f_94(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_52(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units2041, Val(c).f, Val(c).this, Ok(c.s, <<Str(Units2026)>>), Units2027)
Assignjclcod4f_95(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units1998, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), GetValueThen(Calljclcod4f_94(t.s, ctx)))
Units2042 == <<4588, 55407, 46, 24>>
Newjclcod4f_98(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units1093, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE NewNamedAt(Units2042, Val(r), Ok(r.s, <<Str(Units2010)>>), Units1093)
Argumentsjclcod4f_99(s, ctx) ==
  LET a1 == Newjclcod4f_98(s, ctx) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units2043 == <<4588, 55407, 46, 10>>
Calljclcod4f_101(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_91(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units2043, Val(c).f, Val(c).this, Argumentsjclcod4f_99(c.s, ctx), Units2021)
Units2044 == <<4588, 55407, 47, 26>>
Calljclcod4f_103(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_52(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units2044, Val(c).f, Val(c).this, Ok(c.s, <<Str(Units2026)>>), Units2027)
Assignjclcod4f_104(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units1999, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), GetValueThen(Calljclcod4f_103(t.s, ctx)))
Statementsjclcod4f_105(s, ctx) ==
  LET q1 == StatementResult(Assignjclcod4f_6(s, ctx), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  LET q2 == StatementResult(Assignjclcod4f_65(q1.s, ctx), Val(q1)) IN IF IsAbrupt(q2) THEN q2 ELSE
  LET q3 == StatementResult(Declarejclcod4f_67(q2.s, ctx), Val(q2)) IN IF IsAbrupt(q3) THEN q3 ELSE
  LET q4 == StatementResult(Declarejclcod4f_11(q3.s, ctx), Val(q3)) IN IF IsAbrupt(q4) THEN q4 ELSE
  LET q5 == StatementResult(GetValueThen(Calljclcod4f_75(q4.s, ctx)), Val(q4)) IN IF IsAbrupt(q5) THEN q5 ELSE
  LET q6 == StatementResult(GetValueThen(Calljclcod4f_81(q5.s, ctx)), Val(q5)) IN IF IsAbrupt(q6) THEN q6 ELSE
  LET q7 == StatementResult(GetValueThen(Calljclcod4f_88(q6.s, ctx)), Val(q6)) IN IF IsAbrupt(q7) THEN q7 ELSE
  LET q8 == StatementResult(GetValueThen(Calljclcod4f_92(q7.s, ctx)), Val(q7)) IN IF IsAbrupt(q8) THEN q8 ELSE
  LET q9 == StatementResult(Assignjclcod4f_95(q8.s, ctx), Val(q8)) IN IF IsAbrupt(q9) THEN q9 ELSE
  LET q10 == StatementResult(Assignjclcod4f_39(q9.s, ctx), Val(q9)) IN IF IsAbrupt(q10) THEN q10 ELSE
  LET q11 == StatementResult(GetValueThen(Calljclcod4f_101(q10.s, ctx)), Val(q10)) IN IF IsAbrupt(q11) THEN q11 ELSE
  StatementResult(Assignjclcod4f_104(q11.s, ctx), Val(q11))
Bodyjclcod4f_6(s, f, ctx, args) ==
  LET env == ctx.lex s1 == CreateBindings(s, env, <<>>, TRUE, FALSE) IN
  LET varEnv == env s4 == CreateVarBindings(s1, env, <<>>, env, FALSE, {}) IN
  LET bodyCtx == [ctx EXCEPT !.lex = varEnv, !.var = varEnv] IN
  LET s6 == CreateLexicalDeclarations(s4, varEnv, <<[names |-> <<>>, isConst |-> TRUE], [names |-> <<Units2004>>, isConst |-> FALSE]>>, 1) IN
  Statementsjclcod4f_105(s6, bodyCtx)
CodeRecordjclcod4f_6 == [id |-> CodeBasejclcod4f + 6, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 701, 1179>>, naming |-> [naming |-> "static", sfi |-> Units2001, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_106(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_6, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_107(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units2001, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_106(l1.s, ctx, Str(Units2001))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Unaryjclcod4f_108(s, ctx) ==
  UnaryThen("!", IdentifierValue(s, ctx.lex, Units1996, TRUE, <<>>))
Units2045 == StringUnits("first,third")
Binaryjclcod4f_109(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units1998, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE EqualityRightThen(Val(r), "===", Ok(r.s, Str(Units2045)))
Binaryjclcod4f_110(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units1999, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE EqualityRightThen(Val(r), "===", Ok(r.s, Str(Units2009)))
Logicaljclcod4f_111(s, ctx) ==
  LET r == Binaryjclcod4f_109(s, ctx) IN IF IsAbrupt(r) THEN r ELSE IF ~ToBooleanValue(Val(r)) THEN r ELSE Binaryjclcod4f_110(r.s, ctx)
Units2046 == StringUnits("first,second,third")
Binaryjclcod4f_112(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units1998, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE EqualityRightThen(Val(r), "===", Ok(r.s, Str(Units2046)))
Units2047 == StringUnits("first,second")
Binaryjclcod4f_113(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units1999, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE EqualityRightThen(Val(r), "===", Ok(r.s, Str(Units2047)))
Logicaljclcod4f_114(s, ctx) ==
  LET r == Binaryjclcod4f_112(s, ctx) IN IF IsAbrupt(r) THEN r ELSE IF ~ToBooleanValue(Val(r)) THEN r ELSE Binaryjclcod4f_113(r.s, ctx)
Conditionaljclcod4f_115(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units1997, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE IF ToBooleanValue(Val(r)) THEN Logicaljclcod4f_111(r.s, ctx) ELSE Logicaljclcod4f_114(r.s, ctx)
Logicaljclcod4f_116(s, ctx) ==
  LET r == Unaryjclcod4f_108(s, ctx) IN IF IsAbrupt(r) THEN r ELSE IF ToBooleanValue(Val(r)) THEN r ELSE Conditionaljclcod4f_115(r.s, ctx)
CodeRecordjclcod4f_10 == [id |-> CodeBasejclcod4f + 10, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 1180, 1363>>, naming |-> [naming |-> "static", sfi |-> Units2002, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_117(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_10, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_118(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units2002, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_117(l1.s, ctx, Str(Units2002))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Codejclcod4f_1(s, f, ctx, args) ==
  LET r == Bodyjclcod4f_1([s EXCEPT !.frame = <<Empty, Empty, Empty>>], f, ctx, args) IN [r EXCEPT !.s.frame = s.frame]
Codejclcod4f_2(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  LET e == GetValueThen(Calljclcod4f_13(i.s, i.ctx)) IN IF IsAbrupt(e) THEN e ELSE Abrupt(e.s, Completion("return", Val(e), Empty))
Codejclcod4f_3(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  Statementsjclcod4f_21(i.s, i.ctx)
Codejclcod4f_4(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  LET e == GetValueThen(Calljclcod4f_25(i.s, i.ctx)) IN IF IsAbrupt(e) THEN e ELSE Abrupt(e.s, Completion("return", Val(e), Empty))
Codejclcod4f_5(s, f, ctx, args) ==
  LET r == Bodyjclcod4f_5([s EXCEPT !.frame = <<Empty>>], f, ctx, args) IN [r EXCEPT !.s.frame = s.frame]
Codejclcod4f_6(s, f, ctx, args) ==
  LET r == Bodyjclcod4f_6([s EXCEPT !.frame = <<Empty>>], f, ctx, args) IN [r EXCEPT !.s.frame = s.frame]
Codejclcod4f_7(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  LET e == GetValueThen(Calljclcod4f_71(i.s, i.ctx)) IN IF IsAbrupt(e) THEN e ELSE Abrupt(e.s, Completion("return", Val(e), Empty))
Codejclcod4f_8(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  LET e == GetValueThen(Calljclcod4f_77(i.s, i.ctx)) IN IF IsAbrupt(e) THEN e ELSE Abrupt(e.s, Completion("return", Val(e), Empty))
Codejclcod4f_9(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  LET e == GetValueThen(Calljclcod4f_83(i.s, i.ctx)) IN IF IsAbrupt(e) THEN e ELSE Abrupt(e.s, Completion("return", Val(e), Empty))
Codejclcod4f_10(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  LET e == Logicaljclcod4f_116(i.s, i.ctx) IN IF IsAbrupt(e) THEN e ELSE Abrupt(e.s, Completion("return", Val(e), Empty))
VARIABLE heap
vars == <<heap>>
Step1(a) ==
  LET s == StepStart(a[1])
      converted == [s |-> s, args |-> <<>>]
  IN FaultActionOf(s, <<99, 104, 101, 99, 107>>, converted, {}, a, "check throws: ", ", at model.ts:8")
check == heap' \in ApplyTo(Step1, <<heap>>)
Step2(a) ==
  LET s == StepStart(a[1])
      converted == [s |-> s, args |-> <<>>]
  IN FaultActionOf(s, <<99, 104, 101, 99, 107, 87, 105, 116, 104, 111, 117, 116, 82, 101, 109, 111, 118, 97, 108>>, converted, {}, a, "checkWithoutRemoval throws: ", ", at model.ts:35")
checkWithoutRemoval == heap' \in ApplyTo(Step2, <<heap>>)
Check3(a) ==
  LET converted == [s |-> StepStart(a[1]), args |-> <<>>]
  IN HoldsOf(converted.s, <<104, 111, 108, 100, 115>>, converted.args)
holds == ApplyTo(Check3, <<heap>>)
InitialSet == ApplyTo(InitialStates, InitialState)
Init == heap \in InitialSet
Next == \/ check
        \/ checkWithoutRemoval
Spec == /\ Init
        /\ [][Next]_vars
====