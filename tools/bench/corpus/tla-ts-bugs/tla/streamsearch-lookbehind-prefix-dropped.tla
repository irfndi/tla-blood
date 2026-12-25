---- MODULE ProgramCode ----
EXTENDS ESRuntime, ESCanonical
CodeBasejclcod4f == 453
LoopBasejclcod4f == 97
Units14 == StringUnits("0")
Units15 == StringUnits("1")
Array4vvz4ohb_174(s, ctx) ==
  LET a == ArrayCreate(s, 0, Intrinsic(s, "ArrayPrototype")) IN
  ArrayLiteralThen(Val(a), Ok(a.s, 0))
Units48 == StringUnits("push")
Units51 == StringUnits("end")
Units52 == StringUnits("start")
Units53 == StringUnits("join")
Units59 == StringUnits("parts")
Units112 == StringUnits("value")
Units167 == StringUnits("from")
Units289 == StringUnits("data")
Units298 == StringUnits("toString")
Units339 == StringUnits("latin1")
Units1408 == StringUnits("chunk")
Units1422 == StringUnits("destroy")
Units3206 == StringUnits("tested")
Units3207 == StringUnits("expected")
Units3208 == StringUnits("searchChunks")
Units3209 == StringUnits("check")
Units3210 == StringUnits("checkAligned")
Units3211 == StringUnits("holds")
MemberValuejclcod4f_2(s, ctx, pos) ==
  LET r == IdentifierValue(s, ctx.lex, Units97, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE PropertyValue(r.s, Val(r), Str(Units154), pos)
Declarejclcod4f_7(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units3206, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, False)) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Declarejclcod4f_8(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units59, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, Str(<<>>))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Declarejclcod4f_9(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units3207, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, Str(<<>>))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Units3215 == StringUnits("pieces")
Declarejclcod4f_11(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units3215, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Array4vvz4ohb_174(l1.s, ctx)) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Units1886 == StringUnits("text")
Declarejclcod4f_12(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units1886, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, Str(<<>>))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Units3216 == <<4588, 55407, 13, 42>>
Memberjclcod4f_14(s, ctx) ==
  LET r == MemberValuejclcod4f_2(s, ctx, Units3216) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units167), TRUE, Empty))
Units3217 == <<4588, 55407, 13, 49>>
Units3218 == StringUnits("-->")
Units3219 == StringUnits("buffer.Buffer.from")
Calljclcod4f_15(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_14(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units3217, Val(c).f, Val(c).this, Ok(c.s, <<Str(Units3218)>>), Units3219)
Argumentsjclcod4f_16(s, ctx) ==
  LET a2 == LocalValue(s, 3, Units52) IN IF IsAbrupt(a2) THEN a2 ELSE
  LET a3 == LocalValue(a2.s, 4, Units51) IN IF IsAbrupt(a3) THEN a3 ELSE
  Ok(a3.s, <<Str(Units339), Val(a2), Val(a3)>>)
Memberjclcod4f_17(s, ctx) ==
  LET r == LocalValue(s, 2, Units289) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units298), TRUE, Empty))
Units3220 == <<4588, 55407, 14, 28>>
Units3221 == StringUnits("data.toString")
Calljclcod4f_18(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_17(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units3220, Val(c).f, Val(c).this, Argumentsjclcod4f_16(c.s, ctx), Units3221)
Assignjclcod4f_22(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units1886, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE LET old == GetValue(t.s, Val(t)) IN IF IsAbrupt(old) THEN old ELSE CompoundThen(Val(t), Val(old), "+", GetValueThen(Calljclcod4f_18(old.s, ctx)))
Ifjclcod4f_23(s, ctx) ==
  LET r == LocalValue(s, 2, Units289) IN IF IsAbrupt(r) THEN r ELSE IF ToBooleanValue(Val(r)) THEN UpdateEmptyThen(Undefined, Assignjclcod4f_22(r.s, ctx)) ELSE Ok(r.s, Undefined)
Units3222 == StringUnits("MATCH")
Argumentsjclcod4f_24(s, ctx) ==
  LET a1 == IdentifierValue(s, ctx.lex, Units1886, TRUE, <<>>) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1), Str(Units3222)>>)
Memberjclcod4f_25(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units3215, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units48), TRUE, Empty))
Units3223 == <<4588, 55407, 16, 14>>
Units3224 == StringUnits("pieces.push")
Calljclcod4f_26(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_25(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units3223, Val(c).f, Val(c).this, Argumentsjclcod4f_24(c.s, ctx), Units3224)
Assignjclcod4f_27(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units1886, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Ok(t.s, Str(<<>>)))
Statementsjclcod4f_28(s, ctx) ==
  LET q1 == StatementResult(GetValueThen(Calljclcod4f_26(s, ctx)), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  StatementResult(Assignjclcod4f_27(q1.s, ctx), Val(q1))
Units3225 == StringUnits("isMatch")
Ifjclcod4f_29(s, ctx) ==
  LET r == LocalValue(s, 1, Units3225) IN IF IsAbrupt(r) THEN r ELSE IF ToBooleanValue(Val(r)) THEN UpdateEmptyThen(Undefined, Statementsjclcod4f_28(r.s, ctx)) ELSE Ok(r.s, Undefined)
Statementsjclcod4f_30(s, ctx) ==
  LET q1 == StatementResult(Ifjclcod4f_23(s, ctx), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  StatementResult(Ifjclcod4f_29(q1.s, ctx), Val(q1))
Bodyjclcod4f_2(s, f, ctx, args) ==
  LET bodyCtx == [ctx EXCEPT !.var = ctx.lex] IN
  Statementsjclcod4f_30(s, bodyCtx)
CodeRecordjclcod4f_2 == [id |-> CodeBasejclcod4f + 2, strict |-> TRUE, kind |-> "normal", length |-> 4, sourceText |-> <<300734575, 122, 292>>, naming |-> [naming |-> "anonymous", sfi |-> <<>>, inferred |-> <<>>], bare |-> TRUE]
Arrowjclcod4f_31(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_2, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Argumentsjclcod4f_32(s, ctx) ==
  LET a1 == GetValueThen(Calljclcod4f_15(s, ctx)) IN IF IsAbrupt(a1) THEN a1 ELSE
  LET a2 == Arrowjclcod4f_31(a1.s, ctx, EmptyStr) IN IF IsAbrupt(a2) THEN a2 ELSE
  Ok(a2.s, <<Val(a1), Val(a2)>>)
Units3226 == StringUnits("StreamSearch")
Units3227 == <<4588, 55407, 13, 18>>
Newjclcod4f_33(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units3226, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE NewNamedAt(Units3227, Val(r), Argumentsjclcod4f_32(r.s, ctx), Units3226)
Units3228 == StringUnits("search")
Declarejclcod4f_34(s, ctx) ==
  LET l1 == Ok(s, LocalReference(2, TRUE, Units3228, TRUE)) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Newjclcod4f_33(l1.s, ctx)) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
LoopIdjclcod4f_1 == LoopBasejclcod4f + 1
Argumentsjclcod4f_35(s, ctx) ==
  LET a1 == LocalValue(s, 3, Units1408) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units3229 == <<4588, 55407, 20, 65>>
Memberjclcod4f_37(s, ctx) ==
  LET r == MemberValuejclcod4f_2(s, ctx, Units3229) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units167), TRUE, Empty))
Units3230 == <<4588, 55407, 20, 72>>
Calljclcod4f_38(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_37(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units3230, Val(c).f, Val(c).this, Argumentsjclcod4f_35(c.s, ctx), Units3219)
Argumentsjclcod4f_39(s, ctx) ==
  LET a1 == GetValueThen(Calljclcod4f_38(s, ctx)) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Memberjclcod4f_40(s, ctx) ==
  LET r == LocalValue(s, 2, Units3228) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units48), TRUE, Empty))
Units3231 == <<4588, 55407, 20, 53>>
Units3232 == StringUnits("search.push")
Calljclcod4f_41(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_40(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units3231, Val(c).f, Val(c).this, Argumentsjclcod4f_39(c.s, ctx), Units3232)
Units3233 == StringUnits("<!-- a --")
Units1945 == StringUnits("second")
Arrayjclcod4f_42(s, ctx) ==
  LET a == ArrayCreate(s, 0, Intrinsic(s, "ArrayPrototype")) IN
  ArrayLiteralThen(Val(a), LET e1 == ArrayElementResult(Val(a), Str(Units14), Ok(a.s, Str(Units3233))) IN IF IsAbrupt(e1) THEN e1 ELSE
  LET e2 == ArrayElementResult(Val(a), Str(Units15), LocalValue(e1.s, 1, Units1945)) IN IF IsAbrupt(e2) THEN e2 ELSE
  Ok(e2.s, 2))
ForInOfjclcod4f_43(s, ctx) ==
  BreakTargetThen(ForInOfHeadThen(ctx, [id |-> LoopIdjclcod4f_1, labels |-> {}, lets |-> <<>>, it |-> Empty, iterationKind |-> "iterate", iteratorKind |-> "sync", text |-> Empty], Arrayjclcod4f_42([s EXCEPT !.frame[3] = Empty], ctx)))
Memberjclcod4f_44(s, ctx) ==
  LET r == LocalValue(s, 2, Units3228) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units1422), TRUE, Empty))
Units3234 == <<4588, 55407, 21, 10>>
Units3235 == StringUnits("search.destroy")
Calljclcod4f_45(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_44(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units3234, Val(c).f, Val(c).this, Ok(c.s, <<>>), Units3235)
Argumentsjclcod4f_46(s, ctx) ==
  LET a1 == IdentifierValue(s, ctx.lex, Units1886, TRUE, <<>>) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units3236 == <<4588, 55407, 22, 10>>
Calljclcod4f_48(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_25(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units3236, Val(c).f, Val(c).this, Argumentsjclcod4f_46(c.s, ctx), Units3224)
Memberjclcod4f_49(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units3215, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units53), TRUE, Empty))
Units3237 == <<4588, 55407, 23, 18>>
Units3238 == StringUnits("|")
Units3239 == StringUnits("pieces.join")
Calljclcod4f_50(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_49(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units3237, Val(c).f, Val(c).this, Ok(c.s, <<Str(Units3238)>>), Units3239)
Assignjclcod4f_51(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units59, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), GetValueThen(Calljclcod4f_50(t.s, ctx)))
Statementsjclcod4f_52(s, ctx) ==
  LET q1 == StatementResult(Declarejclcod4f_11(s, ctx), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  LET q2 == StatementResult(Declarejclcod4f_12(q1.s, ctx), Val(q1)) IN IF IsAbrupt(q2) THEN q2 ELSE
  LET q3 == StatementResult(Declarejclcod4f_34(q2.s, ctx), Val(q2)) IN IF IsAbrupt(q3) THEN q3 ELSE
  LET q4 == StatementResult(ForInOfjclcod4f_43(q3.s, ctx), Val(q3)) IN IF IsAbrupt(q4) THEN q4 ELSE
  LET q5 == StatementResult(GetValueThen(Calljclcod4f_45(q4.s, ctx)), Val(q4)) IN IF IsAbrupt(q5) THEN q5 ELSE
  LET q6 == StatementResult(GetValueThen(Calljclcod4f_48(q5.s, ctx)), Val(q5)) IN IF IsAbrupt(q6) THEN q6 ELSE
  StatementResult(Assignjclcod4f_51(q6.s, ctx), Val(q6))
Bodyjclcod4f_1(s, f, ctx, args) ==
  LET env == ctx.lex s1 == CreateBindings(s, env, <<>>, TRUE, FALSE) IN
  LET b1 == LocalInitialize(s1, 1, Arg(args, 1)) IN IF IsAbrupt(b1) THEN b1 ELSE
  LET varEnv == env s4 == CreateVarBindings(b1.s, env, <<>>, env, FALSE, {}) IN
  LET bodyCtx == [ctx EXCEPT !.lex = varEnv, !.var = varEnv] IN
  LET s6 == CreateLexicalDeclarations(s4, varEnv, <<[names |-> <<Units3215>>, isConst |-> TRUE], [names |-> <<Units1886>>, isConst |-> FALSE], [names |-> <<>>, isConst |-> TRUE]>>, 1) IN
  Statementsjclcod4f_52(s6, bodyCtx)
CodeRecordjclcod4f_1 == [id |-> CodeBasejclcod4f + 1, strict |-> TRUE, kind |-> "normal", length |-> 1, sourceText |-> <<300734575, 1, 450>>, naming |-> [naming |-> "static", sfi |-> Units3208, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_53(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_1, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_54(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units3208, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_53(l1.s, ctx, Str(Units3208))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Assignjclcod4f_55(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units3206, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Ok(t.s, True))
Units3240 == StringUnits("<!-- a -|MATCH|b")
Assignjclcod4f_56(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units3207, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Ok(t.s, Str(Units3240)))
Units3241 == <<4588, 55407, 29, 3>>
Units3242 == StringUnits("->b")
Calljclcod4f_57(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units3208, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units3241, Val(c), Undefined, Ok(c.s, <<Str(Units3242)>>), Units3208)
Statementsjclcod4f_58(s, ctx) ==
  LET q1 == StatementResult(Assignjclcod4f_55(s, ctx), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  LET q2 == StatementResult(Assignjclcod4f_56(q1.s, ctx), Val(q1)) IN IF IsAbrupt(q2) THEN q2 ELSE
  StatementResult(GetValueThen(Calljclcod4f_57(q2.s, ctx)), Val(q2))
CodeRecordjclcod4f_3 == [id |-> CodeBasejclcod4f + 3, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 451, 532>>, naming |-> [naming |-> "static", sfi |-> Units3209, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_59(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_3, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_60(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units3209, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_59(l1.s, ctx, Str(Units3209))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Units3243 == StringUnits("<!-- a |MATCH|b")
Assignjclcod4f_62(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units3207, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Ok(t.s, Str(Units3243)))
Units3244 == <<4588, 55407, 35, 3>>
Units3245 == StringUnits(">b")
Calljclcod4f_63(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units3208, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units3244, Val(c), Undefined, Ok(c.s, <<Str(Units3245)>>), Units3208)
Statementsjclcod4f_64(s, ctx) ==
  LET q1 == StatementResult(Assignjclcod4f_55(s, ctx), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  LET q2 == StatementResult(Assignjclcod4f_62(q1.s, ctx), Val(q1)) IN IF IsAbrupt(q2) THEN q2 ELSE
  StatementResult(GetValueThen(Calljclcod4f_63(q2.s, ctx)), Val(q2))
CodeRecordjclcod4f_4 == [id |-> CodeBasejclcod4f + 4, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 533, 612>>, naming |-> [naming |-> "static", sfi |-> Units3210, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_65(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_4, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_66(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units3210, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_65(l1.s, ctx, Str(Units3210))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Unaryjclcod4f_67(s, ctx) ==
  UnaryThen("!", IdentifierValue(s, ctx.lex, Units3206, TRUE, <<>>))
Binaryjclcod4f_68(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units59, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE EqualityRightThen(Val(r), "===", IdentifierValue(r.s, ctx.lex, Units3207, TRUE, <<>>))
Logicaljclcod4f_69(s, ctx) ==
  LET r == Unaryjclcod4f_67(s, ctx) IN IF IsAbrupt(r) THEN r ELSE IF ToBooleanValue(Val(r)) THEN r ELSE Binaryjclcod4f_68(r.s, ctx)
CodeRecordjclcod4f_5 == [id |-> CodeBasejclcod4f + 5, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 613, 647>>, naming |-> [naming |-> "static", sfi |-> Units3211, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_70(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_5, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_71(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units3211, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_70(l1.s, ctx, Str(Units3211))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Codejclcod4f_1(s, f, ctx, args) ==
  LET r == Bodyjclcod4f_1([s EXCEPT !.frame = <<Empty, Empty, Empty>>], f, ctx, args) IN [r EXCEPT !.s.frame = s.frame]
Codejclcod4f_2(s, f, ctx, args) ==
  LET r == Bodyjclcod4f_2([s EXCEPT !.frame = <<Arg(args, 1), Arg(args, 2), Arg(args, 3), Arg(args, 4)>>], f, ctx, args) IN [r EXCEPT !.s.frame = s.frame]
Codejclcod4f_3(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  Statementsjclcod4f_58(i.s, i.ctx)
Codejclcod4f_4(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  Statementsjclcod4f_64(i.s, i.ctx)
Codejclcod4f_5(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  LET e == Logicaljclcod4f_69(i.s, i.ctx) IN IF IsAbrupt(e) THEN e ELSE Abrupt(e.s, Completion("return", Val(e), Empty))
Loopjclcod4f_1(s, ctx, loop, v) ==
  LET it == loop.it IN LET r == Call(s, it.next, it.iterator, <<>>) IN IF IsAbrupt(r) THEN r ELSE IF ~IsObject(Val(r)) THEN IteratorResultError(r.s, Val(r)) ELSE
    LET done == IteratorComplete(r.s, Val(r)) IN IF IsAbrupt(done) THEN done ELSE IF Val(done) THEN Ok(done.s, v) ELSE
    LET value == Get(done.s, Val(r), Str(Units112)) IN IF IsAbrupt(value) THEN value ELSE
    LET bound == ResultThen(ctx, LocalInitialize(value.s, 3, Val(value))) IN IF IsAbrupt(bound) THEN ForInOfClose(loop, it, bound) ELSE
    ForInOfStatementThen(ctx, loop, it, v, GetValueThen(Calljclcod4f_41(bound.s, Val(bound))))
VARIABLE heap
vars == <<heap>>
Step1(a) ==
  LET s == StepStart(a[1])
      converted == [s |-> s, args |-> <<>>]
  IN FaultActionOf(s, <<99, 104, 101, 99, 107>>, converted, {}, a, "check throws: ", ", at model.ts:26")
check == heap' \in ApplyTo(Step1, <<heap>>)
Step2(a) ==
  LET s == StepStart(a[1])
      converted == [s |-> s, args |-> <<>>]
  IN FaultActionOf(s, <<99, 104, 101, 99, 107, 65, 108, 105, 103, 110, 101, 100>>, converted, {}, a, "checkAligned throws: ", ", at model.ts:32")
checkAligned == heap' \in ApplyTo(Step2, <<heap>>)
Check3(a) ==
  LET converted == [s |-> StepStart(a[1]), args |-> <<>>]
  IN HoldsOf(converted.s, <<104, 111, 108, 100, 115>>, converted.args)
holds == ApplyTo(Check3, <<heap>>)
InitialSet == ApplyTo(InitialStates, InitialState)
Init == heap \in InitialSet
Next == \/ check
        \/ checkAligned
Spec == /\ Init
        /\ [][Next]_vars
====