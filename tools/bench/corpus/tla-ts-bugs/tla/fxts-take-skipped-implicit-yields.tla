---- MODULE ProgramCode ----
EXTENDS ESRuntime, ESCanonical
CodeBasejclcod4f == 728
MemberValuenve86xys_1(s, ctx, pos) ==
  LET r == IdentifierValue(s, ctx.lex, Units1, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE PropertyValue(r.s, Val(r), Str(Units2), pos)
Units67 == StringUnits("value")
Units68 == StringUnits("next")
Objectnve86xys_132(s, ctx) ==
  LET o == OrdinaryObjectCreate(s, Intrinsic(s, "ObjectPrototype")) IN
  LET p1 == CreateDataThen(Val(o), Str(Units66), Ok(o.s, True)) IN IF IsAbrupt(p1) THEN p1 ELSE
  LET p2 == CreateDataThen(Val(o), Str(Units67), IdentifierValue(p1.s, ctx.lex, Units33, TRUE, <<>>)) IN IF IsAbrupt(p2) THEN p2 ELSE
  Ok(p2.s, Val(o))
Units169 == StringUnits("i")
Membernve86xys_422(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units141, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units202), TRUE, Empty))
Units204 == StringUnits("Array.from")
Units210 == StringUnits("length")
Units276 == StringUnits("0")
Units277 == StringUnits("1")
Units296 == StringUnits("take")
Declarenve86xys_688(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units169, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, Num([k |-> "int", neg |-> FALSE, i |-> 0, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Updatenve86xys_691(s, ctx) ==
  UpdateValueThen(TRUE, TRUE, ResolveBinding(s, ctx, Units169, TRUE))
Units890 == StringUnits("result")
Units1518 == StringUnits("2")
Units3063 == StringUnits("tested")
Units3064 == StringUnits("expected")
Units3065 == StringUnits("queueTickets")
Units3066 == StringUnits("arrayTickets")
Units3067 == StringUnits("firstTwoTickets")
Declarejclcod4f_2(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units3063, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, False)) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Declarejclcod4f_3(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units890, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, Str(<<>>))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Declarejclcod4f_4(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units3064, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, Str(<<>>))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Arrayjclcod4f_6(s, ctx) ==
  LET a == ArrayCreate(s, 0, Intrinsic(s, "ArrayPrototype")) IN
  ArrayLiteralThen(Val(a), LET e1 == ArrayElementResult(Val(a), Str(Units276), Ok(a.s, Num([k |-> "int", neg |-> FALSE, i |-> 12, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(e1) THEN e1 ELSE
  LET e2 == ArrayElementResult(Val(a), Str(Units277), Ok(e1.s, Num([k |-> "int", neg |-> FALSE, i |-> 15, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(e2) THEN e2 ELSE
  LET e3 == ArrayElementResult(Val(a), Str(Units1518), Ok(e2.s, Num([k |-> "int", neg |-> FALSE, i |-> 18, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(e3) THEN e3 ELSE
  Ok(e3.s, 3))
Units3068 == StringUnits("ids")
Declarejclcod4f_7(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units3068, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrayjclcod4f_6(l1.s, ctx)) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
MemberValuejclcod4f_9(s, ctx, pos) ==
  LET r == IdentifierValue(s, ctx.lex, Units3068, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE PropertyValue(r.s, Val(r), Str(Units210), pos)
Units3069 == <<4588, 55407, 14, 26>>
Binaryjclcod4f_10(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units169, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE RelationalRightThen(Val(r), "<", MemberValuejclcod4f_9(r.s, ctx, Units3069))
Memberjclcod4f_12(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units3068, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE MemberKeyThen(Val(r), TRUE, Updatenve86xys_691(r.s, ctx))
Objectjclcod4f_13(s, ctx) ==
  LET o == OrdinaryObjectCreate(s, Intrinsic(s, "ObjectPrototype")) IN
  LET p1 == CreateDataThen(Val(o), Str(Units67), GetValueThen(Memberjclcod4f_12(o.s, ctx))) IN IF IsAbrupt(p1) THEN p1 ELSE
  Ok(p1.s, Val(o))
Conditionaljclcod4f_15(s, ctx) ==
  LET r == Binaryjclcod4f_10(s, ctx) IN IF IsAbrupt(r) THEN r ELSE IF ToBooleanValue(Val(r)) THEN Objectjclcod4f_13(r.s, ctx) ELSE Objectnve86xys_132(r.s, ctx)
Statementsjclcod4f_16(s, ctx) ==
  StatementResult(ReturnValueThen(Conditionaljclcod4f_15(s, ctx)), Empty)
CodeRecordjclcod4f_3 == [id |-> CodeBasejclcod4f + 3, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 145, 252>>, naming |-> [naming |-> "static", sfi |-> Units68, inferred |-> Empty], bare |-> FALSE]
Elementjclcod4f_17(s, ctx, home) ==
  LET k == Ok(s, Str(Units68)) IN IF IsAbrupt(k) THEN k ELSE LET f == CodeFunctionCreate(k.s, Intrinsic(k.s, "FunctionPrototype"), CodeRecordjclcod4f_3, FALSE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(MakeMethod(f.s, f.v, home), f.v, Val(k), <<>>), [ElementRecord("method", Val(k)) EXCEPT !.value = f.v])
Objectjclcod4f_18(s, ctx) ==
  LET o == OrdinaryObjectCreate(s, Intrinsic(s, "ObjectPrototype")) IN
  LET p1 == DefineElementOn(Val(o), Elementjclcod4f_17(o.s, ctx, Val(o)), TRUE) IN IF IsAbrupt(p1) THEN p1 ELSE
  Ok(p1.s, Val(o))
Statementsjclcod4f_19(s, ctx) ==
  LET q1 == StatementResult(Declarejclcod4f_7(s, ctx), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  LET q2 == StatementResult(Declarenve86xys_688(q1.s, ctx), Val(q1)) IN IF IsAbrupt(q2) THEN q2 ELSE
  StatementResult(ReturnValueThen(Objectjclcod4f_18(q2.s, ctx)), Val(q2))
CodeRecordjclcod4f_2 == [id |-> CodeBasejclcod4f + 2, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 51, 267>>, naming |-> [naming |-> "runtime", sfi |-> <<>>, inferred |-> Empty], bare |-> FALSE]
Units3070 == <<4588, 55407, 9, 13>>
Elementjclcod4f_20(s, ctx, home) ==
  LET k == ToPropertyKeyThen(MemberValuenve86xys_1(s, ctx, Units3070)) IN IF IsAbrupt(k) THEN k ELSE LET f == CodeFunctionCreate(k.s, Intrinsic(k.s, "FunctionPrototype"), CodeRecordjclcod4f_2, FALSE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(MakeMethod(f.s, f.v, home), f.v, Val(k), <<>>), [ElementRecord("method", Val(k)) EXCEPT !.value = f.v])
Objectjclcod4f_21(s, ctx) ==
  LET o == OrdinaryObjectCreate(s, Intrinsic(s, "ObjectPrototype")) IN
  LET p1 == DefineElementOn(Val(o), Elementjclcod4f_20(o.s, ctx, Val(o)), TRUE) IN IF IsAbrupt(p1) THEN p1 ELSE
  Ok(p1.s, Val(o))
Units3071 == StringUnits("tickets")
Declarejclcod4f_22(s, ctx) ==
  LET l1 == Ok(s, LocalReference(1, TRUE, Units3071, TRUE)) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Objectjclcod4f_21(l1.s, ctx)) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Assignjclcod4f_23(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units3063, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Ok(t.s, True))
Argumentsjclcod4f_24(s, ctx) ==
  LET a2 == LocalValue(s, 1, Units3071) IN IF IsAbrupt(a2) THEN a2 ELSE
  Ok(a2.s, <<Num([k |-> "int", neg |-> FALSE, i |-> 2, m |-> <<>>, e |-> 0]), Val(a2)>>)
Units3072 == <<4588, 55407, 20, 38>>
Calljclcod4f_25(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units296, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units3072, Val(c), Undefined, Argumentsjclcod4f_24(c.s, ctx), Units296)
Argumentsjclcod4f_26(s, ctx) ==
  LET a1 == GetValueThen(Calljclcod4f_25(s, ctx)) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units3073 == <<4588, 55407, 20, 33>>
Calljclcod4f_28(s, ctx) ==
  LET c == CalleeThen(Membernve86xys_422(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units3073, Val(c).f, Val(c).this, Argumentsjclcod4f_26(c.s, ctx), Units204)
Argumentsjclcod4f_29(s, ctx) ==
  LET a1 == GetValueThen(Calljclcod4f_28(s, ctx)) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units3074 == StringUnits("JSON")
Units3075 == StringUnits("stringify")
Memberjclcod4f_30(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units3074, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units3075), TRUE, Empty))
Units3076 == <<4588, 55407, 20, 17>>
Units3077 == StringUnits("JSON.stringify")
Calljclcod4f_31(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_30(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units3076, Val(c).f, Val(c).this, Argumentsjclcod4f_29(c.s, ctx), Units3077)
Assignjclcod4f_32(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units890, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), GetValueThen(Calljclcod4f_31(t.s, ctx)))
Units3078 == StringUnits("[12,15]")
Assignjclcod4f_33(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units3064, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Ok(t.s, Str(Units3078)))
Statementsjclcod4f_34(s, ctx) ==
  LET q1 == StatementResult(Declarejclcod4f_22(s, ctx), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  LET q2 == StatementResult(Assignjclcod4f_23(q1.s, ctx), Val(q1)) IN IF IsAbrupt(q2) THEN q2 ELSE
  LET q3 == StatementResult(Assignjclcod4f_32(q2.s, ctx), Val(q2)) IN IF IsAbrupt(q3) THEN q3 ELSE
  StatementResult(Assignjclcod4f_33(q3.s, ctx), Val(q3))
Bodyjclcod4f_1(s, f, ctx, args) ==
  LET bodyCtx == [ctx EXCEPT !.var = ctx.lex] IN
  Statementsjclcod4f_34(s, bodyCtx)
CodeRecordjclcod4f_1 == [id |-> CodeBasejclcod4f + 1, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 1, 372>>, naming |-> [naming |-> "static", sfi |-> Units3065, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_35(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_1, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_36(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units3065, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_35(l1.s, ctx, Str(Units3065))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Argumentsjclcod4f_39(s, ctx) ==
  LET a2 == Arrayjclcod4f_6(s, ctx) IN IF IsAbrupt(a2) THEN a2 ELSE
  Ok(a2.s, <<Num([k |-> "int", neg |-> FALSE, i |-> 2, m |-> <<>>, e |-> 0]), Val(a2)>>)
Units3079 == <<4588, 55407, 26, 38>>
Calljclcod4f_40(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units296, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units3079, Val(c), Undefined, Argumentsjclcod4f_39(c.s, ctx), Units296)
Argumentsjclcod4f_41(s, ctx) ==
  LET a1 == GetValueThen(Calljclcod4f_40(s, ctx)) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units3080 == <<4588, 55407, 26, 33>>
Calljclcod4f_43(s, ctx) ==
  LET c == CalleeThen(Membernve86xys_422(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units3080, Val(c).f, Val(c).this, Argumentsjclcod4f_41(c.s, ctx), Units204)
Argumentsjclcod4f_44(s, ctx) ==
  LET a1 == GetValueThen(Calljclcod4f_43(s, ctx)) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units3081 == <<4588, 55407, 26, 17>>
Calljclcod4f_46(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_30(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units3081, Val(c).f, Val(c).this, Argumentsjclcod4f_44(c.s, ctx), Units3077)
Assignjclcod4f_47(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units890, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), GetValueThen(Calljclcod4f_46(t.s, ctx)))
Statementsjclcod4f_49(s, ctx) ==
  LET q1 == StatementResult(Assignjclcod4f_23(s, ctx), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  LET q2 == StatementResult(Assignjclcod4f_47(q1.s, ctx), Val(q1)) IN IF IsAbrupt(q2) THEN q2 ELSE
  StatementResult(Assignjclcod4f_33(q2.s, ctx), Val(q2))
CodeRecordjclcod4f_4 == [id |-> CodeBasejclcod4f + 4, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 373, 484>>, naming |-> [naming |-> "static", sfi |-> Units3066, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_50(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_4, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_51(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units3066, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_50(l1.s, ctx, Str(Units3066))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Unaryjclcod4f_52(s, ctx) ==
  UnaryThen("!", IdentifierValue(s, ctx.lex, Units3063, TRUE, <<>>))
Binaryjclcod4f_53(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units890, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE EqualityRightThen(Val(r), "===", IdentifierValue(r.s, ctx.lex, Units3064, TRUE, <<>>))
Logicaljclcod4f_54(s, ctx) ==
  LET r == Unaryjclcod4f_52(s, ctx) IN IF IsAbrupt(r) THEN r ELSE IF ToBooleanValue(Val(r)) THEN r ELSE Binaryjclcod4f_53(r.s, ctx)
CodeRecordjclcod4f_5 == [id |-> CodeBasejclcod4f + 5, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 485, 520>>, naming |-> [naming |-> "static", sfi |-> Units3067, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_55(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_5, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_56(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units3067, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_55(l1.s, ctx, Str(Units3067))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Codejclcod4f_1(s, f, ctx, args) ==
  LET r == Bodyjclcod4f_1([s EXCEPT !.frame = <<Empty>>], f, ctx, args) IN [r EXCEPT !.s.frame = s.frame]
Codejclcod4f_2(s, f, ctx, args) ==
  LET env == ctx.lex s1 == CreateBindings(s, env, <<>>, TRUE, FALSE) IN
  LET varEnv == env s4 == CreateVarBindings(s1, env, <<>>, env, FALSE, {}) IN
  LET bodyCtx == [ctx EXCEPT !.lex = varEnv, !.var = varEnv] IN
  LET s6 == CreateLexicalDeclarations(s4, varEnv, <<[names |-> <<Units3068>>, isConst |-> TRUE], [names |-> <<Units169>>, isConst |-> FALSE]>>, 1) IN
  Statementsjclcod4f_19(s6, bodyCtx)
Codejclcod4f_3(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  Statementsjclcod4f_16(i.s, i.ctx)
Codejclcod4f_4(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  Statementsjclcod4f_49(i.s, i.ctx)
Codejclcod4f_5(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  LET e == Logicaljclcod4f_54(i.s, i.ctx) IN IF IsAbrupt(e) THEN e ELSE Abrupt(e.s, Completion("return", Val(e), Empty))
VARIABLE heap
vars == <<heap>>
Step1(a) ==
  LET s == StepStart(a[1])
      converted == [s |-> s, args |-> <<>>]
  IN FaultActionOf(s, <<113, 117, 101, 117, 101, 84, 105, 99, 107, 101, 116, 115>>, converted, {})
queueTickets == heap' \in ApplyTo(Step1, <<heap>>)
Step2(a) ==
  LET s == StepStart(a[1])
      converted == [s |-> s, args |-> <<>>]
  IN FaultActionOf(s, <<97, 114, 114, 97, 121, 84, 105, 99, 107, 101, 116, 115>>, converted, {})
arrayTickets == heap' \in ApplyTo(Step2, <<heap>>)
Check3(a) ==
  LET converted == [s |-> StepStart(a[1]), args |-> <<>>]
  IN HoldsOf(converted.s, <<102, 105, 114, 115, 116, 84, 119, 111, 84, 105, 99, 107, 101, 116, 115>>, converted.args)
firstTwoTickets == ApplyTo(Check3, <<heap>>)
InitialSet == ApplyTo(InitialStates, InitialState)
Init == heap \in InitialSet
Next == \/ queueTickets
        \/ arrayTickets
Spec == /\ Init
        /\ [][Next]_vars
====