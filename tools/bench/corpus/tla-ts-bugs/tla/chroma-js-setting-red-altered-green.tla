---- MODULE ProgramCode ----
EXTENDS ESRuntime, ESCanonical
CodeBasejclcod4f == 255
Units20 == StringUnits("String")
Units165 == StringUnits("rgb")
Units328 == <<1>>
Units340 == StringUnits("result")
Units675 == StringUnits("chroma")
Units857 == StringUnits("gl")
Units1739 == StringUnits("set")
Units2955 == StringUnits("tested")
Units2956 == StringUnits("expected")
Units2957 == StringUnits("halfGreen")
Units2958 == StringUnits("integerGreen")
Units2959 == StringUnits("greenIsUnchanged")
Declarejclcod4f_2(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units2955, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, False)) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Declarejclcod4f_3(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units340, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, Str(<<>>))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Declarejclcod4f_4(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units2956, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, Str(<<>>))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Assignjclcod4f_5(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units2955, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Ok(t.s, True))
Memberjclcod4f_6(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units675, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units857), TRUE, Empty))
Units2960 == <<4588, 55407, 9, 26>>
Units2961 == StringUnits("chroma.gl")
Calljclcod4f_7(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_6(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units2960, Val(c).f, Val(c).this, Ok(c.s, <<Num([k |-> "int", neg |-> FALSE, i |-> 1, m |-> <<>>, e |-> 0]), Num([k |-> "fin", neg |-> FALSE, i |-> 0, m |-> Units328, e |-> -1]), Num([k |-> "int", neg |-> FALSE, i |-> 0, m |-> <<>>, e |-> 0])>>), Units2961)
Memberjclcod4f_8(s, ctx) ==
  LET r == GetValueThen(Calljclcod4f_7(s, ctx)) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units1739), TRUE, Empty))
Units2962 == <<4588, 55407, 9, 40>>
Units2963 == StringUnits("rgb.r")
Calljclcod4f_9(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_8(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallArgumentsAt(Units2962, Val(c).f, Val(c).this, Ok(c.s, <<Str(Units2963), Num([k |-> "int", neg |-> FALSE, i |-> 0, m |-> <<>>, e |-> 0])>>))
Memberjclcod4f_10(s, ctx) ==
  LET r == GetValueThen(Calljclcod4f_9(s, ctx)) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units165), TRUE, Empty))
Units2964 == <<4588, 55407, 9, 56>>
Calljclcod4f_11(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_10(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallArgumentsAt(Units2964, Val(c).f, Val(c).this, Ok(c.s, <<False>>))
Memberjclcod4f_12(s, ctx) ==
  LET r == GetValueThen(Calljclcod4f_11(s, ctx)) IN IF IsAbrupt(r) THEN r ELSE MemberKeyThen(Val(r), TRUE, Ok(r.s, Num([k |-> "int", neg |-> FALSE, i |-> 1, m |-> <<>>, e |-> 0])))
Argumentsjclcod4f_13(s, ctx) ==
  LET a1 == GetValueThen(Memberjclcod4f_12(s, ctx)) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units2965 == <<4588, 55407, 9, 12>>
Calljclcod4f_14(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units20, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units2965, Val(c), Undefined, Argumentsjclcod4f_13(c.s, ctx), Units20)
Assignjclcod4f_15(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units340, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), GetValueThen(Calljclcod4f_14(t.s, ctx)))
Units2966 == StringUnits("127.5")
Assignjclcod4f_16(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units2956, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Ok(t.s, Str(Units2966)))
Statementsjclcod4f_17(s, ctx) ==
  LET q1 == StatementResult(Assignjclcod4f_5(s, ctx), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  LET q2 == StatementResult(Assignjclcod4f_15(q1.s, ctx), Val(q1)) IN IF IsAbrupt(q2) THEN q2 ELSE
  StatementResult(Assignjclcod4f_16(q2.s, ctx), Val(q2))
CodeRecordjclcod4f_1 == [id |-> CodeBasejclcod4f + 1, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 1, 119>>, naming |-> [naming |-> "static", sfi |-> Units2957, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_18(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_1, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_19(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units2957, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_18(l1.s, ctx, Str(Units2957))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Memberjclcod4f_21(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units675, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units165), TRUE, Empty))
Units2967 == <<4588, 55407, 15, 26>>
Units2968 == StringUnits("chroma.rgb")
Calljclcod4f_22(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_21(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units2967, Val(c).f, Val(c).this, Ok(c.s, <<Num([k |-> "int", neg |-> FALSE, i |-> 255, m |-> <<>>, e |-> 0]), Num([k |-> "int", neg |-> FALSE, i |-> 128, m |-> <<>>, e |-> 0]), Num([k |-> "int", neg |-> FALSE, i |-> 0, m |-> <<>>, e |-> 0])>>), Units2968)
Memberjclcod4f_23(s, ctx) ==
  LET r == GetValueThen(Calljclcod4f_22(s, ctx)) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units1739), TRUE, Empty))
Units2969 == <<4588, 55407, 15, 43>>
Calljclcod4f_24(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_23(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallArgumentsAt(Units2969, Val(c).f, Val(c).this, Ok(c.s, <<Str(Units2963), Num([k |-> "int", neg |-> FALSE, i |-> 0, m |-> <<>>, e |-> 0])>>))
Memberjclcod4f_25(s, ctx) ==
  LET r == GetValueThen(Calljclcod4f_24(s, ctx)) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units165), TRUE, Empty))
Units2970 == <<4588, 55407, 15, 59>>
Calljclcod4f_26(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_25(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallArgumentsAt(Units2970, Val(c).f, Val(c).this, Ok(c.s, <<False>>))
Memberjclcod4f_27(s, ctx) ==
  LET r == GetValueThen(Calljclcod4f_26(s, ctx)) IN IF IsAbrupt(r) THEN r ELSE MemberKeyThen(Val(r), TRUE, Ok(r.s, Num([k |-> "int", neg |-> FALSE, i |-> 1, m |-> <<>>, e |-> 0])))
Argumentsjclcod4f_28(s, ctx) ==
  LET a1 == GetValueThen(Memberjclcod4f_27(s, ctx)) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units2971 == <<4588, 55407, 15, 12>>
Calljclcod4f_29(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units20, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units2971, Val(c), Undefined, Argumentsjclcod4f_28(c.s, ctx), Units20)
Assignjclcod4f_30(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units340, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), GetValueThen(Calljclcod4f_29(t.s, ctx)))
Units2972 == StringUnits("128")
Assignjclcod4f_31(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units2956, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Ok(t.s, Str(Units2972)))
Statementsjclcod4f_32(s, ctx) ==
  LET q1 == StatementResult(Assignjclcod4f_5(s, ctx), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  LET q2 == StatementResult(Assignjclcod4f_30(q1.s, ctx), Val(q1)) IN IF IsAbrupt(q2) THEN q2 ELSE
  StatementResult(Assignjclcod4f_31(q2.s, ctx), Val(q2))
CodeRecordjclcod4f_2 == [id |-> CodeBasejclcod4f + 2, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 120, 239>>, naming |-> [naming |-> "static", sfi |-> Units2958, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_33(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_2, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_34(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units2958, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_33(l1.s, ctx, Str(Units2958))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Unaryjclcod4f_35(s, ctx) ==
  UnaryThen("!", IdentifierValue(s, ctx.lex, Units2955, TRUE, <<>>))
Binaryjclcod4f_36(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units340, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE EqualityRightThen(Val(r), "===", IdentifierValue(r.s, ctx.lex, Units2956, TRUE, <<>>))
Logicaljclcod4f_37(s, ctx) ==
  LET r == Unaryjclcod4f_35(s, ctx) IN IF IsAbrupt(r) THEN r ELSE IF ToBooleanValue(Val(r)) THEN r ELSE Binaryjclcod4f_36(r.s, ctx)
CodeRecordjclcod4f_3 == [id |-> CodeBasejclcod4f + 3, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 240, 275>>, naming |-> [naming |-> "static", sfi |-> Units2959, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_38(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_3, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_39(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units2959, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_38(l1.s, ctx, Str(Units2959))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Codejclcod4f_1(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  Statementsjclcod4f_17(i.s, i.ctx)
Codejclcod4f_2(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  Statementsjclcod4f_32(i.s, i.ctx)
Codejclcod4f_3(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  LET e == Logicaljclcod4f_37(i.s, i.ctx) IN IF IsAbrupt(e) THEN e ELSE Abrupt(e.s, Completion("return", Val(e), Empty))
VARIABLE heap
vars == <<heap>>
Step1(a) ==
  LET s == StepStart(a[1])
      converted == [s |-> s, args |-> <<>>]
  IN FaultActionOf(s, <<104, 97, 108, 102, 71, 114, 101, 101, 110>>, converted, {})
halfGreen == heap' \in ApplyTo(Step1, <<heap>>)
Step2(a) ==
  LET s == StepStart(a[1])
      converted == [s |-> s, args |-> <<>>]
  IN FaultActionOf(s, <<105, 110, 116, 101, 103, 101, 114, 71, 114, 101, 101, 110>>, converted, {})
integerGreen == heap' \in ApplyTo(Step2, <<heap>>)
Check3(a) ==
  LET converted == [s |-> StepStart(a[1]), args |-> <<>>]
  IN HoldsOf(converted.s, <<103, 114, 101, 101, 110, 73, 115, 85, 110, 99, 104, 97, 110, 103, 101, 100>>, converted.args)
greenIsUnchanged == ApplyTo(Check3, <<heap>>)
InitialSet == ApplyTo(InitialStates, InitialState)
Init == heap \in InitialSet
Next == \/ halfGreen
        \/ integerGreen
Spec == /\ Init
        /\ [][Next]_vars
====