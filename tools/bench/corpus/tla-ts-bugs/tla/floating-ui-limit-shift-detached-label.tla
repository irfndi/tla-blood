---- MODULE ProgramCode ----
EXTENDS ESRuntime, ESCanonical
CodeBasejclcod4f == 15
Units6 == StringUnits("placement")
Units15 == StringUnits("x")
Units16 == StringUnits("y")
Units24 == StringUnits("right")
Units37 == StringUnits("width")
Units38 == StringUnits("height")
Objectnve86xys_64(s, ctx) ==
  LET o == OrdinaryObjectCreate(s, Intrinsic(s, "ObjectPrototype")) IN
  Ok(o.s, Val(o))
Units41 == StringUnits("platform")
Units42 == StringUnits("rects")
Units43 == StringUnits("elements")
Units44 == StringUnits("strategy")
Units51 == StringUnits("floating")
Units57 == StringUnits("reference")
Units71 == StringUnits("getClippingRect")
MemberValuenve86xys_109(s, ctx, pos) ==
  LET r == IdentifierValue(s, ctx.lex, Units42, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE PropertyValue(r.s, Val(r), Str(Units57), pos)
Units123 == StringUnits("detectOverflow")
Units152 == StringUnits("offset")
Units153 == StringUnits("limitShift")
Units154 == StringUnits("0")
Units166 == StringUnits("middlewareData")
Units179 == StringUnits("fn")
Unaryjclcod4f_1(s, ctx) ==
  UnaryThen("-", Ok(s, Num([k |-> "int", neg |-> FALSE, i |-> 10, m |-> <<>>, e |-> 0])))
Units208 == StringUnits("atTop")
Conditionaljclcod4f_2(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units208, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE IF ToBooleanValue(Val(r)) THEN Ok(r.s, Num([k |-> "int", neg |-> FALSE, i |-> 0, m |-> <<>>, e |-> 0])) ELSE Ok(r.s, Num([k |-> "int", neg |-> FALSE, i |-> 100, m |-> <<>>, e |-> 0]))
Units209 == StringUnits("scrolled")
Conditionaljclcod4f_3(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units209, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE IF ToBooleanValue(Val(r)) THEN Unaryjclcod4f_1(r.s, ctx) ELSE Conditionaljclcod4f_2(r.s, ctx)
Conditionaljclcod4f_4(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units208, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE IF ToBooleanValue(Val(r)) THEN Ok(r.s, Num([k |-> "int", neg |-> FALSE, i |-> 60, m |-> <<>>, e |-> 0])) ELSE Ok(r.s, Num([k |-> "int", neg |-> FALSE, i |-> 32, m |-> <<>>, e |-> 0]))
Objectjclcod4f_5(s, ctx) ==
  LET o == OrdinaryObjectCreate(s, Intrinsic(s, "ObjectPrototype")) IN
  LET p1 == CreateDataThen(Val(o), Str(Units15), Ok(o.s, Num([k |-> "int", neg |-> FALSE, i |-> 100, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(p1) THEN p1 ELSE
  LET p2 == CreateDataThen(Val(o), Str(Units16), Conditionaljclcod4f_3(p1.s, ctx)) IN IF IsAbrupt(p2) THEN p2 ELSE
  LET p3 == CreateDataThen(Val(o), Str(Units37), Ok(p2.s, Num([k |-> "int", neg |-> FALSE, i |-> 120, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(p3) THEN p3 ELSE
  LET p4 == CreateDataThen(Val(o), Str(Units38), Conditionaljclcod4f_4(p3.s, ctx)) IN IF IsAbrupt(p4) THEN p4 ELSE
  Ok(p4.s, Val(o))
Declarejclcod4f_6(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units57, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Objectjclcod4f_5(l1.s, ctx)) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Conditionaljclcod4f_7(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units208, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE IF ToBooleanValue(Val(r)) THEN Ok(r.s, Num([k |-> "int", neg |-> FALSE, i |-> 100, m |-> <<>>, e |-> 0])) ELSE Ok(r.s, Num([k |-> "int", neg |-> FALSE, i |-> 40, m |-> <<>>, e |-> 0]))
Objectjclcod4f_8(s, ctx) ==
  LET o == OrdinaryObjectCreate(s, Intrinsic(s, "ObjectPrototype")) IN
  LET p1 == CreateDataThen(Val(o), Str(Units15), Ok(o.s, Num([k |-> "int", neg |-> FALSE, i |-> 0, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(p1) THEN p1 ELSE
  LET p2 == CreateDataThen(Val(o), Str(Units16), Ok(p1.s, Num([k |-> "int", neg |-> FALSE, i |-> 0, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(p2) THEN p2 ELSE
  LET p3 == CreateDataThen(Val(o), Str(Units37), Ok(p2.s, Num([k |-> "int", neg |-> FALSE, i |-> 60, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(p3) THEN p3 ELSE
  LET p4 == CreateDataThen(Val(o), Str(Units38), Conditionaljclcod4f_7(p3.s, ctx)) IN IF IsAbrupt(p4) THEN p4 ELSE
  Ok(p4.s, Val(o))
Declarejclcod4f_9(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units51, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Objectjclcod4f_8(l1.s, ctx)) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Objectjclcod4f_10(s, ctx) ==
  LET o == OrdinaryObjectCreate(s, Intrinsic(s, "ObjectPrototype")) IN
  LET p1 == CreateDataThen(Val(o), Str(Units57), IdentifierValue(o.s, ctx.lex, Units57, TRUE, <<>>)) IN IF IsAbrupt(p1) THEN p1 ELSE
  LET p2 == CreateDataThen(Val(o), Str(Units51), IdentifierValue(p1.s, ctx.lex, Units51, TRUE, <<>>)) IN IF IsAbrupt(p2) THEN p2 ELSE
  Ok(p2.s, Val(o))
Declarejclcod4f_11(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units42, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Objectjclcod4f_10(l1.s, ctx)) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Patternjclcod4f_12(s, ctx, value, env) ==
  LET c == RequireObjectCoercible(s, value) IN IF IsAbrupt(c) THEN c ELSE
  LET k1 == Ok(c.s, Str(Units57)) IN IF IsAbrupt(k1) THEN k1 ELSE
  LET l1 == ResolveBindingIn(k1.s, ctx, Units57, env, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET v1 == GetValueProperty(l1.s, value, Val(k1)) IN IF IsAbrupt(v1) THEN v1 ELSE
  LET w1 == v1 IN IF IsAbrupt(w1) THEN w1 ELSE
  LET b1 == BindReference(w1.s, Val(l1), Val(w1), env) IN IF IsAbrupt(b1) THEN b1 ELSE
  LET k2 == Ok(b1.s, Str(Units51)) IN IF IsAbrupt(k2) THEN k2 ELSE
  LET l2 == ResolveBindingIn(k2.s, ctx, Units51, env, TRUE) IN IF IsAbrupt(l2) THEN l2 ELSE
  LET v2 == GetValueProperty(l2.s, value, Val(k2)) IN IF IsAbrupt(v2) THEN v2 ELSE
  LET w2 == v2 IN IF IsAbrupt(w2) THEN w2 ELSE
  LET b2 == BindReference(w2.s, Val(l2), Val(w2), env) IN IF IsAbrupt(b2) THEN b2 ELSE
  Ok(b2.s, Empty)
Units210 == StringUnits("getElementRects")
CodeRecordjclcod4f_2 == [id |-> CodeBasejclcod4f + 2, strict |-> TRUE, kind |-> "normal", length |-> 1, sourceText |-> <<300734575, 330, 383>>, naming |-> [naming |-> "static", sfi |-> Units210, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_14(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_2, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Objectjclcod4f_15(s, ctx) ==
  LET o == OrdinaryObjectCreate(s, Intrinsic(s, "ObjectPrototype")) IN
  LET p1 == CreateDataThen(Val(o), Str(Units15), Ok(o.s, Num([k |-> "int", neg |-> FALSE, i |-> 0, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(p1) THEN p1 ELSE
  LET p2 == CreateDataThen(Val(o), Str(Units16), Ok(p1.s, Num([k |-> "int", neg |-> FALSE, i |-> 0, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(p2) THEN p2 ELSE
  LET p3 == CreateDataThen(Val(o), Str(Units37), Ok(p2.s, Num([k |-> "int", neg |-> FALSE, i |-> 640, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(p3) THEN p3 ELSE
  LET p4 == CreateDataThen(Val(o), Str(Units38), Ok(p3.s, Num([k |-> "int", neg |-> FALSE, i |-> 480, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(p4) THEN p4 ELSE
  Ok(p4.s, Val(o))
CodeRecordjclcod4f_3 == [id |-> CodeBasejclcod4f + 3, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 407, 453>>, naming |-> [naming |-> "static", sfi |-> Units71, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_16(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_3, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Patternjclcod4f_17(s, ctx, value, env) ==
  LET c == RequireObjectCoercible(s, value) IN IF IsAbrupt(c) THEN c ELSE
  LET k1 == Ok(c.s, Str(Units37)) IN IF IsAbrupt(k1) THEN k1 ELSE
  LET l1 == ResolveBindingIn(k1.s, ctx, Units37, env, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET v1 == GetValueProperty(l1.s, value, Val(k1)) IN IF IsAbrupt(v1) THEN v1 ELSE
  LET w1 == v1 IN IF IsAbrupt(w1) THEN w1 ELSE
  LET b1 == BindReference(w1.s, Val(l1), Val(w1), env) IN IF IsAbrupt(b1) THEN b1 ELSE
  LET k2 == Ok(b1.s, Str(Units38)) IN IF IsAbrupt(k2) THEN k2 ELSE
  LET l2 == ResolveBindingIn(k2.s, ctx, Units38, env, TRUE) IN IF IsAbrupt(l2) THEN l2 ELSE
  LET v2 == GetValueProperty(l2.s, value, Val(k2)) IN IF IsAbrupt(v2) THEN v2 ELSE
  LET w2 == v2 IN IF IsAbrupt(w2) THEN w2 ELSE
  LET b2 == BindReference(w2.s, Val(l2), Val(w2), env) IN IF IsAbrupt(b2) THEN b2 ELSE
  Ok(b2.s, Empty)
Objectjclcod4f_18(s, ctx) ==
  LET o == OrdinaryObjectCreate(s, Intrinsic(s, "ObjectPrototype")) IN
  LET p1 == CreateDataThen(Val(o), Str(Units37), IdentifierValue(o.s, ctx.lex, Units37, TRUE, <<>>)) IN IF IsAbrupt(p1) THEN p1 ELSE
  LET p2 == CreateDataThen(Val(o), Str(Units38), IdentifierValue(p1.s, ctx.lex, Units38, TRUE, <<>>)) IN IF IsAbrupt(p2) THEN p2 ELSE
  Ok(p2.s, Val(o))
Units211 == StringUnits("getDimensions")
CodeRecordjclcod4f_4 == [id |-> CodeBasejclcod4f + 4, strict |-> TRUE, kind |-> "normal", length |-> 1, sourceText |-> <<300734575, 475, 516>>, naming |-> [naming |-> "static", sfi |-> Units211, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_19(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_4, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Objectjclcod4f_20(s, ctx) ==
  LET o == OrdinaryObjectCreate(s, Intrinsic(s, "ObjectPrototype")) IN
  LET p1 == CreateDataThen(Val(o), Str(Units210), Arrowjclcod4f_14(o.s, ctx, Str(Units210))) IN IF IsAbrupt(p1) THEN p1 ELSE
  LET p2 == CreateDataThen(Val(o), Str(Units71), Arrowjclcod4f_16(p1.s, ctx, Str(Units71))) IN IF IsAbrupt(p2) THEN p2 ELSE
  LET p3 == CreateDataThen(Val(o), Str(Units211), Arrowjclcod4f_19(p2.s, ctx, Str(Units211))) IN IF IsAbrupt(p3) THEN p3 ELSE
  LET p4 == CreateDataThen(Val(o), Str(Units123), IdentifierValue(p3.s, ctx.lex, Units123, TRUE, <<>>)) IN IF IsAbrupt(p4) THEN p4 ELSE
  Ok(p4.s, Val(o))
Declarejclcod4f_21(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units41, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Objectjclcod4f_20(l1.s, ctx)) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
MemberValuejclcod4f_22(s, ctx, pos) ==
  LET r == IdentifierValue(s, ctx.lex, Units57, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE PropertyValue(r.s, Val(r), Str(Units15), pos)
MemberValuejclcod4f_23(s, ctx, pos) ==
  LET r == IdentifierValue(s, ctx.lex, Units57, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE PropertyValue(r.s, Val(r), Str(Units37), pos)
Units212 == <<4588, 55407, 17, 23>>
Units213 == <<4588, 55407, 17, 37>>
Binaryjclcod4f_24(s, ctx) ==
  LET r == MemberValuejclcod4f_22(s, ctx, Units212) IN IF IsAbrupt(r) THEN r ELSE BinaryRightThen(Val(r), "+", MemberValuejclcod4f_23(r.s, ctx, Units213))
Declarejclcod4f_25(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units15, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Binaryjclcod4f_24(l1.s, ctx)) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
MemberValuejclcod4f_26(s, ctx, pos) ==
  LET r == IdentifierValue(s, ctx.lex, Units57, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE PropertyValue(r.s, Val(r), Str(Units16), pos)
MemberValuejclcod4f_27(s, ctx, pos) ==
  LET r == IdentifierValue(s, ctx.lex, Units57, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE PropertyValue(r.s, Val(r), Str(Units38), pos)
MemberValuejclcod4f_28(s, ctx, pos) ==
  LET r == IdentifierValue(s, ctx.lex, Units51, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE PropertyValue(r.s, Val(r), Str(Units38), pos)
Units214 == <<4588, 55407, 18, 50>>
Units215 == <<4588, 55407, 18, 68>>
Binaryjclcod4f_29(s, ctx) ==
  LET r == MemberValuejclcod4f_27(s, ctx, Units214) IN IF IsAbrupt(r) THEN r ELSE BinaryRightThen(Val(r), "-", MemberValuejclcod4f_28(r.s, ctx, Units215))
Binaryjclcod4f_30(s, ctx) ==
  LET r == Binaryjclcod4f_29(s, ctx) IN IF IsAbrupt(r) THEN r ELSE BinaryRightThen(Val(r), "/", Ok(r.s, Num([k |-> "int", neg |-> FALSE, i |-> 2, m |-> <<>>, e |-> 0])))
Units216 == <<4588, 55407, 18, 35>>
Binaryjclcod4f_31(s, ctx) ==
  LET r == MemberValuejclcod4f_26(s, ctx, Units216) IN IF IsAbrupt(r) THEN r ELSE BinaryRightThen(Val(r), "+", Binaryjclcod4f_30(r.s, ctx))
Conditionaljclcod4f_32(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units208, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE IF ToBooleanValue(Val(r)) THEN Ok(r.s, Num([k |-> "int", neg |-> FALSE, i |-> 0, m |-> <<>>, e |-> 0])) ELSE Binaryjclcod4f_31(r.s, ctx)
Declarejclcod4f_33(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units16, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Conditionaljclcod4f_32(l1.s, ctx)) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Patternjclcod4f_34(s, ctx, value, env) ==
  LET c == RequireObjectCoercible(s, value) IN IF IsAbrupt(c) THEN c ELSE
  LET k1 == Ok(c.s, Str(Units42)) IN IF IsAbrupt(k1) THEN k1 ELSE
  LET l1 == ResolveBindingIn(k1.s, ctx, Units42, env, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET v1 == GetValueProperty(l1.s, value, Val(k1)) IN IF IsAbrupt(v1) THEN v1 ELSE
  LET w1 == v1 IN IF IsAbrupt(w1) THEN w1 ELSE
  LET b1 == BindReference(w1.s, Val(l1), Val(w1), env) IN IF IsAbrupt(b1) THEN b1 ELSE
  Ok(b1.s, Empty)
Units217 == <<4588, 55407, 20, 44>>
MemberValuejclcod4f_36(s, ctx, pos) ==
  LET r == MemberValuenve86xys_109(s, ctx, Units217) IN IF IsAbrupt(r) THEN r ELSE PropertyValue(r.s, Val(r), Str(Units37), pos)
Units218 == StringUnits("limitShift.offset")
CodeRecordjclcod4f_5 == [id |-> CodeBasejclcod4f + 5, strict |-> TRUE, kind |-> "normal", length |-> 1, sourceText |-> <<300734575, 719, 754>>, naming |-> [naming |-> "anonymous", sfi |-> <<>>, inferred |-> Units218], bare |-> FALSE]
Arrowjclcod4f_37(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_5, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Units219 == StringUnits("byWidth")
Conditionaljclcod4f_38(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units219, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE IF ToBooleanValue(Val(r)) THEN Arrowjclcod4f_37(r.s, ctx, EmptyStr) ELSE Ok(r.s, Num([k |-> "int", neg |-> FALSE, i |-> 5, m |-> <<>>, e |-> 0]))
Objectjclcod4f_39(s, ctx) ==
  LET o == OrdinaryObjectCreate(s, Intrinsic(s, "ObjectPrototype")) IN
  LET p1 == CreateDataThen(Val(o), Str(Units152), Conditionaljclcod4f_38(o.s, ctx)) IN IF IsAbrupt(p1) THEN p1 ELSE
  Ok(p1.s, Val(o))
Argumentsjclcod4f_40(s, ctx) ==
  LET a1 == Objectjclcod4f_39(s, ctx) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units220 == <<4588, 55407, 19, 19>>
Calljclcod4f_41(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units153, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units220, Val(c), Undefined, Argumentsjclcod4f_40(c.s, ctx), Units153)
Units221 == StringUnits("limiter")
Declarejclcod4f_42(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units221, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), GetValueThen(Calljclcod4f_41(l1.s, ctx))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Units222 == StringUnits("initialPlacement")
Units223 == StringUnits("absolute")
Objectjclcod4f_44(s, ctx) ==
  LET o == OrdinaryObjectCreate(s, Intrinsic(s, "ObjectPrototype")) IN
  LET p1 == CreateDataThen(Val(o), Str(Units15), IdentifierValue(o.s, ctx.lex, Units15, TRUE, <<>>)) IN IF IsAbrupt(p1) THEN p1 ELSE
  LET p2 == CreateDataThen(Val(o), Str(Units16), IdentifierValue(p1.s, ctx.lex, Units16, TRUE, <<>>)) IN IF IsAbrupt(p2) THEN p2 ELSE
  LET p3 == CreateDataThen(Val(o), Str(Units42), IdentifierValue(p2.s, ctx.lex, Units42, TRUE, <<>>)) IN IF IsAbrupt(p3) THEN p3 ELSE
  LET p4 == CreateDataThen(Val(o), Str(Units43), IdentifierValue(p3.s, ctx.lex, Units42, TRUE, <<>>)) IN IF IsAbrupt(p4) THEN p4 ELSE
  LET p5 == CreateDataThen(Val(o), Str(Units41), IdentifierValue(p4.s, ctx.lex, Units41, TRUE, <<>>)) IN IF IsAbrupt(p5) THEN p5 ELSE
  LET p6 == CreateDataThen(Val(o), Str(Units166), Objectnve86xys_64(p5.s, ctx)) IN IF IsAbrupt(p6) THEN p6 ELSE
  LET p7 == CreateDataThen(Val(o), Str(Units222), Ok(p6.s, Str(Units24))) IN IF IsAbrupt(p7) THEN p7 ELSE
  LET p8 == CreateDataThen(Val(o), Str(Units6), Ok(p7.s, Str(Units24))) IN IF IsAbrupt(p8) THEN p8 ELSE
  LET p9 == CreateDataThen(Val(o), Str(Units44), Ok(p8.s, Str(Units223))) IN IF IsAbrupt(p9) THEN p9 ELSE
  Ok(p9.s, Val(o))
Argumentsjclcod4f_45(s, ctx) ==
  LET a1 == Objectjclcod4f_44(s, ctx) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Memberjclcod4f_46(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units221, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units179), TRUE, Empty))
Units224 == <<4588, 55407, 22, 23>>
Units225 == StringUnits("limiter.fn")
Calljclcod4f_47(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_46(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units224, Val(c).f, Val(c).this, Argumentsjclcod4f_45(c.s, ctx), Units225)
Units226 == StringUnits("box")
Declarejclcod4f_48(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units226, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), GetValueThen(Calljclcod4f_47(l1.s, ctx))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Units227 == StringUnits("tested")
Assignjclcod4f_49(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units227, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Ok(t.s, True))
MemberValuejclcod4f_50(s, ctx, pos) ==
  LET r == IdentifierValue(s, ctx.lex, Units226, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE PropertyValue(r.s, Val(r), Str(Units16), pos)
Units228 == <<4588, 55407, 27, 35>>
Units229 == <<4588, 55407, 27, 49>>
Binaryjclcod4f_52(s, ctx) ==
  LET r == MemberValuejclcod4f_50(s, ctx, Units228) IN IF IsAbrupt(r) THEN r ELSE BinaryRightThen(Val(r), "-", MemberValuejclcod4f_26(r.s, ctx, Units229))
Units230 == <<4588, 55407, 27, 63>>
Binaryjclcod4f_54(s, ctx) ==
  LET r == Binaryjclcod4f_52(s, ctx) IN IF IsAbrupt(r) THEN r ELSE BinaryRightThen(Val(r), "-", MemberValuejclcod4f_27(r.s, ctx, Units230))
Units231 == <<4588, 55407, 28, 15>>
Units232 == <<4588, 55407, 28, 23>>
Binaryjclcod4f_57(s, ctx) ==
  LET r == MemberValuejclcod4f_26(s, ctx, Units231) IN IF IsAbrupt(r) THEN r ELSE BinaryRightThen(Val(r), "-", MemberValuejclcod4f_50(r.s, ctx, Units232))
Units233 == <<4588, 55407, 28, 36>>
Binaryjclcod4f_59(s, ctx) ==
  LET r == Binaryjclcod4f_57(s, ctx) IN IF IsAbrupt(r) THEN r ELSE BinaryRightThen(Val(r), "-", MemberValuejclcod4f_28(r.s, ctx, Units233))
Units234 == <<4588, 55407, 28, 49>>
Unaryjclcod4f_61(s, ctx) ==
  UnaryThen("-", MemberValuejclcod4f_50(s, ctx, Units234))
Units235 == <<4588, 55407, 28, 56>>
Units236 == <<4588, 55407, 28, 69>>
Binaryjclcod4f_64(s, ctx) ==
  LET r == MemberValuejclcod4f_50(s, ctx, Units235) IN IF IsAbrupt(r) THEN r ELSE BinaryRightThen(Val(r), "+", MemberValuejclcod4f_28(r.s, ctx, Units236))
Binaryjclcod4f_65(s, ctx) ==
  LET r == Binaryjclcod4f_64(s, ctx) IN IF IsAbrupt(r) THEN r ELSE BinaryRightThen(Val(r), "-", Ok(r.s, Num([k |-> "int", neg |-> FALSE, i |-> 480, m |-> <<>>, e |-> 0])))
Argumentsjclcod4f_66(s, ctx) ==
  LET a2 == Binaryjclcod4f_54(s, ctx) IN IF IsAbrupt(a2) THEN a2 ELSE
  LET a3 == Binaryjclcod4f_59(a2.s, ctx) IN IF IsAbrupt(a3) THEN a3 ELSE
  LET a4 == Unaryjclcod4f_61(a3.s, ctx) IN IF IsAbrupt(a4) THEN a4 ELSE
  LET a5 == Binaryjclcod4f_65(a4.s, ctx) IN IF IsAbrupt(a5) THEN a5 ELSE
  Ok(a5.s, <<Num([k |-> "int", neg |-> FALSE, i |-> 0, m |-> <<>>, e |-> 0]), Val(a2), Val(a3), Val(a4), Val(a5)>>)
Units237 == StringUnits("Math")
Memberjclcod4f_67(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units237, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(<<109, 97, 120>>), TRUE, Empty))
Units238 == <<4588, 55407, 27, 24>>
Units239 == StringUnits("Math.max")
Calljclcod4f_68(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_67(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units238, Val(c).f, Val(c).this, Argumentsjclcod4f_66(c.s, ctx), Units239)
Argumentsjclcod4f_69(s, ctx) ==
  LET a1 == GetValueThen(Calljclcod4f_68(s, ctx)) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units240 == StringUnits("String")
Units241 == <<4588, 55407, 27, 12>>
Calljclcod4f_70(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units240, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units241, Val(c), Undefined, Argumentsjclcod4f_69(c.s, ctx), Units240)
Units242 == StringUnits("result")
Assignjclcod4f_71(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units242, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), GetValueThen(Calljclcod4f_70(t.s, ctx)))
Units243 == StringUnits("expected")
Assignjclcod4f_72(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units243, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Ok(t.s, Str(Units154)))
Statementsjclcod4f_73(s, ctx) ==
  LET q1 == StatementResult(Declarejclcod4f_6(s, ctx), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  LET q2 == StatementResult(Declarejclcod4f_9(q1.s, ctx), Val(q1)) IN IF IsAbrupt(q2) THEN q2 ELSE
  LET q3 == StatementResult(Declarejclcod4f_11(q2.s, ctx), Val(q2)) IN IF IsAbrupt(q3) THEN q3 ELSE
  LET q4 == StatementResult(Declarejclcod4f_21(q3.s, ctx), Val(q3)) IN IF IsAbrupt(q4) THEN q4 ELSE
  LET q5 == StatementResult(Declarejclcod4f_25(q4.s, ctx), Val(q4)) IN IF IsAbrupt(q5) THEN q5 ELSE
  LET q6 == StatementResult(Declarejclcod4f_33(q5.s, ctx), Val(q5)) IN IF IsAbrupt(q6) THEN q6 ELSE
  LET q7 == StatementResult(Declarejclcod4f_42(q6.s, ctx), Val(q6)) IN IF IsAbrupt(q7) THEN q7 ELSE
  LET q8 == StatementResult(Declarejclcod4f_48(q7.s, ctx), Val(q7)) IN IF IsAbrupt(q8) THEN q8 ELSE
  LET q9 == StatementResult(Assignjclcod4f_49(q8.s, ctx), Val(q8)) IN IF IsAbrupt(q9) THEN q9 ELSE
  LET q10 == StatementResult(Assignjclcod4f_71(q9.s, ctx), Val(q9)) IN IF IsAbrupt(q10) THEN q10 ELSE
  StatementResult(Assignjclcod4f_72(q10.s, ctx), Val(q10))
Units244 == StringUnits("place")
CodeRecordjclcod4f_1 == [id |-> CodeBasejclcod4f + 1, strict |-> TRUE, kind |-> "normal", length |-> 1, sourceText |-> <<300734575, 1, 1124>>, naming |-> [naming |-> "static", sfi |-> Units244, inferred |-> Empty], bare |-> FALSE]
Instantiatejclcod4f_74(s, ctx) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_1, FALSE, ctx.lex, ctx.priv) IN Ok(GiveFunctionPrototype(SetFunctionName(f.s, f.v, Str(Units244), <<>>), "FunctionDeclaration", f.v), f.v)
Units245 == StringUnits("byReferenceWidth")
Units246 == StringUnits("fivePixels")
Units247 == StringUnits("topEdge")
Units248 == StringUnits("scrolledButton")
Units249 == StringUnits("visibleAndAttached")
Declarejclcod4f_76(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units227, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, False)) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Declarejclcod4f_77(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units242, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, Str(<<>>))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Declarejclcod4f_78(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units243, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, Str(<<>>))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Units250 == <<4588, 55407, 32, 39>>
Calljclcod4f_79(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units244, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units250, Val(c), Undefined, Ok(c.s, <<True>>), Units244)
CodeRecordjclcod4f_6 == [id |-> CodeBasejclcod4f + 6, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 1125, 1141>>, naming |-> [naming |-> "static", sfi |-> Units245, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_80(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_6, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_81(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units245, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_80(l1.s, ctx, Str(Units245))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Units251 == <<4588, 55407, 33, 33>>
Calljclcod4f_82(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units244, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units251, Val(c), Undefined, Ok(c.s, <<False>>), Units244)
CodeRecordjclcod4f_7 == [id |-> CodeBasejclcod4f + 7, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 1142, 1159>>, naming |-> [naming |-> "static", sfi |-> Units246, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_83(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_7, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_84(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units246, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_83(l1.s, ctx, Str(Units246))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Units252 == <<4588, 55407, 34, 30>>
Calljclcod4f_85(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units244, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units252, Val(c), Undefined, Ok(c.s, <<True, True>>), Units244)
CodeRecordjclcod4f_8 == [id |-> CodeBasejclcod4f + 8, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 1160, 1182>>, naming |-> [naming |-> "static", sfi |-> Units247, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_86(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_8, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_87(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units247, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_86(l1.s, ctx, Str(Units247))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Units253 == <<4588, 55407, 35, 37>>
Calljclcod4f_88(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units244, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units253, Val(c), Undefined, Ok(c.s, <<True, True, True>>), Units244)
CodeRecordjclcod4f_9 == [id |-> CodeBasejclcod4f + 9, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 1183, 1211>>, naming |-> [naming |-> "static", sfi |-> Units248, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_89(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_9, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_90(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units248, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_89(l1.s, ctx, Str(Units248))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Unaryjclcod4f_91(s, ctx) ==
  UnaryThen("!", IdentifierValue(s, ctx.lex, Units227, TRUE, <<>>))
Binaryjclcod4f_92(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units242, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE EqualityRightThen(Val(r), "===", IdentifierValue(r.s, ctx.lex, Units243, TRUE, <<>>))
Logicaljclcod4f_93(s, ctx) ==
  LET r == Unaryjclcod4f_91(s, ctx) IN IF IsAbrupt(r) THEN r ELSE IF ToBooleanValue(Val(r)) THEN r ELSE Binaryjclcod4f_92(r.s, ctx)
CodeRecordjclcod4f_10 == [id |-> CodeBasejclcod4f + 10, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 1212, 1247>>, naming |-> [naming |-> "static", sfi |-> Units249, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_94(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_10, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_95(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units249, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_94(l1.s, ctx, Str(Units249))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Codejclcod4f_1(s, f, ctx, args) ==
  LET env == ctx.lex s1 == CreateBindings(s, env, <<Units219, Units208, Units209>>, TRUE, FALSE) IN
  LET b1 == InitializeBoundName(s1, [ctx EXCEPT !.lex = env], Units219, Arg(args, 1), env, TRUE) IN IF IsAbrupt(b1) THEN b1 ELSE
  LET v2 == Ok(b1.s, IF 2 <= Len(args) THEN args[2] ELSE Undefined) IN
  LET w2 == IF Val(v2) # Undefined THEN v2 ELSE Ok(v2.s, False) IN IF IsAbrupt(w2) THEN w2 ELSE
  LET b2 == InitializeBoundName(w2.s, [ctx EXCEPT !.lex = env], Units208, Val(w2), env, TRUE) IN IF IsAbrupt(b2) THEN b2 ELSE
  LET v3 == Ok(b2.s, IF 3 <= Len(args) THEN args[3] ELSE Undefined) IN
  LET w3 == IF Val(v3) # Undefined THEN v3 ELSE Ok(v3.s, False) IN IF IsAbrupt(w3) THEN w3 ELSE
  LET b3 == InitializeBoundName(w3.s, [ctx EXCEPT !.lex = env], Units209, Val(w3), env, TRUE) IN IF IsAbrupt(b3) THEN b3 ELSE
  LET ve == NewDeclarativeEnvironment(b3.s, env) varEnv == ve.e s4 == CreateVarBindings(ve.s, ve.e, <<>>, env, TRUE, {Units219, Units208, Units209}) IN
  LET bodyCtx == [ctx EXCEPT !.lex = varEnv, !.var = varEnv] IN
  LET s6 == CreateLexicalDeclarations(s4, varEnv, <<[names |-> <<Units57>>, isConst |-> TRUE], [names |-> <<Units51>>, isConst |-> TRUE], [names |-> <<Units42>>, isConst |-> TRUE], [names |-> <<Units41>>, isConst |-> TRUE], [names |-> <<Units15>>, isConst |-> TRUE], [names |-> <<Units16>>, isConst |-> TRUE], [names |-> <<Units221>>, isConst |-> TRUE], [names |-> <<Units226>>, isConst |-> TRUE]>>, 1) IN
  Statementsjclcod4f_73(s6, bodyCtx)
Codejclcod4f_2(s, f, ctx, args) ==
  LET env == ctx.lex s1 == CreateBindings(s, env, <<Units57, Units51>>, TRUE, FALSE) IN
  LET v1 == Ok(s1, IF 1 <= Len(args) THEN args[1] ELSE Undefined) IN
  LET w1 == v1 IN IF IsAbrupt(w1) THEN w1 ELSE
  LET b1 == Patternjclcod4f_12(w1.s, [ctx EXCEPT !.lex = env], Val(w1), env) IN IF IsAbrupt(b1) THEN b1 ELSE
  LET varEnv == env s4 == CreateVarBindings(b1.s, env, <<>>, env, FALSE, {}) IN
  LET bodyCtx == [ctx EXCEPT !.lex = varEnv, !.var = varEnv] IN
  LET e == Objectjclcod4f_10(s4, bodyCtx) IN IF IsAbrupt(e) THEN e ELSE Abrupt(e.s, Completion("return", Val(e), Empty))
Codejclcod4f_3(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  LET e == Objectjclcod4f_15(i.s, i.ctx) IN IF IsAbrupt(e) THEN e ELSE Abrupt(e.s, Completion("return", Val(e), Empty))
Codejclcod4f_4(s, f, ctx, args) ==
  LET env == ctx.lex s1 == CreateBindings(s, env, <<Units37, Units38>>, TRUE, FALSE) IN
  LET v1 == Ok(s1, IF 1 <= Len(args) THEN args[1] ELSE Undefined) IN
  LET w1 == v1 IN IF IsAbrupt(w1) THEN w1 ELSE
  LET b1 == Patternjclcod4f_17(w1.s, [ctx EXCEPT !.lex = env], Val(w1), env) IN IF IsAbrupt(b1) THEN b1 ELSE
  LET varEnv == env s4 == CreateVarBindings(b1.s, env, <<>>, env, FALSE, {}) IN
  LET bodyCtx == [ctx EXCEPT !.lex = varEnv, !.var = varEnv] IN
  LET e == Objectjclcod4f_18(s4, bodyCtx) IN IF IsAbrupt(e) THEN e ELSE Abrupt(e.s, Completion("return", Val(e), Empty))
Units255 == <<4588, 55407, 20, 54>>
Codejclcod4f_5(s, f, ctx, args) ==
  LET env == ctx.lex s1 == CreateBindings(s, env, <<Units42>>, TRUE, FALSE) IN
  LET v1 == Ok(s1, IF 1 <= Len(args) THEN args[1] ELSE Undefined) IN
  LET w1 == v1 IN IF IsAbrupt(w1) THEN w1 ELSE
  LET b1 == Patternjclcod4f_34(w1.s, [ctx EXCEPT !.lex = env], Val(w1), env) IN IF IsAbrupt(b1) THEN b1 ELSE
  LET varEnv == env s4 == CreateVarBindings(b1.s, env, <<>>, env, FALSE, {}) IN
  LET bodyCtx == [ctx EXCEPT !.lex = varEnv, !.var = varEnv] IN
  LET e == MemberValuejclcod4f_36(s4, bodyCtx, Units255) IN IF IsAbrupt(e) THEN e ELSE Abrupt(e.s, Completion("return", Val(e), Empty))
Codejclcod4f_6(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  LET e == GetValueThen(Calljclcod4f_79(i.s, i.ctx)) IN IF IsAbrupt(e) THEN e ELSE Abrupt(e.s, Completion("return", Val(e), Empty))
Codejclcod4f_7(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  LET e == GetValueThen(Calljclcod4f_82(i.s, i.ctx)) IN IF IsAbrupt(e) THEN e ELSE Abrupt(e.s, Completion("return", Val(e), Empty))
Codejclcod4f_8(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  LET e == GetValueThen(Calljclcod4f_85(i.s, i.ctx)) IN IF IsAbrupt(e) THEN e ELSE Abrupt(e.s, Completion("return", Val(e), Empty))
Codejclcod4f_9(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  LET e == GetValueThen(Calljclcod4f_88(i.s, i.ctx)) IN IF IsAbrupt(e) THEN e ELSE Abrupt(e.s, Completion("return", Val(e), Empty))
Codejclcod4f_10(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  LET e == Logicaljclcod4f_93(i.s, i.ctx) IN IF IsAbrupt(e) THEN e ELSE Abrupt(e.s, Completion("return", Val(e), Empty))
VARIABLE heap
vars == <<heap>>
Step1(a) ==
  LET s == StepStart(a[1])
      converted == [s |-> s, args |-> <<>>]
  IN FaultActionOf(s, <<98, 121, 82, 101, 102, 101, 114, 101, 110, 99, 101, 87, 105, 100, 116, 104>>, converted, {}, a, "byReferenceWidth throws: ", ", at model.ts:32")
byReferenceWidth == heap' \in ApplyTo(Step1, <<heap>>)
Step2(a) ==
  LET s == StepStart(a[1])
      converted == [s |-> s, args |-> <<>>]
  IN FaultActionOf(s, <<102, 105, 118, 101, 80, 105, 120, 101, 108, 115>>, converted, {}, a, "fivePixels throws: ", ", at model.ts:33")
fivePixels == heap' \in ApplyTo(Step2, <<heap>>)
Step3(a) ==
  LET s == StepStart(a[1])
      converted == [s |-> s, args |-> <<>>]
  IN FaultActionOf(s, <<116, 111, 112, 69, 100, 103, 101>>, converted, {}, a, "topEdge throws: ", ", at model.ts:34")
topEdge == heap' \in ApplyTo(Step3, <<heap>>)
Step4(a) ==
  LET s == StepStart(a[1])
      converted == [s |-> s, args |-> <<>>]
  IN FaultActionOf(s, <<115, 99, 114, 111, 108, 108, 101, 100, 66, 117, 116, 116, 111, 110>>, converted, {}, a, "scrolledButton throws: ", ", at model.ts:35")
scrolledButton == heap' \in ApplyTo(Step4, <<heap>>)
Check5(a) ==
  LET converted == [s |-> StepStart(a[1]), args |-> <<>>]
  IN HoldsOf(converted.s, <<118, 105, 115, 105, 98, 108, 101, 65, 110, 100, 65, 116, 116, 97, 99, 104, 101, 100>>, converted.args)
visibleAndAttached == ApplyTo(Check5, <<heap>>)
InitialSet == ApplyTo(InitialStates, InitialState)
Init == heap \in InitialSet
Next == \/ byReferenceWidth
        \/ fivePixels
        \/ topEdge
        \/ scrolledButton
Spec == /\ Init
        /\ [][Next]_vars
====