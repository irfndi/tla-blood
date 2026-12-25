---- MODULE ProgramCode ----
EXTENDS ESRuntime, ESCanonical
CodeBasejclcod4f == 407
Units23 == StringUnits("join")
Units74 == StringUnits("split")
Units690 == StringUnits("result")
Units985 == StringUnits("map")
Units1582 == StringUnits("-")
Units1894 == StringUnits("ui")
Units2684 == StringUnits("c")
Units2906 == StringUnits("pt")
Units3024 == StringUnits("chooseDate")
Units3026 == StringUnits("changeDate")
Units3108 == StringUnits("tested")
Units3109 == StringUnits("expected")
Units3110 == StringUnits("labelMatchesCommand")
Declarejclcod4f_2(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units3108, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, False)) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Declarejclcod4f_3(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units690, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, Str(<<>>))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Declarejclcod4f_4(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units3109, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, Str(<<>>))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Assignjclcod4f_5(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units3108, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Ok(t.s, True))
Units3111 == StringUnits("charCodeAt")
Memberjclcod4f_6(s, ctx) ==
  LET r == LocalValue(s, 1, Units2684) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units3111), TRUE, Empty))
Units3112 == <<4588, 55407, 9, 50>>
Units3113 == StringUnits("c.charCodeAt")
Calljclcod4f_7(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_6(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units3112, Val(c).f, Val(c).this, Ok(c.s, <<Num([k |-> "int", neg |-> FALSE, i |-> 0, m |-> <<>>, e |-> 0])>>), Units3113)
Bodyjclcod4f_2(s, f, ctx, args) ==
  LET bodyCtx == [ctx EXCEPT !.var = ctx.lex] IN
  LET e == GetValueThen(Calljclcod4f_7(s, bodyCtx)) IN IF IsAbrupt(e) THEN e ELSE Abrupt(e.s, Completion("return", Val(e), Empty))
CodeRecordjclcod4f_2 == [id |-> CodeBasejclcod4f + 2, strict |-> TRUE, kind |-> "normal", length |-> 1, sourceText |-> <<300734575, 68, 87>>, naming |-> [naming |-> "anonymous", sfi |-> <<>>, inferred |-> <<>>], bare |-> TRUE]
Arrowjclcod4f_8(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_2, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Argumentsjclcod4f_9(s, ctx) ==
  LET a1 == Arrowjclcod4f_8(s, ctx, EmptyStr) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
MemberValuejclcod4f_10(s, ctx, pos) ==
  LET r == IdentifierValue(s, ctx.lex, Units2906, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE PropertyValue(r.s, Val(r), Str(Units1894), pos)
Units3114 == <<4588, 55407, 9, 15>>
MemberValuejclcod4f_11(s, ctx, pos) ==
  LET r == MemberValuejclcod4f_10(s, ctx, Units3114) IN IF IsAbrupt(r) THEN r ELSE PropertyValue(r.s, Val(r), Str(Units3026), pos)
Units3115 == <<4588, 55407, 9, 18>>
Memberjclcod4f_12(s, ctx) ==
  LET r == MemberValuejclcod4f_11(s, ctx, Units3115) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units74), TRUE, Empty))
Units3116 == <<4588, 55407, 9, 29>>
Units3117 == StringUnits("pt.ui.changeDate.split")
Calljclcod4f_13(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_12(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units3116, Val(c).f, Val(c).this, Ok(c.s, <<Str(<<>>)>>), Units3117)
Memberjclcod4f_14(s, ctx) ==
  LET r == GetValueThen(Calljclcod4f_13(s, ctx)) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units985), TRUE, Empty))
Units3118 == <<4588, 55407, 9, 39>>
Calljclcod4f_15(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_14(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallArgumentsAt(Units3118, Val(c).f, Val(c).this, Argumentsjclcod4f_9(c.s, ctx))
Memberjclcod4f_16(s, ctx) ==
  LET r == GetValueThen(Calljclcod4f_15(s, ctx)) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units23), TRUE, Empty))
Units3119 == <<4588, 55407, 9, 65>>
Calljclcod4f_17(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_16(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallArgumentsAt(Units3119, Val(c).f, Val(c).this, Ok(c.s, <<Str(Units1582)>>))
Assignjclcod4f_18(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units690, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), GetValueThen(Calljclcod4f_17(t.s, ctx)))
Units3120 == StringUnits("65-108-116-101-114-101-32-97-32-100-97-116-97")
Assignjclcod4f_19(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units3109, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Ok(t.s, Str(Units3120)))
Statementsjclcod4f_20(s, ctx) ==
  LET q1 == StatementResult(Assignjclcod4f_5(s, ctx), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  LET q2 == StatementResult(Assignjclcod4f_18(q1.s, ctx), Val(q1)) IN IF IsAbrupt(q2) THEN q2 ELSE
  StatementResult(Assignjclcod4f_19(q2.s, ctx), Val(q2))
CodeRecordjclcod4f_1 == [id |-> CodeBasejclcod4f + 1, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 1, 163>>, naming |-> [naming |-> "static", sfi |-> Units3026, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_21(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_1, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_22(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units3026, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_21(l1.s, ctx, Str(Units3026))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Units3121 == <<4588, 55407, 15, 50>>
Calljclcod4f_25(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_6(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units3121, Val(c).f, Val(c).this, Ok(c.s, <<Num([k |-> "int", neg |-> FALSE, i |-> 0, m |-> <<>>, e |-> 0])>>), Units3113)
Bodyjclcod4f_4(s, f, ctx, args) ==
  LET bodyCtx == [ctx EXCEPT !.var = ctx.lex] IN
  LET e == GetValueThen(Calljclcod4f_25(s, bodyCtx)) IN IF IsAbrupt(e) THEN e ELSE Abrupt(e.s, Completion("return", Val(e), Empty))
CodeRecordjclcod4f_4 == [id |-> CodeBasejclcod4f + 4, strict |-> TRUE, kind |-> "normal", length |-> 1, sourceText |-> <<300734575, 231, 250>>, naming |-> [naming |-> "anonymous", sfi |-> <<>>, inferred |-> <<>>], bare |-> TRUE]
Arrowjclcod4f_26(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_4, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Argumentsjclcod4f_27(s, ctx) ==
  LET a1 == Arrowjclcod4f_26(s, ctx, EmptyStr) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units3122 == <<4588, 55407, 15, 15>>
MemberValuejclcod4f_29(s, ctx, pos) ==
  LET r == MemberValuejclcod4f_10(s, ctx, Units3122) IN IF IsAbrupt(r) THEN r ELSE PropertyValue(r.s, Val(r), Str(Units3024), pos)
Units3123 == <<4588, 55407, 15, 18>>
Memberjclcod4f_30(s, ctx) ==
  LET r == MemberValuejclcod4f_29(s, ctx, Units3123) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units74), TRUE, Empty))
Units3124 == <<4588, 55407, 15, 29>>
Units3125 == StringUnits("pt.ui.chooseDate.split")
Calljclcod4f_31(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_30(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units3124, Val(c).f, Val(c).this, Ok(c.s, <<Str(<<>>)>>), Units3125)
Memberjclcod4f_32(s, ctx) ==
  LET r == GetValueThen(Calljclcod4f_31(s, ctx)) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units985), TRUE, Empty))
Units3126 == <<4588, 55407, 15, 39>>
Calljclcod4f_33(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_32(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallArgumentsAt(Units3126, Val(c).f, Val(c).this, Argumentsjclcod4f_27(c.s, ctx))
Memberjclcod4f_34(s, ctx) ==
  LET r == GetValueThen(Calljclcod4f_33(s, ctx)) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units23), TRUE, Empty))
Units3127 == <<4588, 55407, 15, 65>>
Calljclcod4f_35(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_34(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallArgumentsAt(Units3127, Val(c).f, Val(c).this, Ok(c.s, <<Str(Units1582)>>))
Assignjclcod4f_36(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units690, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), GetValueThen(Calljclcod4f_35(t.s, ctx)))
Units3128 == StringUnits("69-115-99-111-108-104-97-32-97-32-100-97-116-97")
Assignjclcod4f_37(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units3109, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Ok(t.s, Str(Units3128)))
Statementsjclcod4f_38(s, ctx) ==
  LET q1 == StatementResult(Assignjclcod4f_5(s, ctx), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  LET q2 == StatementResult(Assignjclcod4f_36(q1.s, ctx), Val(q1)) IN IF IsAbrupt(q2) THEN q2 ELSE
  StatementResult(Assignjclcod4f_37(q2.s, ctx), Val(q2))
CodeRecordjclcod4f_3 == [id |-> CodeBasejclcod4f + 3, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 164, 328>>, naming |-> [naming |-> "static", sfi |-> Units3024, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_39(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_3, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_40(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units3024, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_39(l1.s, ctx, Str(Units3024))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Unaryjclcod4f_41(s, ctx) ==
  UnaryThen("!", IdentifierValue(s, ctx.lex, Units3108, TRUE, <<>>))
Binaryjclcod4f_42(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units690, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE EqualityRightThen(Val(r), "===", IdentifierValue(r.s, ctx.lex, Units3109, TRUE, <<>>))
Logicaljclcod4f_43(s, ctx) ==
  LET r == Unaryjclcod4f_41(s, ctx) IN IF IsAbrupt(r) THEN r ELSE IF ToBooleanValue(Val(r)) THEN r ELSE Binaryjclcod4f_42(r.s, ctx)
CodeRecordjclcod4f_5 == [id |-> CodeBasejclcod4f + 5, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 329, 364>>, naming |-> [naming |-> "static", sfi |-> Units3110, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_44(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_5, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_45(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units3110, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_44(l1.s, ctx, Str(Units3110))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Codejclcod4f_1(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  Statementsjclcod4f_20(i.s, i.ctx)
Codejclcod4f_2(s, f, ctx, args) ==
  LET r == Bodyjclcod4f_2([s EXCEPT !.frame = <<Arg(args, 1)>>], f, ctx, args) IN [r EXCEPT !.s.frame = s.frame]
Codejclcod4f_3(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  Statementsjclcod4f_38(i.s, i.ctx)
Codejclcod4f_4(s, f, ctx, args) ==
  LET r == Bodyjclcod4f_4([s EXCEPT !.frame = <<Arg(args, 1)>>], f, ctx, args) IN [r EXCEPT !.s.frame = s.frame]
Codejclcod4f_5(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  LET e == Logicaljclcod4f_43(i.s, i.ctx) IN IF IsAbrupt(e) THEN e ELSE Abrupt(e.s, Completion("return", Val(e), Empty))
VARIABLE heap
vars == <<heap>>
Step1(a) ==
  LET s == StepStart(a[1])
      converted == [s |-> s, args |-> <<>>]
  IN FaultActionOf(s, <<99, 104, 97, 110, 103, 101, 68, 97, 116, 101>>, converted, {}, a, "changeDate throws: ", ", at model.ts:7")
changeDate == heap' \in ApplyTo(Step1, <<heap>>)
Step2(a) ==
  LET s == StepStart(a[1])
      converted == [s |-> s, args |-> <<>>]
  IN FaultActionOf(s, <<99, 104, 111, 111, 115, 101, 68, 97, 116, 101>>, converted, {}, a, "chooseDate throws: ", ", at model.ts:13")
chooseDate == heap' \in ApplyTo(Step2, <<heap>>)
Check3(a) ==
  LET converted == [s |-> StepStart(a[1]), args |-> <<>>]
  IN HoldsOf(converted.s, <<108, 97, 98, 101, 108, 77, 97, 116, 99, 104, 101, 115, 67, 111, 109, 109, 97, 110, 100>>, converted.args)
labelMatchesCommand == ApplyTo(Check3, <<heap>>)
InitialSet == ApplyTo(InitialStates, InitialState)
Init == heap \in InitialSet
Next == \/ changeDate
        \/ chooseDate
Spec == /\ Init
        /\ [][Next]_vars
====