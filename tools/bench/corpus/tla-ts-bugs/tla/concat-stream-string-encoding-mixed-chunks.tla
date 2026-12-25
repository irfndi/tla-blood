---- MODULE ProgramCode ----
EXTENDS ESRuntime, ESCanonical
CodeBasejclcod4f == 1031
LoopBasejclcod4f == 193
Units14 == StringUnits("0")
Units15 == StringUnits("1")
Units48 == StringUnits("push")
Units59 == StringUnits("parts")
Units115 == StringUnits("value")
Units166 == StringUnits("string")
Units172 == StringUnits("from")
Units224 == StringUnits("encoding")
Units561 == StringUnits("name")
Units692 == StringUnits("error")
Units735 == StringUnits("x")
Units742 == StringUnits("concat")
Units890 == StringUnits("subarray")
Units2575 == StringUnits("2")
Units2665 == StringUnits("stream")
MemberValuenve86xys_7927(s, ctx, pos) ==
  LET r == IdentifierValue(s, ctx.lex, Units99, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE PropertyValue(r.s, Val(r), Str(Units159), pos)
Units5082 == StringUnits("getBody")
Units5087 == StringUnits("body")
Units5142 == StringUnits("part")
Units7029 == StringUnits("tested")
Units7030 == StringUnits("bufferThenString")
Units7031 == StringUnits("splitCharacter")
Units7032 == StringUnits("expectedSplit")
Units7033 == StringUnits("collect")
Units7034 == StringUnits("check")
Units7035 == StringUnits("stringFirstAndBuffersOnly")
Units7036 == StringUnits("holds")
Units7040 == StringUnits("./module.js")
ImportCalljclcod4f_11(s, ctx) ==
  LET r == Ok(s, Str(Units7040)) IN IF IsAbrupt(r) THEN r ELSE LET o == Ok(r.s, Undefined) IN IF IsAbrupt(o) THEN o ELSE HostImportCall(o.s, 300734575, Val(r), Val(o))
Awaitjclcod4f_12(s, ctx) == AwaitThen(GetValueThen(ImportCalljclcod4f_11(s, ctx)))
Resume17(pos, r) ==
  IF IsAbrupt(r)
  THEN r
  ELSE PropertyValue(r.s, Val(r), Str(Units87), pos)
MemberValuejclcod4f_13(s, ctx, pos) ==
  LET r == Awaitjclcod4f_12(s, ctx)
  IN  IF IsSuspended(r) THEN Pass(r, "Code", <<17, pos>>) ELSE Resume17(pos, r)
Units7041 == <<4588, 55407, 7, 46>>
Resume19(l1, susp19) == InitializeReferencedThen(Val(l1), susp19)
Units7042 == <<18>>
Resume18(d1) == IF IsAbrupt(d1) THEN d1 ELSE Ok(d1.s, Empty)
Declarejclcod4f_14(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units742, TRUE)
  IN
  IF IsAbrupt(l1)
  THEN l1
  ELSE
  LET d1 ==
        LET susp19 == MemberValuejclcod4f_13(l1.s, ctx, Units7041)
        IN
        IF IsSuspended(susp19)
        THEN Pass(susp19, "Code", <<19, l1>>)
        ELSE Resume19(l1, susp19)
  IN  IF IsSuspended(d1) THEN Pass(d1, "Code", Units7042) ELSE Resume18(d1)
Declarejclcod4f_15(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units7029, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, False)) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Declarejclcod4f_16(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units7030, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, Str(<<>>))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Declarejclcod4f_17(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units7031, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, Str(<<>>))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Declarejclcod4f_18(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units7032, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, Str(<<>>))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Objectjclcod4f_19(s, ctx) ==
  LET o == OrdinaryObjectCreate(s, Intrinsic(s, "ObjectPrototype")) IN
  LET p1 == CreateDataThen(Val(o), Str(Units224), Ok(o.s, Str(Units166))) IN IF IsAbrupt(p1) THEN p1 ELSE
  Ok(p1.s, Val(o))
Argumentsjclcod4f_20(s, ctx) ==
  LET a1 == Objectjclcod4f_19(s, ctx) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units7043 == <<4588, 55407, 15, 18>>
Calljclcod4f_21(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units742, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units7043, Val(c), Undefined, Argumentsjclcod4f_20(c.s, ctx), Units742)
Declarejclcod4f_22(s, ctx) ==
  LET l1 == Ok(s, LocalReference(2, TRUE, Units2665, TRUE)) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), GetValueThen(Calljclcod4f_21(l1.s, ctx))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
LoopIdjclcod4f_1 == LoopBasejclcod4f + 1
Argumentsjclcod4f_23(s, ctx) ==
  LET a1 == LocalValue(s, 3, Units5142) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
MemberValuejclcod4f_24(s, ctx, pos) ==
  LET r == LocalValue(s, 2, Units2665) IN IF IsAbrupt(r) THEN r ELSE PropertyValue(r.s, Val(r), Str(Units5087), pos)
Units7044 == <<4588, 55407, 16, 36>>
Memberjclcod4f_25(s, ctx) ==
  LET r == MemberValuejclcod4f_24(s, ctx, Units7044) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units48), TRUE, Empty))
Units7045 == <<4588, 55407, 16, 41>>
Units7046 == StringUnits("stream.body.push")
Calljclcod4f_26(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_25(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units7045, Val(c).f, Val(c).this, Argumentsjclcod4f_23(c.s, ctx), Units7046)
ForInOfjclcod4f_27(s, ctx) ==
  BreakTargetThen(ForInOfHeadThen(ctx, [id |-> LoopIdjclcod4f_1, labels |-> {}, lets |-> <<>>, it |-> Empty, iterationKind |-> "iterate", iteratorKind |-> "sync", text |-> Units59], LocalValue([s EXCEPT !.frame[3] = Empty], 1, Units59)))
Memberjclcod4f_28(s, ctx) ==
  LET r == LocalValue(s, 2, Units2665) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units5082), TRUE, Empty))
Units7047 == <<4588, 55407, 18, 19>>
Units7048 == StringUnits("stream.getBody")
Calljclcod4f_29(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_28(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units7047, Val(c).f, Val(c).this, Ok(c.s, <<>>), Units7048)
Statementsjclcod4f_30(s, ctx) ==
  StatementResult(ReturnValueThen(GetValueThen(Calljclcod4f_29(s, ctx))), Empty)
MemberValuejclcod4f_31(s, ctx, pos) ==
  LET r == LocalValue(s, 4, Units692) IN IF IsAbrupt(r) THEN r ELSE PropertyValue(r.s, Val(r), Str(Units561), pos)
Units7049 == StringUnits("threw ")
Units7050 == <<4588, 55407, 20, 29>>
Binaryjclcod4f_32(s, ctx) ==
  LET r == Ok(s, Str(Units7049)) IN IF IsAbrupt(r) THEN r ELSE BinaryRightThen(Val(r), "+", MemberValuejclcod4f_31(r.s, ctx, Units7050))
Statementsjclcod4f_33(s, ctx) ==
  StatementResult(ReturnValueThen(Binaryjclcod4f_32(s, ctx)), Empty)
Tryjclcod4f_34(s, ctx) ==
  LET r == Statementsjclcod4f_30(s, ctx) IN
  LET c == IF r.c.type = "throw" THEN IF IsExiting(r.s) THEN r ELSE Statementsjclcod4f_33(LocalInitialize(r.s, 4, r.c.value).s, ctx) ELSE r IN
  UpdateEmptyThen(Undefined, c)
Statementsjclcod4f_35(s, ctx) ==
  LET q1 == StatementResult(Declarejclcod4f_22(s, ctx), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  LET q2 == StatementResult(ForInOfjclcod4f_27(q1.s, ctx), Val(q1)) IN IF IsAbrupt(q2) THEN q2 ELSE
  StatementResult(Tryjclcod4f_34(q2.s, ctx), Val(q2))
Bodyjclcod4f_1(s, f, ctx, args) ==
  LET bodyCtx == [ctx EXCEPT !.var = ctx.lex] IN
  Statementsjclcod4f_35(s, bodyCtx)
CodeRecordjclcod4f_1 == [id |-> CodeBasejclcod4f + 1, strict |-> TRUE, kind |-> "normal", length |-> 1, sourceText |-> <<300734575, 1, 210>>, naming |-> [naming |-> "static", sfi |-> Units7033, inferred |-> Empty], bare |-> TRUE]
Arrowjclcod4f_36(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_1, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_37(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units7033, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_36(l1.s, ctx, Str(Units7033))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Assignjclcod4f_38(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units7029, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Ok(t.s, True))
Units7051 == <<4588, 55407, 26, 23>>
Memberjclcod4f_40(s, ctx) ==
  LET r == MemberValuenve86xys_7927(s, ctx, Units7051) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units172), TRUE, Empty))
Units7052 == <<4588, 55407, 26, 30>>
Units7053 == <<8364>>
Units7054 == StringUnits("buffer.Buffer.from")
Calljclcod4f_41(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_40(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units7052, Val(c).f, Val(c).this, Ok(c.s, <<Str(Units7053)>>), Units7054)
Units7055 == StringUnits("euro")
Declarejclcod4f_42(s, ctx) ==
  LET l1 == Ok(s, LocalReference(1, TRUE, Units7055, TRUE)) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), GetValueThen(Calljclcod4f_41(l1.s, ctx))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Units7056 == <<4588, 55407, 27, 38>>
Memberjclcod4f_44(s, ctx) ==
  LET r == MemberValuenve86xys_7927(s, ctx, Units7056) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units172), TRUE, Empty))
Units7057 == <<4588, 55407, 27, 45>>
Units6427 == StringUnits("ab")
Calljclcod4f_45(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_44(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units7057, Val(c).f, Val(c).this, Ok(c.s, <<Str(Units6427)>>), Units7054)
Units7058 == StringUnits("cd")
Arrayjclcod4f_46(s, ctx) ==
  LET a == ArrayCreate(s, 0, Intrinsic(s, "ArrayPrototype")) IN
  ArrayLiteralThen(Val(a), LET e1 == ArrayElementResult(Val(a), Str(Units14), GetValueThen(Calljclcod4f_45(a.s, ctx))) IN IF IsAbrupt(e1) THEN e1 ELSE
  LET e2 == ArrayElementResult(Val(a), Str(Units15), Ok(e1.s, Str(Units7058))) IN IF IsAbrupt(e2) THEN e2 ELSE
  Ok(e2.s, 2))
Argumentsjclcod4f_47(s, ctx) ==
  LET a1 == Arrayjclcod4f_46(s, ctx) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units7059 == <<4588, 55407, 27, 22>>
Calljclcod4f_48(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units7033, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units7059, Val(c), Undefined, Argumentsjclcod4f_47(c.s, ctx), Units7033)
Assignjclcod4f_49(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units7030, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), GetValueThen(Calljclcod4f_48(t.s, ctx)))
Memberjclcod4f_50(s, ctx) ==
  LET r == LocalValue(s, 1, Units7055) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units890), TRUE, Empty))
Units7060 == <<4588, 55407, 28, 58>>
Units7061 == StringUnits("euro.subarray")
Calljclcod4f_51(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_50(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units7060, Val(c).f, Val(c).this, Ok(c.s, <<Num([k |-> "int", neg |-> FALSE, i |-> 0, m |-> <<>>, e |-> 0]), Num([k |-> "int", neg |-> FALSE, i |-> 1, m |-> <<>>, e |-> 0])>>), Units7061)
Units7062 == <<4588, 55407, 28, 79>>
Calljclcod4f_53(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_50(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units7062, Val(c).f, Val(c).this, Ok(c.s, <<Num([k |-> "int", neg |-> FALSE, i |-> 1, m |-> <<>>, e |-> 0])>>), Units7061)
Arrayjclcod4f_54(s, ctx) ==
  LET a == ArrayCreate(s, 0, Intrinsic(s, "ArrayPrototype")) IN
  ArrayLiteralThen(Val(a), LET e1 == ArrayElementResult(Val(a), Str(Units14), Ok(a.s, Str(Units735))) IN IF IsAbrupt(e1) THEN e1 ELSE
  LET e2 == ArrayElementResult(Val(a), Str(Units15), GetValueThen(Calljclcod4f_51(e1.s, ctx))) IN IF IsAbrupt(e2) THEN e2 ELSE
  LET e3 == ArrayElementResult(Val(a), Str(Units2575), GetValueThen(Calljclcod4f_53(e2.s, ctx))) IN IF IsAbrupt(e3) THEN e3 ELSE
  Ok(e3.s, 3))
Argumentsjclcod4f_55(s, ctx) ==
  LET a1 == Arrayjclcod4f_54(s, ctx) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units7063 == <<4588, 55407, 28, 39>>
Calljclcod4f_56(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units7033, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units7063, Val(c), Undefined, Argumentsjclcod4f_55(c.s, ctx), Units7033)
Argumentsjclcod4f_57(s, ctx) ==
  LET a1 == GetValueThen(Calljclcod4f_56(s, ctx)) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units7064 == StringUnits("encodeURIComponent")
Units7065 == <<4588, 55407, 28, 20>>
Calljclcod4f_58(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units7064, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units7065, Val(c), Undefined, Argumentsjclcod4f_57(c.s, ctx), Units7064)
Assignjclcod4f_59(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units7031, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), GetValueThen(Calljclcod4f_58(t.s, ctx)))
Units7066 == StringUnits("x%E2%82%AC")
Assignjclcod4f_60(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units7032, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Ok(t.s, Str(Units7066)))
Statementsjclcod4f_61(s, ctx) ==
  LET q1 == StatementResult(Assignjclcod4f_38(s, ctx), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  LET q2 == StatementResult(Declarejclcod4f_42(q1.s, ctx), Val(q1)) IN IF IsAbrupt(q2) THEN q2 ELSE
  LET q3 == StatementResult(Assignjclcod4f_49(q2.s, ctx), Val(q2)) IN IF IsAbrupt(q3) THEN q3 ELSE
  LET q4 == StatementResult(Assignjclcod4f_59(q3.s, ctx), Val(q3)) IN IF IsAbrupt(q4) THEN q4 ELSE
  StatementResult(Assignjclcod4f_60(q4.s, ctx), Val(q4))
Bodyjclcod4f_2(s, f, ctx, args) ==
  LET bodyCtx == [ctx EXCEPT !.var = ctx.lex] IN
  Statementsjclcod4f_61(s, bodyCtx)
CodeRecordjclcod4f_2 == [id |-> CodeBasejclcod4f + 2, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 211, 471>>, naming |-> [naming |-> "static", sfi |-> Units7034, inferred |-> Empty], bare |-> TRUE]
Arrowjclcod4f_62(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_2, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_63(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units7034, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_62(l1.s, ctx, Str(Units7034))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Units7067 == <<4588, 55407, 34, 23>>
Memberjclcod4f_66(s, ctx) ==
  LET r == MemberValuenve86xys_7927(s, ctx, Units7067) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units172), TRUE, Empty))
Units7068 == <<4588, 55407, 34, 30>>
Calljclcod4f_67(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_66(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units7068, Val(c).f, Val(c).this, Ok(c.s, <<Str(Units7053)>>), Units7054)
Declarejclcod4f_68(s, ctx) ==
  LET l1 == Ok(s, LocalReference(1, TRUE, Units7055, TRUE)) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), GetValueThen(Calljclcod4f_67(l1.s, ctx))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Units7069 == <<4588, 55407, 35, 44>>
Memberjclcod4f_70(s, ctx) ==
  LET r == MemberValuenve86xys_7927(s, ctx, Units7069) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units172), TRUE, Empty))
Units7070 == <<4588, 55407, 35, 51>>
Calljclcod4f_71(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_70(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units7070, Val(c).f, Val(c).this, Ok(c.s, <<Str(Units7058)>>), Units7054)
Arrayjclcod4f_72(s, ctx) ==
  LET a == ArrayCreate(s, 0, Intrinsic(s, "ArrayPrototype")) IN
  ArrayLiteralThen(Val(a), LET e1 == ArrayElementResult(Val(a), Str(Units14), Ok(a.s, Str(Units6427))) IN IF IsAbrupt(e1) THEN e1 ELSE
  LET e2 == ArrayElementResult(Val(a), Str(Units15), GetValueThen(Calljclcod4f_71(e1.s, ctx))) IN IF IsAbrupt(e2) THEN e2 ELSE
  Ok(e2.s, 2))
Argumentsjclcod4f_73(s, ctx) ==
  LET a1 == Arrayjclcod4f_72(s, ctx) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units7071 == <<4588, 55407, 35, 22>>
Calljclcod4f_74(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units7033, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units7071, Val(c), Undefined, Argumentsjclcod4f_73(c.s, ctx), Units7033)
Assignjclcod4f_75(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units7030, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), GetValueThen(Calljclcod4f_74(t.s, ctx)))
Units7072 == <<4588, 55407, 36, 53>>
Calljclcod4f_77(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_50(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units7072, Val(c).f, Val(c).this, Ok(c.s, <<Num([k |-> "int", neg |-> FALSE, i |-> 0, m |-> <<>>, e |-> 0]), Num([k |-> "int", neg |-> FALSE, i |-> 1, m |-> <<>>, e |-> 0])>>), Units7061)
Units7073 == <<4588, 55407, 36, 74>>
Calljclcod4f_79(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_50(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units7073, Val(c).f, Val(c).this, Ok(c.s, <<Num([k |-> "int", neg |-> FALSE, i |-> 1, m |-> <<>>, e |-> 0])>>), Units7061)
Arrayjclcod4f_80(s, ctx) ==
  LET a == ArrayCreate(s, 0, Intrinsic(s, "ArrayPrototype")) IN
  ArrayLiteralThen(Val(a), LET e1 == ArrayElementResult(Val(a), Str(Units14), GetValueThen(Calljclcod4f_77(a.s, ctx))) IN IF IsAbrupt(e1) THEN e1 ELSE
  LET e2 == ArrayElementResult(Val(a), Str(Units15), GetValueThen(Calljclcod4f_79(e1.s, ctx))) IN IF IsAbrupt(e2) THEN e2 ELSE
  Ok(e2.s, 2))
Argumentsjclcod4f_81(s, ctx) ==
  LET a1 == Arrayjclcod4f_80(s, ctx) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units7074 == <<4588, 55407, 36, 39>>
Calljclcod4f_82(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units7033, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units7074, Val(c), Undefined, Argumentsjclcod4f_81(c.s, ctx), Units7033)
Argumentsjclcod4f_83(s, ctx) ==
  LET a1 == GetValueThen(Calljclcod4f_82(s, ctx)) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units7075 == <<4588, 55407, 36, 20>>
Calljclcod4f_84(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units7064, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units7075, Val(c), Undefined, Argumentsjclcod4f_83(c.s, ctx), Units7064)
Assignjclcod4f_85(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units7031, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), GetValueThen(Calljclcod4f_84(t.s, ctx)))
Units7076 == StringUnits("%E2%82%AC")
Assignjclcod4f_86(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units7032, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Ok(t.s, Str(Units7076)))
Statementsjclcod4f_87(s, ctx) ==
  LET q1 == StatementResult(Assignjclcod4f_38(s, ctx), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  LET q2 == StatementResult(Declarejclcod4f_68(q1.s, ctx), Val(q1)) IN IF IsAbrupt(q2) THEN q2 ELSE
  LET q3 == StatementResult(Assignjclcod4f_75(q2.s, ctx), Val(q2)) IN IF IsAbrupt(q3) THEN q3 ELSE
  LET q4 == StatementResult(Assignjclcod4f_85(q3.s, ctx), Val(q3)) IN IF IsAbrupt(q4) THEN q4 ELSE
  StatementResult(Assignjclcod4f_86(q4.s, ctx), Val(q4))
Bodyjclcod4f_3(s, f, ctx, args) ==
  LET bodyCtx == [ctx EXCEPT !.var = ctx.lex] IN
  Statementsjclcod4f_87(s, bodyCtx)
CodeRecordjclcod4f_3 == [id |-> CodeBasejclcod4f + 3, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 472, 726>>, naming |-> [naming |-> "static", sfi |-> Units7035, inferred |-> Empty], bare |-> TRUE]
Arrowjclcod4f_88(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_3, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_89(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units7035, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_88(l1.s, ctx, Str(Units7035))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Unaryjclcod4f_90(s, ctx) ==
  UnaryThen("!", IdentifierValue(s, ctx.lex, Units7029, TRUE, <<>>))
Units7077 == StringUnits("abcd")
Binaryjclcod4f_91(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units7030, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE EqualityRightThen(Val(r), "===", Ok(r.s, Str(Units7077)))
Binaryjclcod4f_92(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units7031, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE EqualityRightThen(Val(r), "===", IdentifierValue(r.s, ctx.lex, Units7032, TRUE, <<>>))
Logicaljclcod4f_93(s, ctx) ==
  LET r == Binaryjclcod4f_91(s, ctx) IN IF IsAbrupt(r) THEN r ELSE IF ~ToBooleanValue(Val(r)) THEN r ELSE Binaryjclcod4f_92(r.s, ctx)
Logicaljclcod4f_94(s, ctx) ==
  LET r == Unaryjclcod4f_90(s, ctx) IN IF IsAbrupt(r) THEN r ELSE IF ToBooleanValue(Val(r)) THEN r ELSE Logicaljclcod4f_93(r.s, ctx)
CodeRecordjclcod4f_4 == [id |-> CodeBasejclcod4f + 4, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 727, 808>>, naming |-> [naming |-> "static", sfi |-> Units7036, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_95(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_4, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_96(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units7036, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_95(l1.s, ctx, Str(Units7036))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Codejclcod4f_1(s, f, ctx, args) ==
  LET r == Bodyjclcod4f_1([s EXCEPT !.frame = <<Arg(args, 1), Empty, Empty, Empty>>], f, ctx, args) IN [r EXCEPT !.s.frame = s.frame]
Codejclcod4f_2(s, f, ctx, args) ==
  LET r == Bodyjclcod4f_2([s EXCEPT !.frame = <<Empty>>], f, ctx, args) IN [r EXCEPT !.s.frame = s.frame]
Codejclcod4f_3(s, f, ctx, args) ==
  LET r == Bodyjclcod4f_3([s EXCEPT !.frame = <<Empty>>], f, ctx, args) IN [r EXCEPT !.s.frame = s.frame]
Codejclcod4f_4(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  LET e == Logicaljclcod4f_94(i.s, i.ctx) IN IF IsAbrupt(e) THEN e ELSE Abrupt(e.s, Completion("return", Val(e), Empty))
Loopjclcod4f_1(s, ctx, loop, v) ==
  LET it == loop.it IN LET r == Call(s, it.next, it.iterator, <<>>) IN IF IsAbrupt(r) THEN r ELSE IF ~IsObject(Val(r)) THEN IteratorResultError(r.s, Val(r)) ELSE
    LET done == IteratorComplete(r.s, Val(r)) IN IF IsAbrupt(done) THEN done ELSE IF Val(done) THEN Ok(done.s, v) ELSE
    LET value == Get(done.s, Val(r), Str(Units115)) IN IF IsAbrupt(value) THEN value ELSE
    LET bound == ResultThen(ctx, LocalInitialize(value.s, 3, Val(value))) IN IF IsAbrupt(bound) THEN ForInOfClose(loop, it, bound) ELSE
    ForInOfStatementThen(ctx, loop, it, v, GetValueThen(Calljclcod4f_26(bound.s, Val(bound))))
VARIABLE heap
vars == <<heap>>
Step1(a) ==
  LET s == StepStart(a[1])
      converted == [s |-> s, args |-> <<>>]
  IN FaultActionOf(s, <<99, 104, 101, 99, 107>>, converted, {}, a, "check throws: ", ", at model.ts:24")
check == heap' \in ApplyTo(Step1, <<heap>>)
Step2(a) ==
  LET s == StepStart(a[1])
      converted == [s |-> s, args |-> <<>>]
  IN FaultActionOf(s, <<115, 116, 114, 105, 110, 103, 70, 105, 114, 115, 116, 65, 110, 100, 66, 117, 102, 102, 101, 114, 115, 79, 110, 108, 121>>, converted, {}, a, "stringFirstAndBuffersOnly throws: ", ", at model.ts:32")
stringFirstAndBuffersOnly == heap' \in ApplyTo(Step2, <<heap>>)
Check3(a) ==
  LET converted == [s |-> StepStart(a[1]), args |-> <<>>]
  IN HoldsOf(converted.s, <<104, 111, 108, 100, 115>>, converted.args)
holds == ApplyTo(Check3, <<heap>>)
InitialSet == ApplyTo(InitialStates, InitialState)
Init == heap \in InitialSet
Next == \/ check
        \/ stringFirstAndBuffersOnly
Spec == /\ Init
        /\ [][Next]_vars
====