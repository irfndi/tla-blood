---- MODULE ProgramCode ----
EXTENDS ESRuntime, ESCanonical
CodeBasejclcod4f == 6
Units84 == StringUnits("0")
Units91 == StringUnits("options")
Units98 == StringUnits("1")
Units99 == StringUnits("tested")
Units100 == StringUnits("separator")
Units101 == StringUnits("indent")
Units102 == StringUnits("mixedValues")
Units103 == StringUnits("checkSeparator")
Units104 == StringUnits("checkMixedValues")
Units105 == StringUnits("valueKeepsSpace")
Declarejclcod4f_2(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units99, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, False)) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Declarejclcod4f_3(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units100, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, Str(<<>>))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Declarejclcod4f_4(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units101, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, Str(<<>>))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Declarejclcod4f_5(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units102, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, False)) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Assignjclcod4f_6(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units99, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Ok(t.s, True))
Assignjclcod4f_7(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units102, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Ok(t.s, False))
Units106 == StringUnits("--separator")
Units107 == StringUnits("2")
Units108 == StringUnits("--indent=\t")
Arrayjclcod4f_8(s, ctx) ==
  LET a == ArrayCreate(s, 0, Intrinsic(s, "ArrayPrototype")) IN
  ArrayLiteralThen(Val(a), LET e1 == ArrayElementResult(Val(a), Str(Units84), Ok(a.s, Str(Units106))) IN IF IsAbrupt(e1) THEN e1 ELSE
  LET e2 == ArrayElementResult(Val(a), Str(Units98), Ok(e1.s, Str(<<32>>))) IN IF IsAbrupt(e2) THEN e2 ELSE
  LET e3 == ArrayElementResult(Val(a), Str(Units107), Ok(e2.s, Str(Units108))) IN IF IsAbrupt(e3) THEN e3 ELSE
  Ok(e3.s, 3))
Argumentsjclcod4f_9(s, ctx) ==
  LET a1 == Arrayjclcod4f_8(s, ctx) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units109 == StringUnits("getopts")
Units110 == <<4588, 55407, 11, 19>>
Calljclcod4f_10(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units109, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units110, Val(c), Undefined, Argumentsjclcod4f_9(c.s, ctx), Units109)
Declarejclcod4f_11(s, ctx) ==
  LET l1 == Ok(s, LocalReference(1, TRUE, Units91, TRUE)) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), GetValueThen(Calljclcod4f_10(l1.s, ctx))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Memberjclcod4f_12(s, ctx) ==
  LET r == LocalValue(s, 1, Units91) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units100), TRUE, Empty))
Typeofjclcod4f_13(s, ctx) ==
  TypeofThen(Memberjclcod4f_12(s, ctx))
Units111 == StringUnits(":")
Binaryjclcod4f_14(s, ctx) ==
  LET r == Typeofjclcod4f_13(s, ctx) IN IF IsAbrupt(r) THEN r ELSE BinaryRightThen(Val(r), "+", Ok(r.s, Str(Units111)))
MemberValuejclcod4f_15(s, ctx, pos) ==
  LET r == LocalValue(s, 1, Units91) IN IF IsAbrupt(r) THEN r ELSE PropertyValue(r.s, Val(r), Str(Units100), pos)
Units112 == <<4588, 55407, 12, 56>>
Binaryjclcod4f_16(s, ctx) ==
  LET r == Binaryjclcod4f_14(s, ctx) IN IF IsAbrupt(r) THEN r ELSE BinaryRightThen(Val(r), "+", MemberValuejclcod4f_15(r.s, ctx, Units112))
Assignjclcod4f_17(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units100, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Binaryjclcod4f_16(t.s, ctx))
Memberjclcod4f_18(s, ctx) ==
  LET r == LocalValue(s, 1, Units91) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units101), TRUE, Empty))
Typeofjclcod4f_19(s, ctx) ==
  TypeofThen(Memberjclcod4f_18(s, ctx))
Binaryjclcod4f_20(s, ctx) ==
  LET r == Typeofjclcod4f_19(s, ctx) IN IF IsAbrupt(r) THEN r ELSE BinaryRightThen(Val(r), "+", Ok(r.s, Str(Units111)))
MemberValuejclcod4f_21(s, ctx, pos) ==
  LET r == LocalValue(s, 1, Units91) IN IF IsAbrupt(r) THEN r ELSE PropertyValue(r.s, Val(r), Str(Units101), pos)
Units113 == <<4588, 55407, 13, 50>>
Binaryjclcod4f_22(s, ctx) ==
  LET r == Binaryjclcod4f_20(s, ctx) IN IF IsAbrupt(r) THEN r ELSE BinaryRightThen(Val(r), "+", MemberValuejclcod4f_21(r.s, ctx, Units113))
Assignjclcod4f_23(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units101, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Binaryjclcod4f_22(t.s, ctx))
Statementsjclcod4f_24(s, ctx) ==
  LET q1 == StatementResult(Assignjclcod4f_6(s, ctx), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  LET q2 == StatementResult(Assignjclcod4f_7(q1.s, ctx), Val(q1)) IN IF IsAbrupt(q2) THEN q2 ELSE
  LET q3 == StatementResult(Declarejclcod4f_11(q2.s, ctx), Val(q2)) IN IF IsAbrupt(q3) THEN q3 ELSE
  LET q4 == StatementResult(Assignjclcod4f_17(q3.s, ctx), Val(q3)) IN IF IsAbrupt(q4) THEN q4 ELSE
  StatementResult(Assignjclcod4f_23(q4.s, ctx), Val(q4))
Bodyjclcod4f_1(s, f, ctx, args) ==
  LET bodyCtx == [ctx EXCEPT !.var = ctx.lex] IN
  Statementsjclcod4f_24(s, bodyCtx)
CodeRecordjclcod4f_1 == [id |-> CodeBasejclcod4f + 1, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 1, 236>>, naming |-> [naming |-> "static", sfi |-> Units103, inferred |-> Empty], bare |-> TRUE]
Arrowjclcod4f_25(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_1, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_26(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units103, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_25(l1.s, ctx, Str(Units103))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Assignjclcod4f_28(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units102, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Ok(t.s, True))
Units114 == StringUnits("--indent=2")
Arrayjclcod4f_29(s, ctx) ==
  LET a == ArrayCreate(s, 0, Intrinsic(s, "ArrayPrototype")) IN
  ArrayLiteralThen(Val(a), LET e1 == ArrayElementResult(Val(a), Str(Units84), Ok(a.s, Str(Units106))) IN IF IsAbrupt(e1) THEN e1 ELSE
  LET e2 == ArrayElementResult(Val(a), Str(Units98), Ok(e1.s, Str(<<97, 32, 98>>))) IN IF IsAbrupt(e2) THEN e2 ELSE
  LET e3 == ArrayElementResult(Val(a), Str(Units107), Ok(e2.s, Str(Units114))) IN IF IsAbrupt(e3) THEN e3 ELSE
  Ok(e3.s, 3))
Argumentsjclcod4f_30(s, ctx) ==
  LET a1 == Arrayjclcod4f_29(s, ctx) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units115 == <<4588, 55407, 19, 19>>
Calljclcod4f_31(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units109, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units115, Val(c), Undefined, Argumentsjclcod4f_30(c.s, ctx), Units109)
Declarejclcod4f_32(s, ctx) ==
  LET l1 == Ok(s, LocalReference(1, TRUE, Units91, TRUE)) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), GetValueThen(Calljclcod4f_31(l1.s, ctx))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Units116 == <<4588, 55407, 20, 56>>
Binaryjclcod4f_37(s, ctx) ==
  LET r == Binaryjclcod4f_14(s, ctx) IN IF IsAbrupt(r) THEN r ELSE BinaryRightThen(Val(r), "+", MemberValuejclcod4f_15(r.s, ctx, Units116))
Assignjclcod4f_38(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units100, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Binaryjclcod4f_37(t.s, ctx))
Units117 == <<4588, 55407, 21, 50>>
Binaryjclcod4f_43(s, ctx) ==
  LET r == Binaryjclcod4f_20(s, ctx) IN IF IsAbrupt(r) THEN r ELSE BinaryRightThen(Val(r), "+", MemberValuejclcod4f_21(r.s, ctx, Units117))
Assignjclcod4f_44(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units101, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Binaryjclcod4f_43(t.s, ctx))
Statementsjclcod4f_45(s, ctx) ==
  LET q1 == StatementResult(Assignjclcod4f_6(s, ctx), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  LET q2 == StatementResult(Assignjclcod4f_28(q1.s, ctx), Val(q1)) IN IF IsAbrupt(q2) THEN q2 ELSE
  LET q3 == StatementResult(Declarejclcod4f_32(q2.s, ctx), Val(q2)) IN IF IsAbrupt(q3) THEN q3 ELSE
  LET q4 == StatementResult(Assignjclcod4f_38(q3.s, ctx), Val(q3)) IN IF IsAbrupt(q4) THEN q4 ELSE
  StatementResult(Assignjclcod4f_44(q4.s, ctx), Val(q4))
Bodyjclcod4f_2(s, f, ctx, args) ==
  LET bodyCtx == [ctx EXCEPT !.var = ctx.lex] IN
  Statementsjclcod4f_45(s, bodyCtx)
CodeRecordjclcod4f_2 == [id |-> CodeBasejclcod4f + 2, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 237, 472>>, naming |-> [naming |-> "static", sfi |-> Units104, inferred |-> Empty], bare |-> TRUE]
Arrowjclcod4f_46(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_2, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_47(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units104, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_46(l1.s, ctx, Str(Units104))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Unaryjclcod4f_48(s, ctx) ==
  UnaryThen("!", IdentifierValue(s, ctx.lex, Units99, TRUE, <<>>))
Units118 == StringUnits("string:a b")
Binaryjclcod4f_49(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units100, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE EqualityRightThen(Val(r), "===", Ok(r.s, Str(Units118)))
Units119 == StringUnits("number:2")
Binaryjclcod4f_50(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units101, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE EqualityRightThen(Val(r), "===", Ok(r.s, Str(Units119)))
Logicaljclcod4f_51(s, ctx) ==
  LET r == Binaryjclcod4f_49(s, ctx) IN IF IsAbrupt(r) THEN r ELSE IF ~ToBooleanValue(Val(r)) THEN r ELSE Binaryjclcod4f_50(r.s, ctx)
Units120 == StringUnits("string: ")
Binaryjclcod4f_52(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units100, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE EqualityRightThen(Val(r), "===", Ok(r.s, Str(Units120)))
Units121 == StringUnits("string:\t")
Binaryjclcod4f_53(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units101, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE EqualityRightThen(Val(r), "===", Ok(r.s, Str(Units121)))
Logicaljclcod4f_54(s, ctx) ==
  LET r == Binaryjclcod4f_52(s, ctx) IN IF IsAbrupt(r) THEN r ELSE IF ~ToBooleanValue(Val(r)) THEN r ELSE Binaryjclcod4f_53(r.s, ctx)
Conditionaljclcod4f_55(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units102, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE IF ToBooleanValue(Val(r)) THEN Logicaljclcod4f_51(r.s, ctx) ELSE Logicaljclcod4f_54(r.s, ctx)
Logicaljclcod4f_56(s, ctx) ==
  LET r == Unaryjclcod4f_48(s, ctx) IN IF IsAbrupt(r) THEN r ELSE IF ToBooleanValue(Val(r)) THEN r ELSE Conditionaljclcod4f_55(r.s, ctx)
CodeRecordjclcod4f_3 == [id |-> CodeBasejclcod4f + 3, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 473, 613>>, naming |-> [naming |-> "static", sfi |-> Units105, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_57(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_3, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_58(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units105, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_57(l1.s, ctx, Str(Units105))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Codejclcod4f_1(s, f, ctx, args) ==
  LET r == Bodyjclcod4f_1([s EXCEPT !.frame = <<Empty>>], f, ctx, args) IN [r EXCEPT !.s.frame = s.frame]
Codejclcod4f_2(s, f, ctx, args) ==
  LET r == Bodyjclcod4f_2([s EXCEPT !.frame = <<Empty>>], f, ctx, args) IN [r EXCEPT !.s.frame = s.frame]
Codejclcod4f_3(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  LET e == Logicaljclcod4f_56(i.s, i.ctx) IN IF IsAbrupt(e) THEN e ELSE Abrupt(e.s, Completion("return", Val(e), Empty))
VARIABLE heap
vars == <<heap>>
Step1(a) ==
  LET s == StepStart(a[1])
      converted == [s |-> s, args |-> <<>>]
  IN FaultActionOf(s, <<99, 104, 101, 99, 107, 83, 101, 112, 97, 114, 97, 116, 111, 114>>, converted, {}, a, "checkSeparator throws: ", ", at model.ts:8")
checkSeparator == heap' \in ApplyTo(Step1, <<heap>>)
Step2(a) ==
  LET s == StepStart(a[1])
      converted == [s |-> s, args |-> <<>>]
  IN FaultActionOf(s, <<99, 104, 101, 99, 107, 77, 105, 120, 101, 100, 86, 97, 108, 117, 101, 115>>, converted, {}, a, "checkMixedValues throws: ", ", at model.ts:16")
checkMixedValues == heap' \in ApplyTo(Step2, <<heap>>)
Check3(a) ==
  LET converted == [s |-> StepStart(a[1]), args |-> <<>>]
  IN HoldsOf(converted.s, <<118, 97, 108, 117, 101, 75, 101, 101, 112, 115, 83, 112, 97, 99, 101>>, converted.args)
valueKeepsSpace == ApplyTo(Check3, <<heap>>)
InitialSet == ApplyTo(InitialStates, InitialState)
Init == heap \in InitialSet
Next == \/ checkSeparator
        \/ checkMixedValues
Spec == /\ Init
        /\ [][Next]_vars
====