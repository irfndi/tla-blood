---- MODULE ProgramCode ----
EXTENDS ESRuntime, ESCanonical
CodeBasejclcod4f == 136
MemberValuenve86xys_26(s, ctx, pos) ==
  LET r == IdentifierValue(s, ctx.lex, Units22, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE PropertyValue(r.s, Val(r), Str(<<80, 73>>), pos)
Units60 == StringUnits("angle")
Units83 == StringUnits("3")
Units164 == StringUnits("setValue")
Units175 == StringUnits("a")
Units180 == StringUnits("b")
Units357 == StringUnits("obbSeparation")
Units372 == StringUnits("Bounds")
Units373 == StringUnits("OBBBounds")
Units383 == StringUnits("prototype")
Units659 == StringUnits("getRotatedCorners")
Units786 == StringUnits("constructor")
Units1292 == StringUnits("LabelBounds")
Units1293 == StringUnits("tested")
Units1294 == StringUnits("result")
Units1295 == StringUnits("expected")
Units1296 == StringUnits("turnSquare")
Units1297 == StringUnits("keepSquare")
Units1298 == StringUnits("sameGap")
Units1299 == StringUnits("<instance_members_initializer>")
CodeRecordjclcod4f_1 == [id |-> CodeBasejclcod4f + 1, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 60, 69>>, naming |-> [naming |-> "instanceInit", sfi |-> Units1299, inferred |-> Empty], bare |-> FALSE]
Fieldjclcod4f_2(s, ctx, home) ==
  LET k == Ok(s, Str(Units60)) IN IF IsAbrupt(k) THEN k ELSE LET f == CodeFunctionCreate(k.s, Intrinsic(k.s, "FunctionPrototype"), CodeRecordjclcod4f_1, FALSE, ctx.lex, ctx.priv) s1 == MakeMethod(f.s, f.v, home) IN Ok(SetO(s1, f.v, [O(s1, f.v) EXCEPT !.slots.initializerName = Val(k)]), [ElementRecord("field", Val(k)) EXCEPT !.init = f.v])
MemberValuejclcod4f_3(s, ctx, pos) ==
  LET r == IdentifierValue(s, ctx.lex, Units373, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE PropertyValue(r.s, Val(r), Str(Units383), pos)
Units1300 == <<4588, 55407, 5, 33>>
MemberValuejclcod4f_4(s, ctx, pos) ==
  LET r == MemberValuejclcod4f_3(s, ctx, Units1300) IN IF IsAbrupt(r) THEN r ELSE PropertyValue(r.s, Val(r), Str(Units659), pos)
CodeRecordjclcod4f_2 == [id |-> CodeBasejclcod4f + 2, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 73, 130>>, naming |-> [naming |-> "instanceInit", sfi |-> Units1299, inferred |-> Empty], bare |-> FALSE]
Fieldjclcod4f_5(s, ctx, home) ==
  LET k == Ok(s, Str(Units659)) IN IF IsAbrupt(k) THEN k ELSE LET f == CodeFunctionCreate(k.s, Intrinsic(k.s, "FunctionPrototype"), CodeRecordjclcod4f_2, FALSE, ctx.lex, ctx.priv) s1 == MakeMethod(f.s, f.v, home) IN Ok(SetO(s1, f.v, [O(s1, f.v) EXCEPT !.slots.initializerName = Val(k)]), [ElementRecord("field", Val(k)) EXCEPT !.init = f.v])
Units1301 == <<4588, 55407, 3, 1>>
Classjclcod4f_6(s, ctx, name) ==
  LET env == NewDeclarativeEnvironment(s, ctx.lex)
      s0 == CreateImmutableBinding(env.s, env.e, Units1292, TRUE).s
      priv == NewPrivateEnvironment(s0, ctx.priv, <<>>)
      s1 == priv.s
      cctx == [ctx EXCEPT !.lex = env.e, !.priv = priv.env] IN
  LET h == IdentifierValue(s1, WithLex(ctx, env.e).lex, Units372, TRUE, <<>>) IN IF IsAbrupt(h) THEN h ELSE
  LET parents == ClassParents(h.s, Val(h)) IN IF IsAbrupt(parents) THEN parents ELSE
  LET proto == OrdinaryObjectCreate(parents.s, Val(parents).proto) IN
  LET made == LET a == Alloc(proto.s, BuiltinObject(Val(parents).ctor, <<"Class", "default">>, 0, FunctionNameUnits(proto.s, Str(Units1292)), TRUE, Units1301, proto.s.realmId)) IN Ok(a.s, a.v) IN
  LET F == Val(made)
      s2 == MakeConstructor(made.s, F, FALSE, Val(proto))
      s3 == SetO(s2, F, [O(s2, F) EXCEPT !.slots = [ctorKind |-> "derived", sourceText |-> <<300734575, 1, 132>>] @@ @])
      s4 == CreateMethodProperty(s3, Val(proto), Str(Units786), F).s IN
  LET els == LET c1 == Fieldjclcod4f_2(s4, cctx, Val(proto)) IN IF IsAbrupt(c1) THEN c1 ELSE
  LET c2 == Fieldjclcod4f_5(c1.s, cctx, Val(proto)) IN IF IsAbrupt(c2) THEN c2 ELSE
  Ok(c2.s, <<Val(c1), Val(c2)>>) IN IF IsAbrupt(els) THEN els ELSE
  LET ds == DefineElementsOn(els.s, F, <<>>) IN IF IsAbrupt(ds) THEN ds ELSE
  LET di == DefineElementsOn(ds.s, Val(proto), <<>>) IN IF IsAbrupt(di) THEN di ELSE
  LET sf == SetO(di.s, F, [O(di.s, F) EXCEPT !.slots = [privateMethods |-> PrivateMethodsOf(<<>>, <<>>), fields |-> <<Val(els)[1], Val(els)[2]>>, initializers |-> Empty] @@ @]) IN
  LET sm == AddPrivateMethods(sf, F, PrivateMethodsOf(<<>>, <<>>)) IN IF IsAbrupt(sm) THEN sm ELSE
  LET sb == InitializeBinding(sm.s, env.e, Units1292, F).s IN
  LET st == StaticElementsEvaluation(sb, F, <<>>) IN IF IsAbrupt(st) THEN st ELSE Ok(st.s, F)
ClassDeclarationjclcod4f_7(s, ctx) ==
  LET r == Classjclcod4f_6(s, ctx, EmptyStr) IN IF IsAbrupt(r) THEN r ELSE LET b == InitializeBinding(r.s, ctx.lex, Units1292, Val(r)) IN IF IsAbrupt(b) THEN b ELSE Ok(b.s, Empty)
Declarejclcod4f_8(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units1293, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, False)) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Declarejclcod4f_9(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units1294, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, Str(<<>>))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Declarejclcod4f_10(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units1295, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, Str(<<>>))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Assignjclcod4f_11(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units1293, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Ok(t.s, True))
Units1302 == <<4588, 55407, 14, 13>>
Newjclcod4f_12(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units1292, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE NewNamedAt(Units1302, Val(r), Ok(r.s, <<>>), Units1292)
Declarejclcod4f_13(s, ctx) ==
  LET l1 == Ok(s, LocalReference(1, TRUE, Units175, TRUE)) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Newjclcod4f_12(l1.s, ctx)) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Unaryjclcod4f_14(s, ctx) ==
  UnaryThen("-", Ok(s, Num([k |-> "int", neg |-> FALSE, i |-> 1, m |-> <<>>, e |-> 0])))
Argumentsjclcod4f_16(s, ctx) ==
  LET a1 == Unaryjclcod4f_14(s, ctx) IN IF IsAbrupt(a1) THEN a1 ELSE
  LET a2 == Unaryjclcod4f_14(a1.s, ctx) IN IF IsAbrupt(a2) THEN a2 ELSE
  Ok(a2.s, <<Val(a1), Val(a2), Num([k |-> "int", neg |-> FALSE, i |-> 1, m |-> <<>>, e |-> 0]), Num([k |-> "int", neg |-> FALSE, i |-> 1, m |-> <<>>, e |-> 0])>>)
Memberjclcod4f_17(s, ctx) ==
  LET r == LocalValue(s, 1, Units175) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units164), TRUE, Empty))
Units1303 == <<4588, 55407, 15, 5>>
Units1304 == StringUnits("a.setValue")
Calljclcod4f_18(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_17(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units1303, Val(c).f, Val(c).this, Argumentsjclcod4f_16(c.s, ctx), Units1304)
Units1305 == <<4588, 55407, 16, 13>>
Newjclcod4f_19(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units1292, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE NewNamedAt(Units1305, Val(r), Ok(r.s, <<>>), Units1292)
Declarejclcod4f_20(s, ctx) ==
  LET l1 == Ok(s, LocalReference(2, TRUE, Units180, TRUE)) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Newjclcod4f_19(l1.s, ctx)) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Unaryjclcod4f_21(s, ctx) ==
  UnaryThen("-", Ok(s, Num([k |-> "int", neg |-> FALSE, i |-> 6, m |-> <<>>, e |-> 0])))
Unaryjclcod4f_22(s, ctx) ==
  UnaryThen("-", Ok(s, Num([k |-> "int", neg |-> FALSE, i |-> 4, m |-> <<>>, e |-> 0])))
Argumentsjclcod4f_23(s, ctx) ==
  LET a2 == Unaryjclcod4f_21(s, ctx) IN IF IsAbrupt(a2) THEN a2 ELSE
  LET a4 == Unaryjclcod4f_22(a2.s, ctx) IN IF IsAbrupt(a4) THEN a4 ELSE
  Ok(a4.s, <<Num([k |-> "int", neg |-> FALSE, i |-> 4, m |-> <<>>, e |-> 0]), Val(a2), Num([k |-> "int", neg |-> FALSE, i |-> 6, m |-> <<>>, e |-> 0]), Val(a4)>>)
Memberjclcod4f_24(s, ctx) ==
  LET r == LocalValue(s, 2, Units180) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units164), TRUE, Empty))
Units1306 == <<4588, 55407, 17, 5>>
Units1307 == StringUnits("b.setValue")
Calljclcod4f_25(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_24(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units1306, Val(c).f, Val(c).this, Argumentsjclcod4f_23(c.s, ctx), Units1307)
Memberjclcod4f_26(s, ctx) ==
  LET r == LocalValue(s, 2, Units180) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units60), TRUE, Empty))
Units1308 == <<4588, 55407, 18, 18>>
Binaryjclcod4f_28(s, ctx) ==
  LET r == MemberValuenve86xys_26(s, ctx, Units1308) IN IF IsAbrupt(r) THEN r ELSE BinaryRightThen(Val(r), "/", Ok(r.s, Num([k |-> "int", neg |-> FALSE, i |-> 2, m |-> <<>>, e |-> 0])))
Assignjclcod4f_29(s, ctx) ==
  LET t == Memberjclcod4f_26(s, ctx) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Binaryjclcod4f_28(t.s, ctx))
Argumentsjclcod4f_30(s, ctx) ==
  LET a1 == LocalValue(s, 1, Units175) IN IF IsAbrupt(a1) THEN a1 ELSE
  LET a2 == LocalValue(a1.s, 2, Units180) IN IF IsAbrupt(a2) THEN a2 ELSE
  Ok(a2.s, <<Val(a1), Val(a2)>>)
Units1309 == <<4588, 55407, 19, 19>>
Calljclcod4f_31(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units357, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units1309, Val(c), Undefined, Argumentsjclcod4f_30(c.s, ctx), Units357)
Argumentsjclcod4f_32(s, ctx) ==
  LET a1 == GetValueThen(Calljclcod4f_31(s, ctx)) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units1310 == StringUnits("String")
Units1311 == <<4588, 55407, 19, 12>>
Calljclcod4f_33(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units1310, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units1311, Val(c), Undefined, Argumentsjclcod4f_32(c.s, ctx), Units1310)
Assignjclcod4f_34(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units1294, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), GetValueThen(Calljclcod4f_33(t.s, ctx)))
Assignjclcod4f_35(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units1295, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Ok(t.s, Str(Units83)))
Statementsjclcod4f_36(s, ctx) ==
  LET q1 == StatementResult(Assignjclcod4f_11(s, ctx), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  LET q2 == StatementResult(Declarejclcod4f_13(q1.s, ctx), Val(q1)) IN IF IsAbrupt(q2) THEN q2 ELSE
  LET q3 == StatementResult(GetValueThen(Calljclcod4f_18(q2.s, ctx)), Val(q2)) IN IF IsAbrupt(q3) THEN q3 ELSE
  LET q4 == StatementResult(Declarejclcod4f_20(q3.s, ctx), Val(q3)) IN IF IsAbrupt(q4) THEN q4 ELSE
  LET q5 == StatementResult(GetValueThen(Calljclcod4f_25(q4.s, ctx)), Val(q4)) IN IF IsAbrupt(q5) THEN q5 ELSE
  LET q6 == StatementResult(Assignjclcod4f_29(q5.s, ctx), Val(q5)) IN IF IsAbrupt(q6) THEN q6 ELSE
  LET q7 == StatementResult(Assignjclcod4f_34(q6.s, ctx), Val(q6)) IN IF IsAbrupt(q7) THEN q7 ELSE
  StatementResult(Assignjclcod4f_35(q7.s, ctx), Val(q7))
Bodyjclcod4f_3(s, f, ctx, args) ==
  LET bodyCtx == [ctx EXCEPT !.var = ctx.lex] IN
  Statementsjclcod4f_36(s, bodyCtx)
CodeRecordjclcod4f_3 == [id |-> CodeBasejclcod4f + 3, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 133, 359>>, naming |-> [naming |-> "static", sfi |-> Units1296, inferred |-> Empty], bare |-> TRUE]
Arrowjclcod4f_37(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_3, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_38(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units1296, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_37(l1.s, ctx, Str(Units1296))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Units1312 == <<4588, 55407, 25, 13>>
Newjclcod4f_40(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units1292, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE NewNamedAt(Units1312, Val(r), Ok(r.s, <<>>), Units1292)
Declarejclcod4f_41(s, ctx) ==
  LET l1 == Ok(s, LocalReference(1, TRUE, Units175, TRUE)) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Newjclcod4f_40(l1.s, ctx)) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Units1313 == <<4588, 55407, 26, 5>>
Calljclcod4f_46(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_17(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units1313, Val(c).f, Val(c).this, Argumentsjclcod4f_16(c.s, ctx), Units1304)
Units1314 == <<4588, 55407, 27, 13>>
Newjclcod4f_47(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units1292, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE NewNamedAt(Units1314, Val(r), Ok(r.s, <<>>), Units1292)
Declarejclcod4f_48(s, ctx) ==
  LET l1 == Ok(s, LocalReference(2, TRUE, Units180, TRUE)) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Newjclcod4f_47(l1.s, ctx)) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Units1315 == <<4588, 55407, 28, 5>>
Calljclcod4f_53(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_24(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units1315, Val(c).f, Val(c).this, Argumentsjclcod4f_23(c.s, ctx), Units1307)
Assignjclcod4f_55(s, ctx) ==
  LET t == Memberjclcod4f_26(s, ctx) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Ok(t.s, Num([k |-> "int", neg |-> FALSE, i |-> 0, m |-> <<>>, e |-> 0])))
Units1316 == <<4588, 55407, 30, 19>>
Calljclcod4f_57(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units357, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units1316, Val(c), Undefined, Argumentsjclcod4f_30(c.s, ctx), Units357)
Argumentsjclcod4f_58(s, ctx) ==
  LET a1 == GetValueThen(Calljclcod4f_57(s, ctx)) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units1317 == <<4588, 55407, 30, 12>>
Calljclcod4f_59(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units1310, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units1317, Val(c), Undefined, Argumentsjclcod4f_58(c.s, ctx), Units1310)
Assignjclcod4f_60(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units1294, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), GetValueThen(Calljclcod4f_59(t.s, ctx)))
Statementsjclcod4f_62(s, ctx) ==
  LET q1 == StatementResult(Assignjclcod4f_11(s, ctx), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  LET q2 == StatementResult(Declarejclcod4f_41(q1.s, ctx), Val(q1)) IN IF IsAbrupt(q2) THEN q2 ELSE
  LET q3 == StatementResult(GetValueThen(Calljclcod4f_46(q2.s, ctx)), Val(q2)) IN IF IsAbrupt(q3) THEN q3 ELSE
  LET q4 == StatementResult(Declarejclcod4f_48(q3.s, ctx), Val(q3)) IN IF IsAbrupt(q4) THEN q4 ELSE
  LET q5 == StatementResult(GetValueThen(Calljclcod4f_53(q4.s, ctx)), Val(q4)) IN IF IsAbrupt(q5) THEN q5 ELSE
  LET q6 == StatementResult(Assignjclcod4f_55(q5.s, ctx), Val(q5)) IN IF IsAbrupt(q6) THEN q6 ELSE
  LET q7 == StatementResult(Assignjclcod4f_60(q6.s, ctx), Val(q6)) IN IF IsAbrupt(q7) THEN q7 ELSE
  StatementResult(Assignjclcod4f_35(q7.s, ctx), Val(q7))
Bodyjclcod4f_4(s, f, ctx, args) ==
  LET bodyCtx == [ctx EXCEPT !.var = ctx.lex] IN
  Statementsjclcod4f_62(s, bodyCtx)
CodeRecordjclcod4f_4 == [id |-> CodeBasejclcod4f + 4, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 360, 576>>, naming |-> [naming |-> "static", sfi |-> Units1297, inferred |-> Empty], bare |-> TRUE]
Arrowjclcod4f_63(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_4, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_64(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units1297, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_63(l1.s, ctx, Str(Units1297))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Unaryjclcod4f_65(s, ctx) ==
  UnaryThen("!", IdentifierValue(s, ctx.lex, Units1293, TRUE, <<>>))
Binaryjclcod4f_66(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units1294, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE EqualityRightThen(Val(r), "===", IdentifierValue(r.s, ctx.lex, Units1295, TRUE, <<>>))
Logicaljclcod4f_67(s, ctx) ==
  LET r == Unaryjclcod4f_65(s, ctx) IN IF IsAbrupt(r) THEN r ELSE IF ToBooleanValue(Val(r)) THEN r ELSE Binaryjclcod4f_66(r.s, ctx)
CodeRecordjclcod4f_5 == [id |-> CodeBasejclcod4f + 5, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 577, 612>>, naming |-> [naming |-> "static", sfi |-> Units1298, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_68(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_5, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_69(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units1298, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_68(l1.s, ctx, Str(Units1298))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Codejclcod4f_1(s, f, ctx, args) ==
  LET v == Ok(s, Num([k |-> "int", neg |-> FALSE, i |-> 0, m |-> <<>>, e |-> 0])) IN IF IsAbrupt(v) THEN v ELSE Abrupt(v.s, Completion("return", Val(v), Empty))
Units1319 == <<4588, 55407, 5, 43>>
Codejclcod4f_2(s, f, ctx, args) ==
  LET v == MemberValuejclcod4f_4(s, ctx, Units1319) IN IF IsAbrupt(v) THEN v ELSE Abrupt(v.s, Completion("return", Val(v), Empty))
Codejclcod4f_3(s, f, ctx, args) ==
  LET r == Bodyjclcod4f_3([s EXCEPT !.frame = <<Empty, Empty>>], f, ctx, args) IN [r EXCEPT !.s.frame = s.frame]
Codejclcod4f_4(s, f, ctx, args) ==
  LET r == Bodyjclcod4f_4([s EXCEPT !.frame = <<Empty, Empty>>], f, ctx, args) IN [r EXCEPT !.s.frame = s.frame]
Codejclcod4f_5(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  LET e == Logicaljclcod4f_67(i.s, i.ctx) IN IF IsAbrupt(e) THEN e ELSE Abrupt(e.s, Completion("return", Val(e), Empty))
VARIABLE heap
vars == <<heap>>
Step1(a) ==
  LET s == StepStart(a[1])
      converted == [s |-> s, args |-> <<>>]
  IN FaultActionOf(s, <<116, 117, 114, 110, 83, 113, 117, 97, 114, 101>>, converted, {}, a, "turnSquare throws: ", ", at model.ts:12")
turnSquare == heap' \in ApplyTo(Step1, <<heap>>)
Step2(a) ==
  LET s == StepStart(a[1])
      converted == [s |-> s, args |-> <<>>]
  IN FaultActionOf(s, <<107, 101, 101, 112, 83, 113, 117, 97, 114, 101>>, converted, {}, a, "keepSquare throws: ", ", at model.ts:23")
keepSquare == heap' \in ApplyTo(Step2, <<heap>>)
Check3(a) ==
  LET converted == [s |-> StepStart(a[1]), args |-> <<>>]
  IN HoldsOf(converted.s, <<115, 97, 109, 101, 71, 97, 112>>, converted.args)
sameGap == ApplyTo(Check3, <<heap>>)
InitialSet == ApplyTo(InitialStates, InitialState)
Init == heap \in InitialSet
Next == \/ turnSquare
        \/ keepSquare
Spec == /\ Init
        /\ [][Next]_vars
====