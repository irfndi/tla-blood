---- MODULE ProgramCode ----
EXTENDS ESRuntime, ESCanonical
CodeBasejclcod4f == 32
Units132 == StringUnits("join")
Units7 == StringUnits("split")
Units225 == StringUnits("result")
Units752 == StringUnits("toCurrency")
Units878 == StringUnits("codes")
Units879 == StringUnits("tested")
Units880 == StringUnits("expected")
Units881 == StringUnits("largeCount")
Units882 == StringUnits("smallCount")
Units883 == StringUnits("unitMatchesCount")
Units884 == StringUnits("charCodeAt")
Memberjclcod4f_2(s, ctx) ==
  LET r == LocalValue(s, 1, <<99>>) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units884), TRUE, Empty))
Units885 == <<4588, 55407, 3, 59>>
Units886 == StringUnits("c.charCodeAt")
Calljclcod4f_3(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_2(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units885, Val(c).f, Val(c).this, Ok(c.s, <<Num([k |-> "int", neg |-> FALSE, i |-> 0, m |-> <<>>, e |-> 0])>>), Units886)
Bodyjclcod4f_2(s, f, ctx, args) ==
  LET bodyCtx == [ctx EXCEPT !.var = ctx.lex] IN
  LET e == GetValueThen(Calljclcod4f_3(s, bodyCtx)) IN IF IsAbrupt(e) THEN e ELSE Abrupt(e.s, Completion("return", Val(e), Empty))
CodeRecordjclcod4f_2 == [id |-> CodeBasejclcod4f + 2, strict |-> TRUE, kind |-> "normal", length |-> 1, sourceText |-> <<300734575, 38, 57>>, naming |-> [naming |-> "anonymous", sfi |-> <<>>, inferred |-> <<>>], bare |-> TRUE]
Arrowjclcod4f_4(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_2, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Argumentsjclcod4f_5(s, ctx) ==
  LET a1 == Arrowjclcod4f_4(s, ctx, EmptyStr) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units887 == StringUnits("text")
Memberjclcod4f_6(s, ctx) ==
  LET r == LocalValue(s, 1, Units887) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units7), TRUE, Empty))
Units888 == <<4588, 55407, 3, 38>>
Units889 == StringUnits("text.split")
Calljclcod4f_7(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_6(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units888, Val(c).f, Val(c).this, Ok(c.s, <<Str(<<>>)>>), Units889)
Memberjclcod4f_8(s, ctx) ==
  LET r == GetValueThen(Calljclcod4f_7(s, ctx)) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(<<109, 97, 112>>), TRUE, Empty))
Units890 == <<4588, 55407, 3, 48>>
Calljclcod4f_9(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_8(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallArgumentsAt(Units890, Val(c).f, Val(c).this, Argumentsjclcod4f_5(c.s, ctx))
Memberjclcod4f_10(s, ctx) ==
  LET r == GetValueThen(Calljclcod4f_9(s, ctx)) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units132), TRUE, Empty))
Units891 == <<4588, 55407, 3, 74>>
Calljclcod4f_11(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_10(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallArgumentsAt(Units891, Val(c).f, Val(c).this, Ok(c.s, <<Str(<<44>>)>>))
Bodyjclcod4f_1(s, f, ctx, args) ==
  LET bodyCtx == [ctx EXCEPT !.var = ctx.lex] IN
  LET e == GetValueThen(Calljclcod4f_11(s, bodyCtx)) IN IF IsAbrupt(e) THEN e ELSE Abrupt(e.s, Completion("return", Val(e), Empty))
CodeRecordjclcod4f_1 == [id |-> CodeBasejclcod4f + 1, strict |-> TRUE, kind |-> "normal", length |-> 1, sourceText |-> <<300734575, 1, 68>>, naming |-> [naming |-> "static", sfi |-> Units878, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_12(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_1, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_13(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units878, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_12(l1.s, ctx, Str(Units878))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Declarejclcod4f_14(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units879, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, False)) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Declarejclcod4f_16(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units880, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, Str(<<>>))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Assignjclcod4f_17(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units879, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Ok(t.s, True))
Units892 == <<4588, 55407, 11, 18>>
Units893 == <<1, 24450, 7113, 284>>
Calljclcod4f_18(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units752, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units892, Val(c), Undefined, Ok(c.s, <<BigInt([neg |-> FALSE, mag |-> Units893])>>), Units752)
Argumentsjclcod4f_19(s, ctx) ==
  LET a1 == GetValueThen(Calljclcod4f_18(s, ctx)) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units894 == <<4588, 55407, 11, 12>>
Calljclcod4f_20(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units878, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units894, Val(c), Undefined, Argumentsjclcod4f_19(c.s, ctx), Units878)
Assignjclcod4f_21(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units225, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), GetValueThen(Calljclcod4f_20(t.s, ctx)))
Units895 == <<4588, 55407, 12, 14>>
Units896 == <<100, 101, 353, 105, 109, 116, 32, 107, 118, 97, 100, 114, 105, 108, 105, 106, 111, 110, 371, 32, 118, 105, 101, 110, 97, 115, 32, 101, 117, 114, 97, 115>>
Calljclcod4f_22(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units878, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units895, Val(c), Undefined, Ok(c.s, <<Str(Units896)>>), Units878)
Assignjclcod4f_23(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units880, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), GetValueThen(Calljclcod4f_22(t.s, ctx)))
Statementsjclcod4f_24(s, ctx) ==
  LET q1 == StatementResult(Assignjclcod4f_17(s, ctx), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  LET q2 == StatementResult(Assignjclcod4f_21(q1.s, ctx), Val(q1)) IN IF IsAbrupt(q2) THEN q2 ELSE
  StatementResult(Assignjclcod4f_23(q2.s, ctx), Val(q2))
CodeRecordjclcod4f_3 == [id |-> CodeBasejclcod4f + 3, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 69, 200>>, naming |-> [naming |-> "static", sfi |-> Units881, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_25(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_3, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_26(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units881, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_25(l1.s, ctx, Str(Units881))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Units897 == <<4588, 55407, 17, 18>>
Calljclcod4f_28(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units752, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units897, Val(c), Undefined, Ok(c.s, <<BigInt([neg |-> FALSE, mag |-> <<21>>])>>), Units752)
Argumentsjclcod4f_29(s, ctx) ==
  LET a1 == GetValueThen(Calljclcod4f_28(s, ctx)) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units898 == <<4588, 55407, 17, 12>>
Calljclcod4f_30(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units878, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units898, Val(c), Undefined, Argumentsjclcod4f_29(c.s, ctx), Units878)
Assignjclcod4f_31(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units225, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), GetValueThen(Calljclcod4f_30(t.s, ctx)))
Units899 == <<4588, 55407, 18, 14>>
Units900 == <<100, 118, 105, 100, 101, 353, 105, 109, 116, 32, 118, 105, 101, 110, 97, 115, 32, 101, 117, 114, 97, 115>>
Calljclcod4f_32(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units878, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units899, Val(c), Undefined, Ok(c.s, <<Str(Units900)>>), Units878)
Assignjclcod4f_33(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units880, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), GetValueThen(Calljclcod4f_32(t.s, ctx)))
Statementsjclcod4f_34(s, ctx) ==
  LET q1 == StatementResult(Assignjclcod4f_17(s, ctx), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  LET q2 == StatementResult(Assignjclcod4f_31(q1.s, ctx), Val(q1)) IN IF IsAbrupt(q2) THEN q2 ELSE
  StatementResult(Assignjclcod4f_33(q2.s, ctx), Val(q2))
CodeRecordjclcod4f_4 == [id |-> CodeBasejclcod4f + 4, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 201, 307>>, naming |-> [naming |-> "static", sfi |-> Units882, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_35(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_4, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_36(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units882, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_35(l1.s, ctx, Str(Units882))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Unaryjclcod4f_37(s, ctx) ==
  UnaryThen("!", IdentifierValue(s, ctx.lex, Units879, TRUE, <<>>))
Binaryjclcod4f_38(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units225, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE EqualityRightThen(Val(r), "===", IdentifierValue(r.s, ctx.lex, Units880, TRUE, <<>>))
Logicaljclcod4f_39(s, ctx) ==
  LET r == Unaryjclcod4f_37(s, ctx) IN IF IsAbrupt(r) THEN r ELSE IF ToBooleanValue(Val(r)) THEN r ELSE Binaryjclcod4f_38(r.s, ctx)
CodeRecordjclcod4f_5 == [id |-> CodeBasejclcod4f + 5, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 308, 343>>, naming |-> [naming |-> "static", sfi |-> Units883, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_40(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_5, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_41(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units883, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_40(l1.s, ctx, Str(Units883))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Codejclcod4f_1(s, f, ctx, args) ==
  LET r == Bodyjclcod4f_1([s EXCEPT !.frame = <<Arg(args, 1)>>], f, ctx, args) IN [r EXCEPT !.s.frame = s.frame]
Codejclcod4f_2(s, f, ctx, args) ==
  LET r == Bodyjclcod4f_2([s EXCEPT !.frame = <<Arg(args, 1)>>], f, ctx, args) IN [r EXCEPT !.s.frame = s.frame]
Codejclcod4f_3(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  Statementsjclcod4f_24(i.s, i.ctx)
Codejclcod4f_4(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  Statementsjclcod4f_34(i.s, i.ctx)
Codejclcod4f_5(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  LET e == Logicaljclcod4f_39(i.s, i.ctx) IN IF IsAbrupt(e) THEN e ELSE Abrupt(e.s, Completion("return", Val(e), Empty))
VARIABLE heap
vars == <<heap>>
Step1(a) ==
  LET s == StepStart(a[1])
      converted == [s |-> s, args |-> <<>>]
  IN FaultActionOf(s, <<108, 97, 114, 103, 101, 67, 111, 117, 110, 116>>, converted, {})
largeCount == heap' \in ApplyTo(Step1, <<heap>>)
Step2(a) ==
  LET s == StepStart(a[1])
      converted == [s |-> s, args |-> <<>>]
  IN FaultActionOf(s, <<115, 109, 97, 108, 108, 67, 111, 117, 110, 116>>, converted, {})
smallCount == heap' \in ApplyTo(Step2, <<heap>>)
Check3(a) ==
  LET converted == [s |-> StepStart(a[1]), args |-> <<>>]
  IN HoldsOf(converted.s, <<117, 110, 105, 116, 77, 97, 116, 99, 104, 101, 115, 67, 111, 117, 110, 116>>, converted.args)
unitMatchesCount == ApplyTo(Check3, <<heap>>)
InitialSet == ApplyTo(InitialStates, InitialState)
Init == heap \in InitialSet
Next == \/ largeCount
        \/ smallCount
Spec == /\ Init
        /\ [][Next]_vars
====