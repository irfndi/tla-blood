---- MODULE ProgramCode ----
EXTENDS ESRuntime, ESCanonical
CodeBasejclcod4f == 14
Units52 == StringUnits("NaN")
Units68 == StringUnits("tested")
Units69 == StringUnits("result")
Units70 == StringUnits("expected")
Units71 == StringUnits("missingLast")
Units72 == StringUnits("missingFirst")
Units73 == StringUnits("complete")
Units74 == StringUnits("maximumReflectsMissingData")
Declarejclcod4f_2(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units68, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, False)) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Declarejclcod4f_3(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units69, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, Str(<<>>))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Declarejclcod4f_4(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units70, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, Str(<<>>))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Assignjclcod4f_5(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units68, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Ok(t.s, True))
Units75 == StringUnits("Infinity")
Units76 == <<1311, 9175, 31457, 200>>
Argumentsjclcod4f_6(s, ctx) ==
  LET a1 == IdentifierValue(s, ctx.lex, Units75, TRUE, <<>>) IN IF IsAbrupt(a1) THEN a1 ELSE
  LET a3 == IdentifierValue(a1.s, ctx.lex, Units52, TRUE, <<>>) IN IF IsAbrupt(a3) THEN a3 ELSE
  Ok(a3.s, <<Val(a1), Num([k |-> "fin", neg |-> FALSE, i |-> 0, m |-> Units76, e |-> -51]), Val(a3)>>)
Units77 == StringUnits("fn")
Units78 == <<4588, 55407, 9, 19>>
Calljclcod4f_7(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units77, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units78, Val(c), Undefined, Argumentsjclcod4f_6(c.s, ctx), Units77)
Argumentsjclcod4f_8(s, ctx) ==
  LET a1 == GetValueThen(Calljclcod4f_7(s, ctx)) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units79 == StringUnits("String")
Units80 == <<4588, 55407, 9, 12>>
Calljclcod4f_9(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units79, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units80, Val(c), Undefined, Argumentsjclcod4f_8(c.s, ctx), Units79)
Assignjclcod4f_10(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units69, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), GetValueThen(Calljclcod4f_9(t.s, ctx)))
Assignjclcod4f_11(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units70, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Ok(t.s, Str(Units52)))
Statementsjclcod4f_12(s, ctx) ==
  LET q1 == StatementResult(Assignjclcod4f_5(s, ctx), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  LET q2 == StatementResult(Assignjclcod4f_10(q1.s, ctx), Val(q1)) IN IF IsAbrupt(q2) THEN q2 ELSE
  StatementResult(Assignjclcod4f_11(q2.s, ctx), Val(q2))
CodeRecordjclcod4f_1 == [id |-> CodeBasejclcod4f + 1, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 1, 90>>, naming |-> [naming |-> "static", sfi |-> Units71, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_13(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_1, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_14(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units71, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_13(l1.s, ctx, Str(Units71))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Argumentsjclcod4f_16(s, ctx) ==
  LET a1 == IdentifierValue(s, ctx.lex, Units52, TRUE, <<>>) IN IF IsAbrupt(a1) THEN a1 ELSE
  LET a3 == IdentifierValue(a1.s, ctx.lex, Units75, TRUE, <<>>) IN IF IsAbrupt(a3) THEN a3 ELSE
  Ok(a3.s, <<Val(a1), Num([k |-> "fin", neg |-> FALSE, i |-> 0, m |-> Units76, e |-> -51]), Val(a3)>>)
Units81 == <<4588, 55407, 15, 19>>
Calljclcod4f_17(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units77, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units81, Val(c), Undefined, Argumentsjclcod4f_16(c.s, ctx), Units77)
Argumentsjclcod4f_18(s, ctx) ==
  LET a1 == GetValueThen(Calljclcod4f_17(s, ctx)) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units82 == <<4588, 55407, 15, 12>>
Calljclcod4f_19(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units79, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units82, Val(c), Undefined, Argumentsjclcod4f_18(c.s, ctx), Units79)
Assignjclcod4f_20(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units69, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), GetValueThen(Calljclcod4f_19(t.s, ctx)))
Statementsjclcod4f_22(s, ctx) ==
  LET q1 == StatementResult(Assignjclcod4f_5(s, ctx), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  LET q2 == StatementResult(Assignjclcod4f_20(q1.s, ctx), Val(q1)) IN IF IsAbrupt(q2) THEN q2 ELSE
  StatementResult(Assignjclcod4f_11(q2.s, ctx), Val(q2))
CodeRecordjclcod4f_2 == [id |-> CodeBasejclcod4f + 2, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 91, 180>>, naming |-> [naming |-> "static", sfi |-> Units72, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_23(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_2, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_24(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units72, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_23(l1.s, ctx, Str(Units72))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Units83 == <<19661, 6553, 13107, 134>>
Argumentsjclcod4f_26(s, ctx) ==
  LET a1 == IdentifierValue(s, ctx.lex, Units75, TRUE, <<>>) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1), Num([k |-> "fin", neg |-> FALSE, i |-> 0, m |-> Units76, e |-> -51]), Num([k |-> "fin", neg |-> FALSE, i |-> 0, m |-> Units83, e |-> -50])>>)
Units84 == <<4588, 55407, 21, 19>>
Calljclcod4f_27(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units77, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units84, Val(c), Undefined, Argumentsjclcod4f_26(c.s, ctx), Units77)
Argumentsjclcod4f_28(s, ctx) ==
  LET a1 == GetValueThen(Calljclcod4f_27(s, ctx)) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units85 == <<4588, 55407, 21, 12>>
Calljclcod4f_29(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units79, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units85, Val(c), Undefined, Argumentsjclcod4f_28(c.s, ctx), Units79)
Assignjclcod4f_30(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units69, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), GetValueThen(Calljclcod4f_29(t.s, ctx)))
Assignjclcod4f_31(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units70, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Ok(t.s, Str(Units75)))
Statementsjclcod4f_32(s, ctx) ==
  LET q1 == StatementResult(Assignjclcod4f_5(s, ctx), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  LET q2 == StatementResult(Assignjclcod4f_30(q1.s, ctx), Val(q1)) IN IF IsAbrupt(q2) THEN q2 ELSE
  StatementResult(Assignjclcod4f_31(q2.s, ctx), Val(q2))
CodeRecordjclcod4f_3 == [id |-> CodeBasejclcod4f + 3, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 181, 275>>, naming |-> [naming |-> "static", sfi |-> Units73, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_33(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_3, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_34(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units73, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_33(l1.s, ctx, Str(Units73))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Unaryjclcod4f_35(s, ctx) ==
  UnaryThen("!", IdentifierValue(s, ctx.lex, Units68, TRUE, <<>>))
Binaryjclcod4f_36(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units69, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE EqualityRightThen(Val(r), "===", IdentifierValue(r.s, ctx.lex, Units70, TRUE, <<>>))
Logicaljclcod4f_37(s, ctx) ==
  LET r == Unaryjclcod4f_35(s, ctx) IN IF IsAbrupt(r) THEN r ELSE IF ToBooleanValue(Val(r)) THEN r ELSE Binaryjclcod4f_36(r.s, ctx)
CodeRecordjclcod4f_4 == [id |-> CodeBasejclcod4f + 4, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 276, 311>>, naming |-> [naming |-> "static", sfi |-> Units74, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_38(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_4, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_39(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units74, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_38(l1.s, ctx, Str(Units74))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Codejclcod4f_1(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  Statementsjclcod4f_12(i.s, i.ctx)
Codejclcod4f_2(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  Statementsjclcod4f_22(i.s, i.ctx)
Codejclcod4f_3(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  Statementsjclcod4f_32(i.s, i.ctx)
Codejclcod4f_4(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  LET e == Logicaljclcod4f_37(i.s, i.ctx) IN IF IsAbrupt(e) THEN e ELSE Abrupt(e.s, Completion("return", Val(e), Empty))
VARIABLE heap
vars == <<heap>>
Step1(a) ==
  LET s == StepStart(a[1])
      converted == [s |-> s, args |-> <<>>]
  IN FaultActionOf(s, <<109, 105, 115, 115, 105, 110, 103, 76, 97, 115, 116>>, converted, {})
missingLast == heap' \in ApplyTo(Step1, <<heap>>)
Step2(a) ==
  LET s == StepStart(a[1])
      converted == [s |-> s, args |-> <<>>]
  IN FaultActionOf(s, <<109, 105, 115, 115, 105, 110, 103, 70, 105, 114, 115, 116>>, converted, {})
missingFirst == heap' \in ApplyTo(Step2, <<heap>>)
Step3(a) ==
  LET s == StepStart(a[1])
      converted == [s |-> s, args |-> <<>>]
  IN FaultActionOf(s, <<99, 111, 109, 112, 108, 101, 116, 101>>, converted, {})
complete == heap' \in ApplyTo(Step3, <<heap>>)
Check4(a) ==
  LET converted == [s |-> StepStart(a[1]), args |-> <<>>]
  IN HoldsOf(converted.s, <<109, 97, 120, 105, 109, 117, 109, 82, 101, 102, 108, 101, 99, 116, 115, 77, 105, 115, 115, 105, 110, 103, 68, 97, 116, 97>>, converted.args)
maximumReflectsMissingData == ApplyTo(Check4, <<heap>>)
InitialSet == ApplyTo(InitialStates, InitialState)
Init == heap \in InitialSet
Next == \/ missingLast
        \/ missingFirst
        \/ complete
Spec == /\ Init
        /\ [][Next]_vars
====