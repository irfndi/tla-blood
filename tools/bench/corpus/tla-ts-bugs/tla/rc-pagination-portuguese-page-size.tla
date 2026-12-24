---- MODULE ProgramCode ----
EXTENDS ESRuntime, ESCanonical
CodeBasejclcod4f == 0
LoopBasejclcod4f == 0
Units9 == StringUnits("page")
Units10 == <<80, 225, 103, 105, 110, 97>>
Units23 == StringUnits("page_size")
Units26 == StringUnits("result")
Declarejclcod4f_1(s, ctx) ==
  LET l1 == Ok(s, LocalReference(2, FALSE, Units26, TRUE)) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, Str(<<>>))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
LoopIdjclcod4f_1 == LoopBasejclcod4f + 1
Units27 == StringUnits("index")
Binaryjclcod4f_2(s, ctx) ==
  LET r == LocalValue(s, 3, Units27) IN IF IsAbrupt(r) THEN r ELSE RelationalRightThen(Val(r), ">", Ok(r.s, Num([k |-> "int", neg |-> FALSE, i |-> 0, m |-> <<>>, e |-> 0])))
Assignjclcod4f_3(s, ctx) ==
  LET t == Ok(s, LocalReference(2, FALSE, Units26, TRUE)) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE LET old == GetValue(t.s, Val(t)) IN IF IsAbrupt(old) THEN old ELSE CompoundThen(Val(t), Val(old), "+", Ok(old.s, Str(<<44>>)))
Ifjclcod4f_4(s, ctx) ==
  LET r == Binaryjclcod4f_2(s, ctx) IN IF IsAbrupt(r) THEN r ELSE IF ToBooleanValue(Val(r)) THEN UpdateEmptyThen(Undefined, Assignjclcod4f_3(r.s, ctx)) ELSE Ok(r.s, Undefined)
Argumentsjclcod4f_5(s, ctx) ==
  LET a1 == LocalValue(s, 3, Units27) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units28 == StringUnits("text")
Units29 == StringUnits("charCodeAt")
Memberjclcod4f_6(s, ctx) ==
  LET r == LocalValue(s, 1, Units28) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units29), TRUE, Empty))
Units30 == <<4588, 55407, 7, 27>>
Units31 == StringUnits("text.charCodeAt")
Calljclcod4f_7(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_6(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units30, Val(c).f, Val(c).this, Argumentsjclcod4f_5(c.s, ctx), Units31)
Argumentsjclcod4f_8(s, ctx) ==
  LET a1 == GetValueThen(Calljclcod4f_7(s, ctx)) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units32 == StringUnits("String")
Units33 == <<4588, 55407, 7, 15>>
Calljclcod4f_9(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units32, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units33, Val(c), Undefined, Argumentsjclcod4f_8(c.s, ctx), Units32)
Assignjclcod4f_15(s, ctx) ==
  LET t == Ok(s, LocalReference(2, FALSE, Units26, TRUE)) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE LET old == GetValue(t.s, Val(t)) IN IF IsAbrupt(old) THEN old ELSE CompoundThen(Val(t), Val(old), "+", GetValueThen(Calljclcod4f_9(old.s, ctx)))
Statementsjclcod4f_16(s, ctx) ==
  LET q1 == StatementResult(Ifjclcod4f_4(s, ctx), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  StatementResult(Assignjclcod4f_15(q1.s, ctx), Val(q1))
Units34 == StringUnits("length")
MemberValuejclcod4f_17(s, ctx, pos) ==
  LET r == LocalValue(s, 1, Units28) IN IF IsAbrupt(r) THEN r ELSE PropertyValue(r.s, Val(r), Str(Units34), pos)
Units35 == <<4588, 55407, 5, 36>>
Binaryjclcod4f_18(s, ctx) ==
  LET r == LocalValue(s, 3, Units27) IN IF IsAbrupt(r) THEN r ELSE RelationalRightThen(Val(r), "<", MemberValuejclcod4f_17(r.s, ctx, Units35))
Updatejclcod4f_19(s, ctx) ==
  UpdateValueThen(TRUE, TRUE, Ok(s, LocalReference(3, FALSE, Units27, TRUE)))
Declarejclcod4f_20(s, ctx) ==
  LET l1 == Ok(s, LocalReference(3, FALSE, Units27, TRUE)) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, Num([k |-> "int", neg |-> FALSE, i |-> 0, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Forjclcod4f_21(s, ctx) ==
  BreakTargetThen(ForDeclarationThen(ctx, [id |-> LoopIdjclcod4f_1, labels |-> {}, lets |-> <<>>], Declarejclcod4f_20([s EXCEPT !.frame[3] = Empty], ctx)))
Statementsjclcod4f_22(s, ctx) ==
  LET q1 == StatementResult(Declarejclcod4f_1(s, ctx), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  LET q2 == StatementResult(Forjclcod4f_21(q1.s, ctx), Val(q1)) IN IF IsAbrupt(q2) THEN q2 ELSE
  StatementResult(ReturnValueThen(LocalValue(q2.s, 2, Units26)), Val(q2))
Bodyjclcod4f_1(s, f, ctx, args) ==
  LET bodyCtx == [ctx EXCEPT !.var = ctx.lex] IN
  Statementsjclcod4f_22(s, bodyCtx)
Units36 == StringUnits("labelCodes")
CodeRecordjclcod4f_1 == [id |-> CodeBasejclcod4f + 1, strict |-> TRUE, kind |-> "normal", length |-> 1, sourceText |-> <<300734575, 1, 211>>, naming |-> [naming |-> "static", sfi |-> Units36, inferred |-> Empty], bare |-> TRUE]
Instantiatejclcod4f_23(s, ctx) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_1, FALSE, ctx.lex, ctx.priv) IN Ok(GiveFunctionPrototype(SetFunctionName(f.s, f.v, Str(Units36), <<>>), "FunctionDeclaration", f.v), f.v)
Units37 == StringUnits("tested")
Units38 == StringUnits("expected")
Units39 == StringUnits("pageSize")
Units40 == StringUnits("pageNumber")
Units41 == StringUnits("portugueseLabel")
Declarejclcod4f_25(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units37, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, False)) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Declarejclcod4f_26(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units26, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, Str(<<>>))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Declarejclcod4f_27(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units38, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, Str(<<>>))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Assignjclcod4f_28(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units37, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Ok(t.s, True))
Units42 == StringUnits("ptPT")
MemberValuejclcod4f_29(s, ctx, pos) ==
  LET r == IdentifierValue(s, ctx.lex, Units42, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE PropertyValue(r.s, Val(r), Str(Units23), pos)
Units43 == <<4588, 55407, 18, 28>>
Argumentsjclcod4f_30(s, ctx) ==
  LET a1 == MemberValuejclcod4f_29(s, ctx, Units43) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units44 == <<4588, 55407, 18, 12>>
Calljclcod4f_31(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units36, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units44, Val(c), Undefined, Argumentsjclcod4f_30(c.s, ctx), Units36)
Assignjclcod4f_32(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units26, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), GetValueThen(Calljclcod4f_31(t.s, ctx)))
Units45 == <<4588, 55407, 19, 14>>
Units46 == <<116, 97, 109, 97, 110, 104, 111, 32, 100, 97, 32, 112, 225, 103, 105, 110, 97>>
Calljclcod4f_33(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units36, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units45, Val(c), Undefined, Ok(c.s, <<Str(Units46)>>), Units36)
Assignjclcod4f_34(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units38, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), GetValueThen(Calljclcod4f_33(t.s, ctx)))
Statementsjclcod4f_35(s, ctx) ==
  LET q1 == StatementResult(Assignjclcod4f_28(s, ctx), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  LET q2 == StatementResult(Assignjclcod4f_32(q1.s, ctx), Val(q1)) IN IF IsAbrupt(q2) THEN q2 ELSE
  StatementResult(Assignjclcod4f_34(q2.s, ctx), Val(q2))
CodeRecordjclcod4f_2 == [id |-> CodeBasejclcod4f + 2, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 212, 322>>, naming |-> [naming |-> "static", sfi |-> Units39, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_36(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_2, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_37(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units39, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_36(l1.s, ctx, Str(Units39))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
MemberValuejclcod4f_39(s, ctx, pos) ==
  LET r == IdentifierValue(s, ctx.lex, Units42, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE PropertyValue(r.s, Val(r), Str(Units9), pos)
Units47 == <<4588, 55407, 24, 28>>
Argumentsjclcod4f_40(s, ctx) ==
  LET a1 == MemberValuejclcod4f_39(s, ctx, Units47) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units48 == <<4588, 55407, 24, 12>>
Calljclcod4f_41(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units36, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units48, Val(c), Undefined, Argumentsjclcod4f_40(c.s, ctx), Units36)
Assignjclcod4f_42(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units26, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), GetValueThen(Calljclcod4f_41(t.s, ctx)))
Units49 == <<4588, 55407, 25, 14>>
Calljclcod4f_43(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units36, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units49, Val(c), Undefined, Ok(c.s, <<Str(Units10)>>), Units36)
Assignjclcod4f_44(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units38, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), GetValueThen(Calljclcod4f_43(t.s, ctx)))
Statementsjclcod4f_45(s, ctx) ==
  LET q1 == StatementResult(Assignjclcod4f_28(s, ctx), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  LET q2 == StatementResult(Assignjclcod4f_42(q1.s, ctx), Val(q1)) IN IF IsAbrupt(q2) THEN q2 ELSE
  StatementResult(Assignjclcod4f_44(q2.s, ctx), Val(q2))
CodeRecordjclcod4f_3 == [id |-> CodeBasejclcod4f + 3, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 323, 417>>, naming |-> [naming |-> "static", sfi |-> Units40, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_46(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_3, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_47(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units40, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_46(l1.s, ctx, Str(Units40))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Unaryjclcod4f_48(s, ctx) ==
  UnaryThen("!", IdentifierValue(s, ctx.lex, Units37, TRUE, <<>>))
Binaryjclcod4f_49(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units26, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE EqualityRightThen(Val(r), "===", IdentifierValue(r.s, ctx.lex, Units38, TRUE, <<>>))
Logicaljclcod4f_50(s, ctx) ==
  LET r == Unaryjclcod4f_48(s, ctx) IN IF IsAbrupt(r) THEN r ELSE IF ToBooleanValue(Val(r)) THEN r ELSE Binaryjclcod4f_49(r.s, ctx)
CodeRecordjclcod4f_4 == [id |-> CodeBasejclcod4f + 4, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 418, 453>>, naming |-> [naming |-> "static", sfi |-> Units41, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_51(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_4, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_52(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units41, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_51(l1.s, ctx, Str(Units41))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Codejclcod4f_1(s, f, ctx, args) ==
  LET r == Bodyjclcod4f_1([s EXCEPT !.frame = <<Arg(args, 1), Empty, Empty>>], f, ctx, args) IN [r EXCEPT !.s.frame = s.frame]
Codejclcod4f_2(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  Statementsjclcod4f_35(i.s, i.ctx)
Codejclcod4f_3(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  Statementsjclcod4f_45(i.s, i.ctx)
Codejclcod4f_4(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  LET e == Logicaljclcod4f_50(i.s, i.ctx) IN IF IsAbrupt(e) THEN e ELSE Abrupt(e.s, Completion("return", Val(e), Empty))
Loopjclcod4f_1(s, ctx, loop, v) ==
  LET r == Binaryjclcod4f_18(s, ctx) IN IF IsAbrupt(r) THEN r ELSE IF ~ToBooleanValue(Val(r)) THEN Ok(r.s, v) ELSE LET b == Statementsjclcod4f_16(r.s, ctx) IN IF IterationEnd(b, loop.labels, v) # Empty THEN IterationEnd(b, loop.labels, v) ELSE LET p == CreatePerIterationEnvironment(b.s, ctx, loop.lets) IN IF IsAbrupt(p) THEN p ELSE ForIncrementThen(Val(p), loop, NextIterationValue(b.c, v), Updatejclcod4f_19(p.s, Val(p)))
VARIABLE heap
vars == <<heap>>
Step1(a) ==
  LET s == StepStart(a[1])
      converted == [s |-> s, args |-> <<>>]
  IN FaultActionOf(s, <<112, 97, 103, 101, 83, 105, 122, 101>>, converted, {}, a, "pageSize throws: ", ", at model.ts:16")
pageSize == heap' \in ApplyTo(Step1, <<heap>>)
Step2(a) ==
  LET s == StepStart(a[1])
      converted == [s |-> s, args |-> <<>>]
  IN FaultActionOf(s, <<112, 97, 103, 101, 78, 117, 109, 98, 101, 114>>, converted, {}, a, "pageNumber throws: ", ", at model.ts:22")
pageNumber == heap' \in ApplyTo(Step2, <<heap>>)
Check3(a) ==
  LET converted == [s |-> StepStart(a[1]), args |-> <<>>]
  IN HoldsOf(converted.s, <<112, 111, 114, 116, 117, 103, 117, 101, 115, 101, 76, 97, 98, 101, 108>>, converted.args)
portugueseLabel == ApplyTo(Check3, <<heap>>)
InitialSet == ApplyTo(InitialStates, InitialState)
Init == heap \in InitialSet
Next == \/ pageSize
        \/ pageNumber
Spec == /\ Init
        /\ [][Next]_vars
====