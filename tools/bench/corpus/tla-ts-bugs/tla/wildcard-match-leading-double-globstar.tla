---- MODULE ProgramCode ----
EXTENDS ESRuntime, ESCanonical
CodeBasejclcod4f == 6
Units12 == StringUnits("result")
Units103 == StringUnits("expected")
Units104 == StringUnits("checkDoubleGlobstar")
Units105 == StringUnits("checkSingleGlobstar")
Units106 == StringUnits("emptyDirectory")
Units107 == StringUnits("namedDirectory")
Units108 == StringUnits("missingSlash")
Units109 == StringUnits("zeroSegments")
Units110 == StringUnits("leadingGlobstarsMatch")
Declarejclcod4f_3(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units103, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, Str(<<>>))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Units111 == StringUnits("wcmatch")
Units112 == <<4588, 55407, 7, 19>>
Units113 == StringUnits("**/**/*.js")
Calljclcod4f_4(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units111, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units112, Val(c), Undefined, Ok(c.s, <<Str(Units113)>>), Units111)
Units114 == <<4588, 55407, 7, 40>>
Units115 == StringUnits("src/index.js")
Calljclcod4f_5(s, ctx) ==
  LET c == CalleeThen(Calljclcod4f_4(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallArgumentsAt(Units114, Val(c).f, Val(c).this, Ok(c.s, <<Str(Units115)>>))
Argumentsjclcod4f_6(s, ctx) ==
  LET a1 == GetValueThen(Calljclcod4f_5(s, ctx)) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units116 == StringUnits("String")
Units117 == <<4588, 55407, 7, 12>>
Calljclcod4f_7(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units116, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units117, Val(c), Undefined, Argumentsjclcod4f_6(c.s, ctx), Units116)
Assignjclcod4f_8(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units12, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), GetValueThen(Calljclcod4f_7(t.s, ctx)))
Units118 == StringUnits("true")
Assignjclcod4f_9(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units103, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Ok(t.s, Str(Units118)))
Statementsjclcod4f_10(s, ctx) ==
  LET q1 == StatementResult(Assignjclcod4f_8(s, ctx), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  StatementResult(Assignjclcod4f_9(q1.s, ctx), Val(q1))
CodeRecordjclcod4f_1 == [id |-> CodeBasejclcod4f + 1, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 1, 88>>, naming |-> [naming |-> "static", sfi |-> Units104, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_11(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_1, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_12(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units104, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_11(l1.s, ctx, Str(Units104))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Units119 == <<4588, 55407, 12, 19>>
Units120 == StringUnits("**/*.js")
Calljclcod4f_13(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units111, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units119, Val(c), Undefined, Ok(c.s, <<Str(Units120)>>), Units111)
Units121 == <<4588, 55407, 12, 37>>
Calljclcod4f_14(s, ctx) ==
  LET c == CalleeThen(Calljclcod4f_13(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallArgumentsAt(Units121, Val(c).f, Val(c).this, Ok(c.s, <<Str(Units115)>>))
Argumentsjclcod4f_15(s, ctx) ==
  LET a1 == GetValueThen(Calljclcod4f_14(s, ctx)) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units122 == <<4588, 55407, 12, 12>>
Calljclcod4f_16(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units116, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units122, Val(c), Undefined, Argumentsjclcod4f_15(c.s, ctx), Units116)
Assignjclcod4f_17(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units12, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), GetValueThen(Calljclcod4f_16(t.s, ctx)))
Statementsjclcod4f_19(s, ctx) ==
  LET q1 == StatementResult(Assignjclcod4f_17(s, ctx), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  StatementResult(Assignjclcod4f_9(q1.s, ctx), Val(q1))
CodeRecordjclcod4f_2 == [id |-> CodeBasejclcod4f + 2, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 89, 173>>, naming |-> [naming |-> "static", sfi |-> Units105, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_20(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_2, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_21(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units105, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_20(l1.s, ctx, Str(Units105))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Units123 == <<4588, 55407, 17, 19>>
Units124 == StringUnits("**/**/")
Calljclcod4f_22(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units111, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units123, Val(c), Undefined, Ok(c.s, <<Str(Units124)>>), Units111)
Units125 == <<4588, 55407, 17, 36>>
Calljclcod4f_23(s, ctx) ==
  LET c == CalleeThen(Calljclcod4f_22(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallArgumentsAt(Units125, Val(c).f, Val(c).this, Ok(c.s, <<Str(<<>>)>>))
Argumentsjclcod4f_24(s, ctx) ==
  LET a1 == GetValueThen(Calljclcod4f_23(s, ctx)) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units126 == <<4588, 55407, 17, 12>>
Calljclcod4f_25(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units116, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units126, Val(c), Undefined, Argumentsjclcod4f_24(c.s, ctx), Units116)
Assignjclcod4f_26(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units12, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), GetValueThen(Calljclcod4f_25(t.s, ctx)))
Units127 == StringUnits("false")
Assignjclcod4f_27(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units103, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Ok(t.s, Str(Units127)))
Statementsjclcod4f_28(s, ctx) ==
  LET q1 == StatementResult(Assignjclcod4f_26(s, ctx), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  StatementResult(Assignjclcod4f_27(q1.s, ctx), Val(q1))
CodeRecordjclcod4f_3 == [id |-> CodeBasejclcod4f + 3, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 174, 246>>, naming |-> [naming |-> "static", sfi |-> Units106, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_29(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_3, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_30(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units106, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_29(l1.s, ctx, Str(Units106))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Units128 == <<4588, 55407, 22, 19>>
Calljclcod4f_31(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units111, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units128, Val(c), Undefined, Ok(c.s, <<Str(Units124)>>), Units111)
Units129 == <<4588, 55407, 22, 36>>
Units130 == StringUnits("src/")
Calljclcod4f_32(s, ctx) ==
  LET c == CalleeThen(Calljclcod4f_31(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallArgumentsAt(Units129, Val(c).f, Val(c).this, Ok(c.s, <<Str(Units130)>>))
Argumentsjclcod4f_33(s, ctx) ==
  LET a1 == GetValueThen(Calljclcod4f_32(s, ctx)) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units131 == <<4588, 55407, 22, 12>>
Calljclcod4f_34(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units116, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units131, Val(c), Undefined, Argumentsjclcod4f_33(c.s, ctx), Units116)
Assignjclcod4f_35(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units12, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), GetValueThen(Calljclcod4f_34(t.s, ctx)))
Statementsjclcod4f_37(s, ctx) ==
  LET q1 == StatementResult(Assignjclcod4f_35(s, ctx), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  StatementResult(Assignjclcod4f_9(q1.s, ctx), Val(q1))
CodeRecordjclcod4f_4 == [id |-> CodeBasejclcod4f + 4, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 247, 322>>, naming |-> [naming |-> "static", sfi |-> Units107, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_38(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_4, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_39(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units107, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_38(l1.s, ctx, Str(Units107))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Units132 == <<4588, 55407, 27, 19>>
Calljclcod4f_40(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units111, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units132, Val(c), Undefined, Ok(c.s, <<Str(Units124)>>), Units111)
Units133 == <<4588, 55407, 27, 36>>
Calljclcod4f_41(s, ctx) ==
  LET c == CalleeThen(Calljclcod4f_40(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallArgumentsAt(Units133, Val(c).f, Val(c).this, Ok(c.s, <<Str(<<115, 114, 99>>)>>))
Argumentsjclcod4f_42(s, ctx) ==
  LET a1 == GetValueThen(Calljclcod4f_41(s, ctx)) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units134 == <<4588, 55407, 27, 12>>
Calljclcod4f_43(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units116, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units134, Val(c), Undefined, Argumentsjclcod4f_42(c.s, ctx), Units116)
Assignjclcod4f_44(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units12, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), GetValueThen(Calljclcod4f_43(t.s, ctx)))
Statementsjclcod4f_46(s, ctx) ==
  LET q1 == StatementResult(Assignjclcod4f_44(s, ctx), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  StatementResult(Assignjclcod4f_27(q1.s, ctx), Val(q1))
CodeRecordjclcod4f_5 == [id |-> CodeBasejclcod4f + 5, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 323, 398>>, naming |-> [naming |-> "static", sfi |-> Units108, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_47(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_5, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_48(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units108, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_47(l1.s, ctx, Str(Units108))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Units135 == <<4588, 55407, 32, 19>>
Units136 == StringUnits("**/**")
Calljclcod4f_49(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units111, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units135, Val(c), Undefined, Ok(c.s, <<Str(Units136)>>), Units111)
Units137 == <<4588, 55407, 32, 35>>
Calljclcod4f_50(s, ctx) ==
  LET c == CalleeThen(Calljclcod4f_49(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallArgumentsAt(Units137, Val(c).f, Val(c).this, Ok(c.s, <<Str(<<>>)>>))
Argumentsjclcod4f_51(s, ctx) ==
  LET a1 == GetValueThen(Calljclcod4f_50(s, ctx)) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units138 == <<4588, 55407, 32, 12>>
Calljclcod4f_52(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units116, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units138, Val(c), Undefined, Argumentsjclcod4f_51(c.s, ctx), Units116)
Assignjclcod4f_53(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units12, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), GetValueThen(Calljclcod4f_52(t.s, ctx)))
Statementsjclcod4f_55(s, ctx) ==
  LET q1 == StatementResult(Assignjclcod4f_53(s, ctx), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  StatementResult(Assignjclcod4f_9(q1.s, ctx), Val(q1))
CodeRecordjclcod4f_6 == [id |-> CodeBasejclcod4f + 6, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 399, 469>>, naming |-> [naming |-> "static", sfi |-> Units109, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_56(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_6, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_57(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units109, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_56(l1.s, ctx, Str(Units109))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Binaryjclcod4f_58(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units12, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE EqualityRightThen(Val(r), "===", IdentifierValue(r.s, ctx.lex, Units103, TRUE, <<>>))
CodeRecordjclcod4f_7 == [id |-> CodeBasejclcod4f + 7, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 470, 494>>, naming |-> [naming |-> "static", sfi |-> Units110, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_59(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_7, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_60(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units110, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_59(l1.s, ctx, Str(Units110))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Codejclcod4f_1(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  Statementsjclcod4f_10(i.s, i.ctx)
Codejclcod4f_2(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  Statementsjclcod4f_19(i.s, i.ctx)
Codejclcod4f_3(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  Statementsjclcod4f_28(i.s, i.ctx)
Codejclcod4f_4(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  Statementsjclcod4f_37(i.s, i.ctx)
Codejclcod4f_5(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  Statementsjclcod4f_46(i.s, i.ctx)
Codejclcod4f_6(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  Statementsjclcod4f_55(i.s, i.ctx)
Codejclcod4f_7(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  LET e == Binaryjclcod4f_58(i.s, i.ctx) IN IF IsAbrupt(e) THEN e ELSE Abrupt(e.s, Completion("return", Val(e), Empty))
VARIABLE heap
vars == <<heap>>
Step1(a) ==
  LET s == StepStart(a[1])
      converted == [s |-> s, args |-> <<>>]
  IN FaultActionOf(s, <<99, 104, 101, 99, 107, 68, 111, 117, 98, 108, 101, 71, 108, 111, 98, 115, 116, 97, 114>>, converted, {}, a, "checkDoubleGlobstar throws: ", ", at model.ts:6")
checkDoubleGlobstar == heap' \in ApplyTo(Step1, <<heap>>)
Step2(a) ==
  LET s == StepStart(a[1])
      converted == [s |-> s, args |-> <<>>]
  IN FaultActionOf(s, <<99, 104, 101, 99, 107, 83, 105, 110, 103, 108, 101, 71, 108, 111, 98, 115, 116, 97, 114>>, converted, {}, a, "checkSingleGlobstar throws: ", ", at model.ts:11")
checkSingleGlobstar == heap' \in ApplyTo(Step2, <<heap>>)
Step3(a) ==
  LET s == StepStart(a[1])
      converted == [s |-> s, args |-> <<>>]
  IN FaultActionOf(s, <<101, 109, 112, 116, 121, 68, 105, 114, 101, 99, 116, 111, 114, 121>>, converted, {}, a, "emptyDirectory throws: ", ", at model.ts:16")
emptyDirectory == heap' \in ApplyTo(Step3, <<heap>>)
Step4(a) ==
  LET s == StepStart(a[1])
      converted == [s |-> s, args |-> <<>>]
  IN FaultActionOf(s, <<110, 97, 109, 101, 100, 68, 105, 114, 101, 99, 116, 111, 114, 121>>, converted, {}, a, "namedDirectory throws: ", ", at model.ts:21")
namedDirectory == heap' \in ApplyTo(Step4, <<heap>>)
Step5(a) ==
  LET s == StepStart(a[1])
      converted == [s |-> s, args |-> <<>>]
  IN FaultActionOf(s, <<109, 105, 115, 115, 105, 110, 103, 83, 108, 97, 115, 104>>, converted, {}, a, "missingSlash throws: ", ", at model.ts:26")
missingSlash == heap' \in ApplyTo(Step5, <<heap>>)
Step6(a) ==
  LET s == StepStart(a[1])
      converted == [s |-> s, args |-> <<>>]
  IN FaultActionOf(s, <<122, 101, 114, 111, 83, 101, 103, 109, 101, 110, 116, 115>>, converted, {}, a, "zeroSegments throws: ", ", at model.ts:31")
zeroSegments == heap' \in ApplyTo(Step6, <<heap>>)
Check7(a) ==
  LET converted == [s |-> StepStart(a[1]), args |-> <<>>]
  IN HoldsOf(converted.s, <<108, 101, 97, 100, 105, 110, 103, 71, 108, 111, 98, 115, 116, 97, 114, 115, 77, 97, 116, 99, 104>>, converted.args)
leadingGlobstarsMatch == ApplyTo(Check7, <<heap>>)
InitialSet == ApplyTo(InitialStates, InitialState)
Init == heap \in InitialSet
Next == \/ checkDoubleGlobstar
        \/ checkSingleGlobstar
        \/ emptyDirectory
        \/ namedDirectory
        \/ missingSlash
        \/ zeroSegments
Spec == /\ Init
        /\ [][Next]_vars
====