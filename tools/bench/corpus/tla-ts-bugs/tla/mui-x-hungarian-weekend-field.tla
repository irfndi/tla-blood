---- MODULE ProgramCode ----
EXTENDS ESRuntime, ESCanonical
CodeBasejclcod4f == 19
Units4 == StringUnits("huHU")
Units6 == StringUnits("localeText")
Units7 == StringUnits("defaultProps")
Units8 == StringUnits("MuiLocalizationProvider")
Units9 == StringUnits("components")
Units117 == StringUnits("day")
Units118 == StringUnits("weekDay")
Units127 == StringUnits("tested")
Units128 == StringUnits("result")
Units129 == StringUnits("expected")
Units130 == StringUnits("dayOfWeek")
Units131 == StringUnits("dayOfMonth")
Units132 == StringUnits("labelMatchesSection")
Declarejclcod4f_2(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units127, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, False)) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Declarejclcod4f_3(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units128, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, Str(<<>>))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Declarejclcod4f_4(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units129, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, Str(<<>>))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Assignjclcod4f_5(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units127, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Ok(t.s, True))
Units133 == StringUnits("character")
Units134 == StringUnits("charCodeAt")
Memberjclcod4f_6(s, ctx) ==
  LET r == LocalValue(s, 1, Units133) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units134), TRUE, Empty))
Units135 == <<4588, 55407, 9, 126>>
Units136 == StringUnits("character.charCodeAt")
Calljclcod4f_7(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_6(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units135, Val(c).f, Val(c).this, Ok(c.s, <<Num([k |-> "int", neg |-> FALSE, i |-> 0, m |-> <<>>, e |-> 0])>>), Units136)
Bodyjclcod4f_2(s, f, ctx, args) ==
  LET bodyCtx == [ctx EXCEPT !.var = ctx.lex] IN
  LET e == GetValueThen(Calljclcod4f_7(s, bodyCtx)) IN IF IsAbrupt(e) THEN e ELSE Abrupt(e.s, Completion("return", Val(e), Empty))
CodeRecordjclcod4f_2 == [id |-> CodeBasejclcod4f + 2, strict |-> TRUE, kind |-> "normal", length |-> 1, sourceText |-> <<300734575, 126, 163>>, naming |-> [naming |-> "anonymous", sfi |-> <<>>, inferred |-> <<>>], bare |-> TRUE]
Arrowjclcod4f_8(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_2, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Argumentsjclcod4f_9(s, ctx) ==
  LET a1 == Arrowjclcod4f_8(s, ctx, EmptyStr) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
MemberValuejclcod4f_10(s, ctx, pos) ==
  LET r == IdentifierValue(s, ctx.lex, Units4, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE PropertyValue(r.s, Val(r), Str(Units9), pos)
Units137 == <<4588, 55407, 9, 17>>
MemberValuejclcod4f_11(s, ctx, pos) ==
  LET r == MemberValuejclcod4f_10(s, ctx, Units137) IN IF IsAbrupt(r) THEN r ELSE PropertyValue(r.s, Val(r), Str(Units8), pos)
Units138 == <<4588, 55407, 9, 28>>
MemberValuejclcod4f_12(s, ctx, pos) ==
  LET r == MemberValuejclcod4f_11(s, ctx, Units138) IN IF IsAbrupt(r) THEN r ELSE PropertyValue(r.s, Val(r), Str(Units7), pos)
Units139 == <<4588, 55407, 9, 52>>
MemberValuejclcod4f_13(s, ctx, pos) ==
  LET r == MemberValuejclcod4f_12(s, ctx, Units139) IN IF IsAbrupt(r) THEN r ELSE PropertyValue(r.s, Val(r), Str(Units6), pos)
Units140 == <<4588, 55407, 9, 65>>
Memberjclcod4f_14(s, ctx) ==
  LET r == MemberValuejclcod4f_13(s, ctx, Units140) IN IF IsAbrupt(r) THEN r ELSE MemberKeyThen(Val(r), TRUE, Ok(r.s, Str(Units118)))
Units141 == StringUnits("split")
Memberjclcod4f_15(s, ctx) ==
  LET r == GetValueThen(Memberjclcod4f_14(s, ctx)) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units141), TRUE, Empty))
Units142 == <<4588, 55407, 9, 87>>
Calljclcod4f_16(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_15(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallArgumentsAt(Units142, Val(c).f, Val(c).this, Ok(c.s, <<Str(<<>>)>>))
Units143 == StringUnits("map")
Memberjclcod4f_17(s, ctx) ==
  LET r == GetValueThen(Calljclcod4f_16(s, ctx)) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units143), TRUE, Empty))
Units144 == <<4588, 55407, 9, 97>>
Calljclcod4f_18(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_17(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallArgumentsAt(Units144, Val(c).f, Val(c).this, Argumentsjclcod4f_9(c.s, ctx))
Units145 == StringUnits("join")
Memberjclcod4f_19(s, ctx) ==
  LET r == GetValueThen(Calljclcod4f_18(s, ctx)) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units145), TRUE, Empty))
Units146 == <<4588, 55407, 9, 141>>
Units147 == StringUnits(",")
Calljclcod4f_20(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_19(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallArgumentsAt(Units146, Val(c).f, Val(c).this, Ok(c.s, <<Str(Units147)>>))
Assignjclcod4f_21(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units128, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), GetValueThen(Calljclcod4f_20(t.s, ctx)))
Units148 == StringUnits("72,233,116,32,110,97,112,106,97")
Assignjclcod4f_22(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units129, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Ok(t.s, Str(Units148)))
Statementsjclcod4f_23(s, ctx) ==
  LET q1 == StatementResult(Assignjclcod4f_5(s, ctx), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  LET q2 == StatementResult(Assignjclcod4f_21(q1.s, ctx), Val(q1)) IN IF IsAbrupt(q2) THEN q2 ELSE
  StatementResult(Assignjclcod4f_22(q2.s, ctx), Val(q2))
CodeRecordjclcod4f_1 == [id |-> CodeBasejclcod4f + 1, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 1, 225>>, naming |-> [naming |-> "static", sfi |-> Units130, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_24(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_1, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_25(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units130, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_24(l1.s, ctx, Str(Units130))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Units149 == <<4588, 55407, 15, 122>>
Calljclcod4f_28(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_6(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units149, Val(c).f, Val(c).this, Ok(c.s, <<Num([k |-> "int", neg |-> FALSE, i |-> 0, m |-> <<>>, e |-> 0])>>), Units136)
Bodyjclcod4f_4(s, f, ctx, args) ==
  LET bodyCtx == [ctx EXCEPT !.var = ctx.lex] IN
  LET e == GetValueThen(Calljclcod4f_28(s, bodyCtx)) IN IF IsAbrupt(e) THEN e ELSE Abrupt(e.s, Completion("return", Val(e), Empty))
CodeRecordjclcod4f_4 == [id |-> CodeBasejclcod4f + 4, strict |-> TRUE, kind |-> "normal", length |-> 1, sourceText |-> <<300734575, 347, 384>>, naming |-> [naming |-> "anonymous", sfi |-> <<>>, inferred |-> <<>>], bare |-> TRUE]
Arrowjclcod4f_29(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_4, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Argumentsjclcod4f_30(s, ctx) ==
  LET a1 == Arrowjclcod4f_29(s, ctx, EmptyStr) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units150 == <<4588, 55407, 15, 17>>
MemberValuejclcod4f_32(s, ctx, pos) ==
  LET r == MemberValuejclcod4f_10(s, ctx, Units150) IN IF IsAbrupt(r) THEN r ELSE PropertyValue(r.s, Val(r), Str(Units8), pos)
Units151 == <<4588, 55407, 15, 28>>
MemberValuejclcod4f_33(s, ctx, pos) ==
  LET r == MemberValuejclcod4f_32(s, ctx, Units151) IN IF IsAbrupt(r) THEN r ELSE PropertyValue(r.s, Val(r), Str(Units7), pos)
Units152 == <<4588, 55407, 15, 52>>
MemberValuejclcod4f_34(s, ctx, pos) ==
  LET r == MemberValuejclcod4f_33(s, ctx, Units152) IN IF IsAbrupt(r) THEN r ELSE PropertyValue(r.s, Val(r), Str(Units6), pos)
Units153 == <<4588, 55407, 15, 65>>
Memberjclcod4f_35(s, ctx) ==
  LET r == MemberValuejclcod4f_34(s, ctx, Units153) IN IF IsAbrupt(r) THEN r ELSE MemberKeyThen(Val(r), TRUE, Ok(r.s, Str(Units117)))
Memberjclcod4f_36(s, ctx) ==
  LET r == GetValueThen(Memberjclcod4f_35(s, ctx)) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units141), TRUE, Empty))
Units154 == <<4588, 55407, 15, 83>>
Calljclcod4f_37(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_36(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallArgumentsAt(Units154, Val(c).f, Val(c).this, Ok(c.s, <<Str(<<>>)>>))
Memberjclcod4f_38(s, ctx) ==
  LET r == GetValueThen(Calljclcod4f_37(s, ctx)) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units143), TRUE, Empty))
Units155 == <<4588, 55407, 15, 93>>
Calljclcod4f_39(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_38(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallArgumentsAt(Units155, Val(c).f, Val(c).this, Argumentsjclcod4f_30(c.s, ctx))
Memberjclcod4f_40(s, ctx) ==
  LET r == GetValueThen(Calljclcod4f_39(s, ctx)) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units145), TRUE, Empty))
Units156 == <<4588, 55407, 15, 137>>
Calljclcod4f_41(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_40(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallArgumentsAt(Units156, Val(c).f, Val(c).this, Ok(c.s, <<Str(Units147)>>))
Assignjclcod4f_42(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units128, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), GetValueThen(Calljclcod4f_41(t.s, ctx)))
Units157 == StringUnits("78,97,112")
Assignjclcod4f_43(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units129, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Ok(t.s, Str(Units157)))
Statementsjclcod4f_44(s, ctx) ==
  LET q1 == StatementResult(Assignjclcod4f_5(s, ctx), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  LET q2 == StatementResult(Assignjclcod4f_42(q1.s, ctx), Val(q1)) IN IF IsAbrupt(q2) THEN q2 ELSE
  StatementResult(Assignjclcod4f_43(q2.s, ctx), Val(q2))
CodeRecordjclcod4f_3 == [id |-> CodeBasejclcod4f + 3, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 226, 424>>, naming |-> [naming |-> "static", sfi |-> Units131, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_45(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_3, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_46(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units131, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_45(l1.s, ctx, Str(Units131))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Unaryjclcod4f_47(s, ctx) ==
  UnaryThen("!", IdentifierValue(s, ctx.lex, Units127, TRUE, <<>>))
Binaryjclcod4f_48(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units128, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE EqualityRightThen(Val(r), "===", IdentifierValue(r.s, ctx.lex, Units129, TRUE, <<>>))
Logicaljclcod4f_49(s, ctx) ==
  LET r == Unaryjclcod4f_47(s, ctx) IN IF IsAbrupt(r) THEN r ELSE IF ToBooleanValue(Val(r)) THEN r ELSE Binaryjclcod4f_48(r.s, ctx)
CodeRecordjclcod4f_5 == [id |-> CodeBasejclcod4f + 5, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 425, 460>>, naming |-> [naming |-> "static", sfi |-> Units132, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_50(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_5, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_51(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units132, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_50(l1.s, ctx, Str(Units132))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Codejclcod4f_1(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  Statementsjclcod4f_23(i.s, i.ctx)
Codejclcod4f_2(s, f, ctx, args) ==
  LET r == Bodyjclcod4f_2([s EXCEPT !.frame = <<Arg(args, 1)>>], f, ctx, args) IN [r EXCEPT !.s.frame = s.frame]
Codejclcod4f_3(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  Statementsjclcod4f_44(i.s, i.ctx)
Codejclcod4f_4(s, f, ctx, args) ==
  LET r == Bodyjclcod4f_4([s EXCEPT !.frame = <<Arg(args, 1)>>], f, ctx, args) IN [r EXCEPT !.s.frame = s.frame]
Codejclcod4f_5(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  LET e == Logicaljclcod4f_49(i.s, i.ctx) IN IF IsAbrupt(e) THEN e ELSE Abrupt(e.s, Completion("return", Val(e), Empty))
VARIABLE heap
vars == <<heap>>
Step1(a) ==
  LET s == StepStart(a[1])
      converted == [s |-> s, args |-> <<>>]
  IN FaultActionOf(s, <<100, 97, 121, 79, 102, 87, 101, 101, 107>>, converted, {})
dayOfWeek == heap' \in ApplyTo(Step1, <<heap>>)
Step2(a) ==
  LET s == StepStart(a[1])
      converted == [s |-> s, args |-> <<>>]
  IN FaultActionOf(s, <<100, 97, 121, 79, 102, 77, 111, 110, 116, 104>>, converted, {})
dayOfMonth == heap' \in ApplyTo(Step2, <<heap>>)
Check3(a) ==
  LET converted == [s |-> StepStart(a[1]), args |-> <<>>]
  IN HoldsOf(converted.s, <<108, 97, 98, 101, 108, 77, 97, 116, 99, 104, 101, 115, 83, 101, 99, 116, 105, 111, 110>>, converted.args)
labelMatchesSection == ApplyTo(Check3, <<heap>>)
InitialSet == ApplyTo(InitialStates, InitialState)
Init == heap \in InitialSet
Next == \/ dayOfWeek
        \/ dayOfMonth
Spec == /\ Init
        /\ [][Next]_vars
====