---- MODULE ProgramCode ----
EXTENDS ESRuntime, ESCanonical
CodeBasejclcod4f == 15
Units38 == StringUnits("format")
Units40 == StringUnits("bytes")
Units62 == StringUnits("thousandsSeparator")
Units66 == StringUnits("decimalPlaces")
Units73 == StringUnits("unit")
Units137 == StringUnits("B")
Units217 == StringUnits("expected")
Units218 == StringUnits("text")
Units219 == StringUnits("checkSeparator")
Units220 == StringUnits("checkWholeNumber")
Units221 == StringUnits("separatorSkipsDecimals")
Declarejclcod4f_2(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units217, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, Str(<<>>))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Declarejclcod4f_3(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units218, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, Str(<<>>))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Units222 == StringUnits("1,234.5678B")
Assignjclcod4f_4(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units217, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Ok(t.s, Str(Units222)))
Units223 == StringUnits(",")
Objectjclcod4f_5(s, ctx) ==
  LET o == OrdinaryObjectCreate(s, Intrinsic(s, "ObjectPrototype")) IN
  LET p1 == CreateDataThen(Val(o), Str(Units73), Ok(o.s, Str(Units137))) IN IF IsAbrupt(p1) THEN p1 ELSE
  LET p2 == CreateDataThen(Val(o), Str(Units66), Ok(p1.s, Num([k |-> "int", neg |-> FALSE, i |-> 4, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(p2) THEN p2 ELSE
  LET p3 == CreateDataThen(Val(o), Str(Units62), Ok(p2.s, Str(Units223))) IN IF IsAbrupt(p3) THEN p3 ELSE
  Ok(p3.s, Val(o))
Units224 == <<31405, 23225, 10517, 154>>
Argumentsjclcod4f_6(s, ctx) ==
  LET a2 == Objectjclcod4f_5(s, ctx) IN IF IsAbrupt(a2) THEN a2 ELSE
  Ok(a2.s, <<Num([k |-> "fin", neg |-> FALSE, i |-> 0, m |-> Units224, e |-> -42]), Val(a2)>>)
Memberjclcod4f_7(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units40, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units38), TRUE, Empty))
Units225 == <<4588, 55407, 8, 16>>
Units226 == StringUnits("bytes.format")
Calljclcod4f_8(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_7(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units225, Val(c).f, Val(c).this, Argumentsjclcod4f_6(c.s, ctx), Units226)
Assignjclcod4f_9(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units218, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), GetValueThen(Calljclcod4f_8(t.s, ctx)))
Statementsjclcod4f_10(s, ctx) ==
  LET q1 == StatementResult(Assignjclcod4f_4(s, ctx), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  StatementResult(Assignjclcod4f_9(q1.s, ctx), Val(q1))
CodeRecordjclcod4f_1 == [id |-> CodeBasejclcod4f + 1, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 1, 129>>, naming |-> [naming |-> "static", sfi |-> Units219, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_11(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_1, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_12(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units219, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_11(l1.s, ctx, Str(Units219))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Units227 == StringUnits("1,234,567B")
Assignjclcod4f_13(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units217, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Ok(t.s, Str(Units227)))
Objectjclcod4f_14(s, ctx) ==
  LET o == OrdinaryObjectCreate(s, Intrinsic(s, "ObjectPrototype")) IN
  LET p1 == CreateDataThen(Val(o), Str(Units73), Ok(o.s, Str(Units137))) IN IF IsAbrupt(p1) THEN p1 ELSE
  LET p2 == CreateDataThen(Val(o), Str(Units62), Ok(p1.s, Str(Units223))) IN IF IsAbrupt(p2) THEN p2 ELSE
  Ok(p2.s, Val(o))
Argumentsjclcod4f_15(s, ctx) ==
  LET a2 == Objectjclcod4f_14(s, ctx) IN IF IsAbrupt(a2) THEN a2 ELSE
  Ok(a2.s, <<Num([k |-> "int", neg |-> FALSE, i |-> 1234567, m |-> <<>>, e |-> 0]), Val(a2)>>)
Units228 == <<4588, 55407, 13, 16>>
Calljclcod4f_17(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_7(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units228, Val(c).f, Val(c).this, Argumentsjclcod4f_15(c.s, ctx), Units226)
Assignjclcod4f_18(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units218, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), GetValueThen(Calljclcod4f_17(t.s, ctx)))
Statementsjclcod4f_19(s, ctx) ==
  LET q1 == StatementResult(Assignjclcod4f_13(s, ctx), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  StatementResult(Assignjclcod4f_18(q1.s, ctx), Val(q1))
CodeRecordjclcod4f_2 == [id |-> CodeBasejclcod4f + 2, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 130, 237>>, naming |-> [naming |-> "static", sfi |-> Units220, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_20(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_2, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_21(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units220, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_20(l1.s, ctx, Str(Units220))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Binaryjclcod4f_22(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units218, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE EqualityRightThen(Val(r), "===", IdentifierValue(r.s, ctx.lex, Units217, TRUE, <<>>))
CodeRecordjclcod4f_3 == [id |-> CodeBasejclcod4f + 3, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 238, 260>>, naming |-> [naming |-> "static", sfi |-> Units221, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_23(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_3, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_24(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units221, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_23(l1.s, ctx, Str(Units221))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Codejclcod4f_1(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  Statementsjclcod4f_10(i.s, i.ctx)
Codejclcod4f_2(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  Statementsjclcod4f_19(i.s, i.ctx)
Codejclcod4f_3(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  LET e == Binaryjclcod4f_22(i.s, i.ctx) IN IF IsAbrupt(e) THEN e ELSE Abrupt(e.s, Completion("return", Val(e), Empty))
VARIABLE heap
vars == <<heap>>
Step1(a) ==
  LET s == StepStart(a[1])
      converted == [s |-> s, args |-> <<>>]
  IN FaultActionOf(s, <<99, 104, 101, 99, 107, 83, 101, 112, 97, 114, 97, 116, 111, 114>>, converted, {}, a, "checkSeparator throws: ", ", at model.ts:6")
checkSeparator == heap' \in ApplyTo(Step1, <<heap>>)
Step2(a) ==
  LET s == StepStart(a[1])
      converted == [s |-> s, args |-> <<>>]
  IN FaultActionOf(s, <<99, 104, 101, 99, 107, 87, 104, 111, 108, 101, 78, 117, 109, 98, 101, 114>>, converted, {}, a, "checkWholeNumber throws: ", ", at model.ts:11")
checkWholeNumber == heap' \in ApplyTo(Step2, <<heap>>)
Check3(a) ==
  LET converted == [s |-> StepStart(a[1]), args |-> <<>>]
  IN HoldsOf(converted.s, <<115, 101, 112, 97, 114, 97, 116, 111, 114, 83, 107, 105, 112, 115, 68, 101, 99, 105, 109, 97, 108, 115>>, converted.args)
separatorSkipsDecimals == ApplyTo(Check3, <<heap>>)
InitialSet == ApplyTo(InitialStates, InitialState)
Init == heap \in InitialSet
Next == \/ checkSeparator
        \/ checkWholeNumber
Spec == /\ Init
        /\ [][Next]_vars
====