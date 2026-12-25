---- MODULE ProgramCode ----
EXTENDS ESRuntime, ESCanonical
CodeBasejclcod4f == 0
Units33 == StringUnits("join")
Units5 == StringUnits("slice")
Units11 == StringUnits("length")
Units25 == StringUnits("from")
Units27 == StringUnits("to")
Units3 == StringUnits("IPCIDR")
Units14 == StringUnits("constructor")
Units9 == StringUnits("Date")
Units31 == StringUnits("toArray")
Units1 == StringUnits("HostDate")
Units2 == StringUnits("FixedDate")
Units4 == StringUnits("tested")
Units6 == StringUnits("checkAddressSlice")
Units7 == StringUnits("checkOffsetSlice")
Units8 == StringUnits("slicesFromGivenAddress")
Declarejclcod4f_2(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units1, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), IdentifierValue(l1.s, ctx.lex, Units9, TRUE, <<>>)) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Units10 == StringUnits("values")
MemberValuejclcod4f_3(s, ctx, pos) ==
  LET r == IdentifierValue(s, ctx.lex, Units10, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE PropertyValue(r.s, Val(r), Str(Units11), pos)
Units12 == <<4588, 55407, 6, 18>>
Binaryjclcod4f_4(s, ctx) ==
  LET r == MemberValuejclcod4f_3(s, ctx, Units12) IN IF IsAbrupt(r) THEN r ELSE EqualityRightThen(Val(r), "===", Ok(r.s, Num([k |-> "int", neg |-> FALSE, i |-> 0, m |-> <<>>, e |-> 0])))
Memberjclcod4f_5(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units10, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE MemberKeyThen(Val(r), TRUE, Ok(r.s, Num([k |-> "int", neg |-> FALSE, i |-> 0, m |-> <<>>, e |-> 0])))
Conditionaljclcod4f_6(s, ctx) ==
  LET r == Binaryjclcod4f_4(s, ctx) IN IF IsAbrupt(r) THEN r ELSE IF ToBooleanValue(Val(r)) THEN Ok(r.s, Num([k |-> "int", neg |-> FALSE, i |-> 0, m |-> <<>>, e |-> 0])) ELSE GetValueThen(Memberjclcod4f_5(r.s, ctx))
Argumentsjclcod4f_7(s, ctx) ==
  LET a1 == Conditionaljclcod4f_6(s, ctx) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units13 == <<4588, 55407, 6, 5>>
SuperCalljclcod4f_8(s, ctx) ==
  LET thisEnv == GetThisEnvironment(s, ctx.lex) IN SuperCallAt(Units13, thisEnv, O(s, E(s, thisEnv).fn).proto, E(s, thisEnv).newTarget, Argumentsjclcod4f_7(s, ctx))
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
      s4 == CreateMethodProperty(s3, Val(proto), Str(Units14), F).s IN
  LET els == Ok(s4, <<>>) IN IF IsAbrupt(els) THEN els ELSE
  LET ds == DefineElementsOn(els.s, F, <<>>) IN IF IsAbrupt(ds) THEN ds ELSE
  LET di == DefineElementsOn(ds.s, Val(proto), <<>>) IN IF IsAbrupt(di) THEN di ELSE
  LET sf == SetO(di.s, F, [O(di.s, F) EXCEPT !.slots = [privateMethods |-> PrivateMethodsOf(<<>>, <<>>), fields |-> <<>>, initializers |-> Empty] @@ @]) IN
  LET sm == AddPrivateMethods(sf, F, PrivateMethodsOf(<<>>, <<>>)) IN IF IsAbrupt(sm) THEN sm ELSE
  LET sb == InitializeBinding(sm.s, env.e, Units2, F).s IN
  LET st == StaticElementsEvaluation(sb, F, <<>>) IN IF IsAbrupt(st) THEN st ELSE Ok(st.s, F)
ClassDeclarationjclcod4f_11(s, ctx) ==
  LET r == Classjclcod4f_10(s, ctx, EmptyStr) IN IF IsAbrupt(r) THEN r ELSE LET b == InitializeBinding(r.s, ctx.lex, Units2, Val(r)) IN IF IsAbrupt(b) THEN b ELSE Ok(b.s, Empty)
Declarejclcod4f_20(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units4, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, False)) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Declarejclcod4f_21(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units5, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, Str(<<>>))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Assignjclcod4f_22(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units4, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Ok(t.s, True))
Units26 == StringUnits("1.2.3.5")
Units28 == StringUnits("1.2.3.7")
Objectjclcod4f_23(s, ctx) ==
  LET o == OrdinaryObjectCreate(s, Intrinsic(s, "ObjectPrototype")) IN
  LET p1 == CreateDataThen(Val(o), Str(Units25), Ok(o.s, Str(Units26))) IN IF IsAbrupt(p1) THEN p1 ELSE
  LET p2 == CreateDataThen(Val(o), Str(Units27), Ok(p1.s, Str(Units28))) IN IF IsAbrupt(p2) THEN p2 ELSE
  Ok(p2.s, Val(o))
Argumentsjclcod4f_24(s, ctx) ==
  LET a1 == Objectjclcod4f_23(s, ctx) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units29 == <<4588, 55407, 18, 11>>
Units30 == StringUnits("1.2.3.4/29")
Newjclcod4f_25(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units3, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE NewNamedAt(Units29, Val(r), Ok(r.s, <<Str(Units30)>>), Units3)
Memberjclcod4f_26(s, ctx) ==
  LET r == Newjclcod4f_25(s, ctx) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units31), TRUE, Empty))
Units32 == <<4588, 55407, 18, 36>>
Calljclcod4f_27(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_26(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallArgumentsAt(Units32, Val(c).f, Val(c).this, Argumentsjclcod4f_24(c.s, ctx))
Memberjclcod4f_28(s, ctx) ==
  LET r == GetValueThen(Calljclcod4f_27(s, ctx)) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units33), TRUE, Empty))
Units34 == <<4588, 55407, 18, 80>>
Units35 == StringUnits(",")
Calljclcod4f_29(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_28(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallArgumentsAt(Units34, Val(c).f, Val(c).this, Ok(c.s, <<Str(Units35)>>))
Assignjclcod4f_30(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units5, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), GetValueThen(Calljclcod4f_29(t.s, ctx)))
Statementsjclcod4f_31(s, ctx) ==
  LET q1 == StatementResult(Assignjclcod4f_22(s, ctx), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  StatementResult(Assignjclcod4f_30(q1.s, ctx), Val(q1))
CodeRecordjclcod4f_2 == [id |-> CodeBasejclcod4f + 2, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 127, 242>>, naming |-> [naming |-> "static", sfi |-> Units6, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_32(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_2, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_33(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units6, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_32(l1.s, ctx, Str(Units6))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Objectjclcod4f_35(s, ctx) ==
  LET o == OrdinaryObjectCreate(s, Intrinsic(s, "ObjectPrototype")) IN
  LET p1 == CreateDataThen(Val(o), Str(Units25), Ok(o.s, Num([k |-> "int", neg |-> FALSE, i |-> 5, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(p1) THEN p1 ELSE
  LET p2 == CreateDataThen(Val(o), Str(Units27), Ok(p1.s, Num([k |-> "int", neg |-> FALSE, i |-> 7, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(p2) THEN p2 ELSE
  Ok(p2.s, Val(o))
Argumentsjclcod4f_36(s, ctx) ==
  LET a1 == Objectjclcod4f_35(s, ctx) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units36 == <<4588, 55407, 23, 11>>
Newjclcod4f_37(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units3, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE NewNamedAt(Units36, Val(r), Ok(r.s, <<Str(Units30)>>), Units3)
Memberjclcod4f_38(s, ctx) ==
  LET r == Newjclcod4f_37(s, ctx) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units31), TRUE, Empty))
Units37 == <<4588, 55407, 23, 36>>
Calljclcod4f_39(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_38(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallArgumentsAt(Units37, Val(c).f, Val(c).this, Argumentsjclcod4f_36(c.s, ctx))
Memberjclcod4f_40(s, ctx) ==
  LET r == GetValueThen(Calljclcod4f_39(s, ctx)) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units33), TRUE, Empty))
Units38 == <<4588, 55407, 23, 64>>
Calljclcod4f_41(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_40(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallArgumentsAt(Units38, Val(c).f, Val(c).this, Ok(c.s, <<Str(Units35)>>))
Assignjclcod4f_42(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units5, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), GetValueThen(Calljclcod4f_41(t.s, ctx)))
Statementsjclcod4f_43(s, ctx) ==
  LET q1 == StatementResult(Assignjclcod4f_22(s, ctx), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  StatementResult(Assignjclcod4f_42(q1.s, ctx), Val(q1))
CodeRecordjclcod4f_3 == [id |-> CodeBasejclcod4f + 3, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 243, 342>>, naming |-> [naming |-> "static", sfi |-> Units7, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_44(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_3, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_45(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units7, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_44(l1.s, ctx, Str(Units7))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Unaryjclcod4f_46(s, ctx) ==
  UnaryThen("!", IdentifierValue(s, ctx.lex, Units4, TRUE, <<>>))
Units39 == StringUnits("1.2.3.5,1.2.3.6")
Binaryjclcod4f_47(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units5, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE EqualityRightThen(Val(r), "===", Ok(r.s, Str(Units39)))
Logicaljclcod4f_48(s, ctx) ==
  LET r == Unaryjclcod4f_46(s, ctx) IN IF IsAbrupt(r) THEN r ELSE IF ToBooleanValue(Val(r)) THEN r ELSE Binaryjclcod4f_47(r.s, ctx)
CodeRecordjclcod4f_4 == [id |-> CodeBasejclcod4f + 4, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 343, 386>>, naming |-> [naming |-> "static", sfi |-> Units8, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_49(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_4, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_50(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units8, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_49(l1.s, ctx, Str(Units8))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Codejclcod4f_1(s, f, ctx, args) ==
  LET env == ctx.lex s1 == CreateBindings(s, env, <<Units10>>, TRUE, FALSE) IN
  LET v1 == CreateArrayFromList(s1, IF 1 > Len(args) THEN <<>> ELSE SubSeq(args, 1, Len(args))) IN
  LET w1 == v1 IN IF IsAbrupt(w1) THEN w1 ELSE
  LET b1 == InitializeBoundName(w1.s, [ctx EXCEPT !.lex = env], Units10, Val(w1), env, TRUE) IN IF IsAbrupt(b1) THEN b1 ELSE
  LET varEnv == env s4 == CreateVarBindings(b1.s, env, <<>>, env, FALSE, {}) IN
  LET bodyCtx == [ctx EXCEPT !.lex = varEnv, !.var = varEnv] IN
  Statementsjclcod4f_9(s4, bodyCtx)
Codejclcod4f_2(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  Statementsjclcod4f_31(i.s, i.ctx)
Codejclcod4f_3(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  Statementsjclcod4f_43(i.s, i.ctx)
Codejclcod4f_4(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  LET e == Logicaljclcod4f_48(i.s, i.ctx) IN IF IsAbrupt(e) THEN e ELSE Abrupt(e.s, Completion("return", Val(e), Empty))
VARIABLE heap
vars == <<heap>>
Step1(a) ==
  LET s == StepStart(a[1])
      converted == [s |-> s, args |-> <<>>]
  IN FaultActionOf(s, <<99, 104, 101, 99, 107, 65, 100, 100, 114, 101, 115, 115, 83, 108, 105, 99, 101>>, converted, {})
checkAddressSlice == heap' \in ApplyTo(Step1, <<heap>>)
Step2(a) ==
  LET s == StepStart(a[1])
      converted == [s |-> s, args |-> <<>>]
  IN FaultActionOf(s, <<99, 104, 101, 99, 107, 79, 102, 102, 115, 101, 116, 83, 108, 105, 99, 101>>, converted, {})
checkOffsetSlice == heap' \in ApplyTo(Step2, <<heap>>)
Check3(a) ==
  LET converted == [s |-> StepStart(a[1]), args |-> <<>>]
  IN HoldsOf(converted.s, <<115, 108, 105, 99, 101, 115, 70, 114, 111, 109, 71, 105, 118, 101, 110, 65, 100, 100, 114, 101, 115, 115>>, converted.args)
slicesFromGivenAddress == ApplyTo(Check3, <<heap>>)
InitialSet == ApplyTo(InitialStates, InitialState)
Init == heap \in InitialSet
Next == \/ checkAddressSlice
        \/ checkOffsetSlice
Spec == /\ Init
        /\ [][Next]_vars
====