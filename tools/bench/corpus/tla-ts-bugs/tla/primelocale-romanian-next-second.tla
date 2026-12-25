---- MODULE ProgramCode ----
EXTENDS ESRuntime, ESCanonical
CodeBasejclcod4f == 0
Units1 == StringUnits("ro")
Units229 == StringUnits("nextSecond")
Units255 == StringUnits("prevSecond")
Units281 == StringUnits("tested")
Units282 == StringUnits("result")
Units283 == StringUnits("expected")
Units284 == StringUnits("previousSecond")
Units285 == StringUnits("directionMatches")
Declarejclcod4f_2(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units281, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, False)) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Declarejclcod4f_3(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units282, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, Str(<<>>))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Declarejclcod4f_4(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units283, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, Str(<<>>))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Assignjclcod4f_5(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units281, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Ok(t.s, True))
Units286 == StringUnits("charCodeAt")
Memberjclcod4f_6(s, ctx) ==
  LET r == LocalValue(s, 1, <<99>>) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units286), TRUE, Empty))
Units287 == <<4588, 55407, 9, 47>>
Units288 == StringUnits("c.charCodeAt")
Calljclcod4f_7(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_6(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units287, Val(c).f, Val(c).this, Ok(c.s, <<Num([k |-> "int", neg |-> FALSE, i |-> 0, m |-> <<>>, e |-> 0])>>), Units288)
Bodyjclcod4f_2(s, f, ctx, args) ==
  LET bodyCtx == [ctx EXCEPT !.var = ctx.lex] IN
  LET e == GetValueThen(Calljclcod4f_7(s, bodyCtx)) IN IF IsAbrupt(e) THEN e ELSE Abrupt(e.s, Completion("return", Val(e), Empty))
CodeRecordjclcod4f_2 == [id |-> CodeBasejclcod4f + 2, strict |-> TRUE, kind |-> "normal", length |-> 1, sourceText |-> <<300734575, 65, 84>>, naming |-> [naming |-> "anonymous", sfi |-> <<>>, inferred |-> <<>>], bare |-> TRUE]
Arrowjclcod4f_8(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_2, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Argumentsjclcod4f_9(s, ctx) ==
  LET a1 == Arrowjclcod4f_8(s, ctx, EmptyStr) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
MemberValuejclcod4f_10(s, ctx, pos) ==
  LET r == IdentifierValue(s, ctx.lex, Units1, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE PropertyValue(r.s, Val(r), Str(Units229), pos)
Units289 == <<4588, 55407, 9, 15>>
Units290 == StringUnits("split")
Memberjclcod4f_11(s, ctx) ==
  LET r == MemberValuejclcod4f_10(s, ctx, Units289) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units290), TRUE, Empty))
Units291 == <<4588, 55407, 9, 26>>
Units292 == StringUnits("ro.nextSecond.split")
Calljclcod4f_12(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_11(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units291, Val(c).f, Val(c).this, Ok(c.s, <<Str(<<>>)>>), Units292)
Units293 == StringUnits("map")
Memberjclcod4f_13(s, ctx) ==
  LET r == GetValueThen(Calljclcod4f_12(s, ctx)) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units293), TRUE, Empty))
Units294 == <<4588, 55407, 9, 36>>
Calljclcod4f_14(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_13(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallArgumentsAt(Units294, Val(c).f, Val(c).this, Argumentsjclcod4f_9(c.s, ctx))
Units295 == StringUnits("join")
Memberjclcod4f_15(s, ctx) ==
  LET r == GetValueThen(Calljclcod4f_14(s, ctx)) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units295), TRUE, Empty))
Units296 == <<4588, 55407, 9, 62>>
Units297 == StringUnits("-")
Calljclcod4f_16(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_15(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallArgumentsAt(Units296, Val(c).f, Val(c).this, Ok(c.s, <<Str(Units297)>>))
Assignjclcod4f_17(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units282, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), GetValueThen(Calljclcod4f_16(t.s, ctx)))
Units298 == StringUnits("83-101-99-117-110-100-97-32-117-114-109-259-116-111-97-114-101")
Assignjclcod4f_18(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units283, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Ok(t.s, Str(Units298)))
Statementsjclcod4f_19(s, ctx) ==
  LET q1 == StatementResult(Assignjclcod4f_5(s, ctx), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  LET q2 == StatementResult(Assignjclcod4f_17(q1.s, ctx), Val(q1)) IN IF IsAbrupt(q2) THEN q2 ELSE
  StatementResult(Assignjclcod4f_18(q2.s, ctx), Val(q2))
CodeRecordjclcod4f_1 == [id |-> CodeBasejclcod4f + 1, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 1, 177>>, naming |-> [naming |-> "static", sfi |-> Units229, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_20(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_1, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_21(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units229, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_20(l1.s, ctx, Str(Units229))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Units299 == <<4588, 55407, 15, 47>>
Calljclcod4f_24(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_6(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units299, Val(c).f, Val(c).this, Ok(c.s, <<Num([k |-> "int", neg |-> FALSE, i |-> 0, m |-> <<>>, e |-> 0])>>), Units288)
Bodyjclcod4f_4(s, f, ctx, args) ==
  LET bodyCtx == [ctx EXCEPT !.var = ctx.lex] IN
  LET e == GetValueThen(Calljclcod4f_24(s, bodyCtx)) IN IF IsAbrupt(e) THEN e ELSE Abrupt(e.s, Completion("return", Val(e), Empty))
CodeRecordjclcod4f_4 == [id |-> CodeBasejclcod4f + 4, strict |-> TRUE, kind |-> "normal", length |-> 1, sourceText |-> <<300734575, 242, 261>>, naming |-> [naming |-> "anonymous", sfi |-> <<>>, inferred |-> <<>>], bare |-> TRUE]
Arrowjclcod4f_25(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_4, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Argumentsjclcod4f_26(s, ctx) ==
  LET a1 == Arrowjclcod4f_25(s, ctx, EmptyStr) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
MemberValuejclcod4f_27(s, ctx, pos) ==
  LET r == IdentifierValue(s, ctx.lex, Units1, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE PropertyValue(r.s, Val(r), Str(Units255), pos)
Units300 == <<4588, 55407, 15, 15>>
Memberjclcod4f_28(s, ctx) ==
  LET r == MemberValuejclcod4f_27(s, ctx, Units300) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units290), TRUE, Empty))
Units301 == <<4588, 55407, 15, 26>>
Units302 == StringUnits("ro.prevSecond.split")
Calljclcod4f_29(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_28(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units301, Val(c).f, Val(c).this, Ok(c.s, <<Str(<<>>)>>), Units302)
Memberjclcod4f_30(s, ctx) ==
  LET r == GetValueThen(Calljclcod4f_29(s, ctx)) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units293), TRUE, Empty))
Units303 == <<4588, 55407, 15, 36>>
Calljclcod4f_31(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_30(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallArgumentsAt(Units303, Val(c).f, Val(c).this, Argumentsjclcod4f_26(c.s, ctx))
Memberjclcod4f_32(s, ctx) ==
  LET r == GetValueThen(Calljclcod4f_31(s, ctx)) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units295), TRUE, Empty))
Units304 == <<4588, 55407, 15, 62>>
Calljclcod4f_33(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_32(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallArgumentsAt(Units304, Val(c).f, Val(c).this, Ok(c.s, <<Str(Units297)>>))
Assignjclcod4f_34(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units282, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), GetValueThen(Calljclcod4f_33(t.s, ctx)))
Units305 == StringUnits("83-101-99-117-110-100-97-32-112-114-101-99-101-100-101-110-116-259")
Assignjclcod4f_35(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units283, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Ok(t.s, Str(Units305)))
Statementsjclcod4f_36(s, ctx) ==
  LET q1 == StatementResult(Assignjclcod4f_5(s, ctx), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  LET q2 == StatementResult(Assignjclcod4f_34(q1.s, ctx), Val(q1)) IN IF IsAbrupt(q2) THEN q2 ELSE
  StatementResult(Assignjclcod4f_35(q2.s, ctx), Val(q2))
CodeRecordjclcod4f_3 == [id |-> CodeBasejclcod4f + 3, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 178, 358>>, naming |-> [naming |-> "static", sfi |-> Units284, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_37(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_3, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_38(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units284, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_37(l1.s, ctx, Str(Units284))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Unaryjclcod4f_39(s, ctx) ==
  UnaryThen("!", IdentifierValue(s, ctx.lex, Units281, TRUE, <<>>))
Binaryjclcod4f_40(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units282, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE EqualityRightThen(Val(r), "===", IdentifierValue(r.s, ctx.lex, Units283, TRUE, <<>>))
Logicaljclcod4f_41(s, ctx) ==
  LET r == Unaryjclcod4f_39(s, ctx) IN IF IsAbrupt(r) THEN r ELSE IF ToBooleanValue(Val(r)) THEN r ELSE Binaryjclcod4f_40(r.s, ctx)
CodeRecordjclcod4f_5 == [id |-> CodeBasejclcod4f + 5, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 359, 394>>, naming |-> [naming |-> "static", sfi |-> Units285, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_42(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_5, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_43(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units285, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_42(l1.s, ctx, Str(Units285))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Codejclcod4f_1(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  Statementsjclcod4f_19(i.s, i.ctx)
Codejclcod4f_2(s, f, ctx, args) ==
  LET r == Bodyjclcod4f_2([s EXCEPT !.frame = <<Arg(args, 1)>>], f, ctx, args) IN [r EXCEPT !.s.frame = s.frame]
Codejclcod4f_3(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  Statementsjclcod4f_36(i.s, i.ctx)
Codejclcod4f_4(s, f, ctx, args) ==
  LET r == Bodyjclcod4f_4([s EXCEPT !.frame = <<Arg(args, 1)>>], f, ctx, args) IN [r EXCEPT !.s.frame = s.frame]
Codejclcod4f_5(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  LET e == Logicaljclcod4f_41(i.s, i.ctx) IN IF IsAbrupt(e) THEN e ELSE Abrupt(e.s, Completion("return", Val(e), Empty))
VARIABLE heap
vars == <<heap>>
Step1(a) ==
  LET s == StepStart(a[1])
      converted == [s |-> s, args |-> <<>>]
  IN FaultActionOf(s, <<110, 101, 120, 116, 83, 101, 99, 111, 110, 100>>, converted, {})
nextSecond == heap' \in ApplyTo(Step1, <<heap>>)
Step2(a) ==
  LET s == StepStart(a[1])
      converted == [s |-> s, args |-> <<>>]
  IN FaultActionOf(s, <<112, 114, 101, 118, 105, 111, 117, 115, 83, 101, 99, 111, 110, 100>>, converted, {})
previousSecond == heap' \in ApplyTo(Step2, <<heap>>)
Check3(a) ==
  LET converted == [s |-> StepStart(a[1]), args |-> <<>>]
  IN HoldsOf(converted.s, <<100, 105, 114, 101, 99, 116, 105, 111, 110, 77, 97, 116, 99, 104, 101, 115>>, converted.args)
directionMatches == ApplyTo(Check3, <<heap>>)
InitialSet == ApplyTo(InitialStates, InitialState)
Init == heap \in InitialSet
Next == \/ nextSecond
        \/ previousSecond
Spec == /\ Init
        /\ [][Next]_vars
====