---- MODULE ProgramCode ----
EXTENDS ESRuntime, ESCanonical
CodeBasejclcod4f == 0
Units34 == StringUnits("hour")
Units36 == StringUnits("minute")
Units7 == StringUnits("Date")
Units30 == StringUnits("UTC")
Units33 == StringUnits("utc")
Units9 == StringUnits("length")
Units22 == StringUnits("offset")
Units3 == StringUnits("minutes")
Units31 == StringUnits("parseAbsolute")
Units25 == StringUnits("-")
Units24 == StringUnits("+")
Units12 == StringUnits("constructor")
Units1 == StringUnits("HostDate")
Units2 == StringUnits("FixedDate")
Units4 == StringUnits("expected")
Units5 == StringUnits("convert")
Units6 == StringUnits("appliesWholeOffset")
Declarejclcod4f_2(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units1, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), IdentifierValue(l1.s, ctx.lex, Units7, TRUE, <<>>)) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Units8 == StringUnits("values")
MemberValuejclcod4f_3(s, ctx, pos) ==
  LET r == IdentifierValue(s, ctx.lex, Units8, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE PropertyValue(r.s, Val(r), Str(Units9), pos)
Units10 == <<4588, 55407, 6, 18>>
Binaryjclcod4f_4(s, ctx) ==
  LET r == MemberValuejclcod4f_3(s, ctx, Units10) IN IF IsAbrupt(r) THEN r ELSE EqualityRightThen(Val(r), "===", Ok(r.s, Num([k |-> "int", neg |-> FALSE, i |-> 0, m |-> <<>>, e |-> 0])))
Memberjclcod4f_5(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units8, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE MemberKeyThen(Val(r), TRUE, Ok(r.s, Num([k |-> "int", neg |-> FALSE, i |-> 0, m |-> <<>>, e |-> 0])))
Conditionaljclcod4f_6(s, ctx) ==
  LET r == Binaryjclcod4f_4(s, ctx) IN IF IsAbrupt(r) THEN r ELSE IF ToBooleanValue(Val(r)) THEN Ok(r.s, Num([k |-> "int", neg |-> FALSE, i |-> 0, m |-> <<>>, e |-> 0])) ELSE GetValueThen(Memberjclcod4f_5(r.s, ctx))
Argumentsjclcod4f_7(s, ctx) ==
  LET a1 == Conditionaljclcod4f_6(s, ctx) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units11 == <<4588, 55407, 6, 5>>
SuperCalljclcod4f_8(s, ctx) ==
  LET thisEnv == GetThisEnvironment(s, ctx.lex) IN SuperCallAt(Units11, thisEnv, O(s, E(s, thisEnv).fn).proto, E(s, thisEnv).newTarget, Argumentsjclcod4f_7(s, ctx))
Statementsjclcod4f_9(s, ctx) ==
  StatementResult(GetValueThen(SuperCalljclcod4f_8(s, ctx)), Empty)
CodeRecordjclcod4f_1 == [id |-> CodeBasejclcod4f + 1, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 38, 124>>, naming |-> [naming |-> "static", sfi |-> Units2, inferred |-> Empty], bare |-> FALSE]
Classjclcod4f_10(s, ctx, name) ==
  LET env == NewDeclarativeEnvironment(s, ctx.lex)
      s0 == CreateImmutableBinding(env.s, env.e, Units2, TRUE).s
      priv == NewPrivateEnvironment(s0, ctx.priv, <<>>)
      s1 == priv.s
      cctx == [ctx EXCEPT !.lex = env.e, !.priv = priv.env] IN
  LET h == IdentifierValue(s1, WithLex(ctx, env.e).lex, Units1, TRUE, <<>>) IN IF IsAbrupt(h) THEN h ELSE
  LET parents == ClassParents(h.s, Val(h)) IN IF IsAbrupt(parents) THEN parents ELSE
  LET proto == OrdinaryObjectCreate(parents.s, Val(parents).proto) IN
  LET made == LET m == CodeFunctionCreate(proto.s, Val(parents).ctor, CodeRecordjclcod4f_1, FALSE, cctx.lex, cctx.priv) IN Ok(SetFunctionName(MakeClassConstructor(MakeMethod(m.s, m.v, Val(proto)), m.v), m.v, Str(Units2), <<>>), m.v) IN
  LET F == Val(made)
      s2 == MakeConstructor(made.s, F, FALSE, Val(proto))
      s3 == SetO(s2, F, [O(s2, F) EXCEPT !.slots = [ctorKind |-> "derived", sourceText |-> <<300734575, 1, 126>>] @@ @])
      s4 == CreateMethodProperty(s3, Val(proto), Str(Units12), F).s IN
  LET els == Ok(s4, <<>>) IN IF IsAbrupt(els) THEN els ELSE
  LET ds == DefineElementsOn(els.s, F, <<>>) IN IF IsAbrupt(ds) THEN ds ELSE
  LET di == DefineElementsOn(ds.s, Val(proto), <<>>) IN IF IsAbrupt(di) THEN di ELSE
  LET sf == SetO(di.s, F, [O(di.s, F) EXCEPT !.slots = [privateMethods |-> PrivateMethodsOf(<<>>, <<>>), fields |-> <<>>, initializers |-> Empty] @@ @]) IN
  LET sm == AddPrivateMethods(sf, F, PrivateMethodsOf(<<>>, <<>>)) IN IF IsAbrupt(sm) THEN sm ELSE
  LET sb == InitializeBinding(sm.s, env.e, Units2, F).s IN
  LET st == StaticElementsEvaluation(sb, F, <<>>) IN IF IsAbrupt(st) THEN st ELSE Ok(st.s, F)
ClassDeclarationjclcod4f_11(s, ctx) ==
  LET r == Classjclcod4f_10(s, ctx, EmptyStr) IN IF IsAbrupt(r) THEN r ELSE LET b == InitializeBinding(r.s, ctx.lex, Units2, Val(r)) IN IF IsAbrupt(b) THEN b ELSE Ok(b.s, Empty)
Declarejclcod4f_16(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units3, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, Num([k |-> "int", neg |-> FALSE, i |-> 0, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Declarejclcod4f_17(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units4, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, Num([k |-> "int", neg |-> FALSE, i |-> 0, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Units21 == StringUnits("zeroHour")
Conditionaljclcod4f_18(s, ctx) ==
  LET r == LocalValue(s, 2, Units21) IN IF IsAbrupt(r) THEN r ELSE IF ToBooleanValue(Val(r)) THEN Ok(r.s, Num([k |-> "int", neg |-> FALSE, i |-> 30, m |-> <<>>, e |-> 0])) ELSE Ok(r.s, Num([k |-> "int", neg |-> FALSE, i |-> 210, m |-> <<>>, e |-> 0]))
Declarejclcod4f_19(s, ctx) ==
  LET l1 == Ok(s, LocalReference(3, TRUE, Units22, TRUE)) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Conditionaljclcod4f_18(l1.s, ctx)) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Units23 == StringUnits("east")
Conditionaljclcod4f_20(s, ctx) ==
  LET r == LocalValue(s, 1, Units23) IN IF IsAbrupt(r) THEN r ELSE IF ToBooleanValue(Val(r)) THEN Ok(r.s, Str(Units24)) ELSE Ok(r.s, Str(Units25))
Units26 == StringUnits("00:30")
Units27 == StringUnits("03:30")
Conditionaljclcod4f_21(s, ctx) ==
  LET r == LocalValue(s, 2, Units21) IN IF IsAbrupt(r) THEN r ELSE IF ToBooleanValue(Val(r)) THEN Ok(r.s, Str(Units26)) ELSE Ok(r.s, Str(Units27))
Binaryjclcod4f_22(s, ctx) ==
  LET r == Conditionaljclcod4f_20(s, ctx) IN IF IsAbrupt(r) THEN r ELSE BinaryRightThen(Val(r), "+", Conditionaljclcod4f_21(r.s, ctx))
Units28 == StringUnits("text")
Declarejclcod4f_23(s, ctx) ==
  LET l1 == Ok(s, LocalReference(4, TRUE, Units28, TRUE)) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Binaryjclcod4f_22(l1.s, ctx)) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Units29 == StringUnits("2024-01-01T12:00:00")
Binaryjclcod4f_24(s, ctx) ==
  LET r == Ok(s, Str(Units29)) IN IF IsAbrupt(r) THEN r ELSE BinaryRightThen(Val(r), "+", LocalValue(r.s, 4, Units28))
Argumentsjclcod4f_25(s, ctx) ==
  LET a1 == Binaryjclcod4f_24(s, ctx) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1), Str(Units30)>>)
Units32 == <<4588, 55407, 17, 15>>
Calljclcod4f_26(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units31, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units32, Val(c), Undefined, Argumentsjclcod4f_25(c.s, ctx), Units31)
Declarejclcod4f_27(s, ctx) ==
  LET l1 == Ok(s, LocalReference(5, TRUE, Units33, TRUE)) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), GetValueThen(Calljclcod4f_26(l1.s, ctx))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
MemberValuejclcod4f_28(s, ctx, pos) ==
  LET r == LocalValue(s, 5, Units33) IN IF IsAbrupt(r) THEN r ELSE PropertyValue(r.s, Val(r), Str(Units34), pos)
Units35 == <<4588, 55407, 18, 17>>
Binaryjclcod4f_29(s, ctx) ==
  LET r == MemberValuejclcod4f_28(s, ctx, Units35) IN IF IsAbrupt(r) THEN r ELSE BinaryRightThen(Val(r), "*", Ok(r.s, Num([k |-> "int", neg |-> FALSE, i |-> 60, m |-> <<>>, e |-> 0])))
MemberValuejclcod4f_30(s, ctx, pos) ==
  LET r == LocalValue(s, 5, Units33) IN IF IsAbrupt(r) THEN r ELSE PropertyValue(r.s, Val(r), Str(Units36), pos)
Units37 == <<4588, 55407, 18, 33>>
Binaryjclcod4f_31(s, ctx) ==
  LET r == Binaryjclcod4f_29(s, ctx) IN IF IsAbrupt(r) THEN r ELSE BinaryRightThen(Val(r), "+", MemberValuejclcod4f_30(r.s, ctx, Units37))
Assignjclcod4f_32(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units3, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Binaryjclcod4f_31(t.s, ctx))
Binaryjclcod4f_33(s, ctx) ==
  LET r == Ok(s, Num([k |-> "int", neg |-> FALSE, i |-> 12, m |-> <<>>, e |-> 0])) IN IF IsAbrupt(r) THEN r ELSE BinaryRightThen(Val(r), "*", Ok(r.s, Num([k |-> "int", neg |-> FALSE, i |-> 60, m |-> <<>>, e |-> 0])))
Unaryjclcod4f_34(s, ctx) ==
  UnaryThen("-", LocalValue(s, 3, Units22))
Conditionaljclcod4f_35(s, ctx) ==
  LET r == LocalValue(s, 1, Units23) IN IF IsAbrupt(r) THEN r ELSE IF ToBooleanValue(Val(r)) THEN Unaryjclcod4f_34(r.s, ctx) ELSE LocalValue(r.s, 3, Units22)
Binaryjclcod4f_36(s, ctx) ==
  LET r == Binaryjclcod4f_33(s, ctx) IN IF IsAbrupt(r) THEN r ELSE BinaryRightThen(Val(r), "+", Conditionaljclcod4f_35(r.s, ctx))
Assignjclcod4f_37(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units4, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Binaryjclcod4f_36(t.s, ctx))
Statementsjclcod4f_38(s, ctx) ==
  LET q1 == StatementResult(Declarejclcod4f_19(s, ctx), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  LET q2 == StatementResult(Declarejclcod4f_23(q1.s, ctx), Val(q1)) IN IF IsAbrupt(q2) THEN q2 ELSE
  LET q3 == StatementResult(Declarejclcod4f_27(q2.s, ctx), Val(q2)) IN IF IsAbrupt(q3) THEN q3 ELSE
  LET q4 == StatementResult(Assignjclcod4f_32(q3.s, ctx), Val(q3)) IN IF IsAbrupt(q4) THEN q4 ELSE
  StatementResult(Assignjclcod4f_37(q4.s, ctx), Val(q4))
Bodyjclcod4f_2(s, f, ctx, args) ==
  LET bodyCtx == [ctx EXCEPT !.var = ctx.lex] IN
  Statementsjclcod4f_38(s, bodyCtx)
CodeRecordjclcod4f_2 == [id |-> CodeBasejclcod4f + 2, strict |-> TRUE, kind |-> "normal", length |-> 2, sourceText |-> <<300734575, 127, 429>>, naming |-> [naming |-> "static", sfi |-> Units5, inferred |-> Empty], bare |-> TRUE]
Arrowjclcod4f_39(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_2, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_40(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units5, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_39(l1.s, ctx, Str(Units5))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Binaryjclcod4f_41(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units3, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE EqualityRightThen(Val(r), "===", IdentifierValue(r.s, ctx.lex, Units4, TRUE, <<>>))
CodeRecordjclcod4f_3 == [id |-> CodeBasejclcod4f + 3, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 430, 455>>, naming |-> [naming |-> "static", sfi |-> Units6, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_42(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_3, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_43(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units6, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_42(l1.s, ctx, Str(Units6))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Codejclcod4f_1(s, f, ctx, args) ==
  LET env == ctx.lex s1 == CreateBindings(s, env, <<Units8>>, TRUE, FALSE) IN
  LET v1 == CreateArrayFromList(s1, IF 1 > Len(args) THEN <<>> ELSE SubSeq(args, 1, Len(args))) IN
  LET w1 == v1 IN IF IsAbrupt(w1) THEN w1 ELSE
  LET b1 == InitializeBoundName(w1.s, [ctx EXCEPT !.lex = env], Units8, Val(w1), env, TRUE) IN IF IsAbrupt(b1) THEN b1 ELSE
  LET varEnv == env s4 == CreateVarBindings(b1.s, env, <<>>, env, FALSE, {}) IN
  LET bodyCtx == [ctx EXCEPT !.lex = varEnv, !.var = varEnv] IN
  Statementsjclcod4f_9(s4, bodyCtx)
Codejclcod4f_2(s, f, ctx, args) ==
  LET r == Bodyjclcod4f_2([s EXCEPT !.frame = <<Arg(args, 1), Arg(args, 2), Empty, Empty, Empty>>], f, ctx, args) IN [r EXCEPT !.s.frame = s.frame]
Codejclcod4f_3(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  LET e == Binaryjclcod4f_41(i.s, i.ctx) IN IF IsAbrupt(e) THEN e ELSE Abrupt(e.s, Completion("return", Val(e), Empty))
VARIABLE heap
vars == <<heap>>
Step2(a) ==
  LET s == StepStart(a[1])
      converted == LET e1 == Convert1(s, a[2])
            e2 == Convert1(e1.s, a[3])
        IN [s |-> e2.s, args |-> <<e1.v, e2.v>>]
  IN FaultActionOf(s, <<99, 111, 110, 118, 101, 114, 116>>, converted, {})
convert(east, zeroHour) == heap' \in ApplyTo(Step2, <<heap, east, zeroHour>>)
Check3(a) ==
  LET converted == [s |-> StepStart(a[1]), args |-> <<>>]
  IN HoldsOf(converted.s, <<97, 112, 112, 108, 105, 101, 115, 87, 104, 111, 108, 101, 79, 102, 102, 115, 101, 116>>, converted.args)
appliesWholeOffset == ApplyTo(Check3, <<heap>>)
InitialSet == ApplyTo(InitialStates, InitialState)
Init == heap \in InitialSet
Next == \E east \in BOOLEAN, zeroHour \in BOOLEAN : convert(east, zeroHour)
Spec == /\ Init
        /\ [][Next]_vars
====