---- MODULE ProgramCode ----
EXTENDS ESRuntime, ESCanonical
CodeBasejclcod4f == 2723
Units72 == StringUnits("String")
Units121 == StringUnits("length")
Units333 == StringUnits("0")
Units334 == StringUnits("1")
Units355 == StringUnits("depth")
Units560 == StringUnits("p")
Units655 == StringUnits("n")
Units691 == StringUnits("result")
Units1764 == StringUnits("cy")
Units1781 == StringUnits("id")
Units1839 == StringUnits("nodes")
Units1875 == StringUnits("data")
Units1996 == StringUnits("elements")
Units3407 == StringUnits("console")
Units3494 == StringUnits("output")
Units4302 == StringUnits("hierarchicalClustering")
Units4722 == StringUnits("cytoscape")
Units8806 == StringUnits("attributes")
Units8837 == StringUnits("clusters")
Units8924 == StringUnits("mode")
Units9122 == StringUnits("dendrogramDepth")
Units9144 == StringUnits("dendrogram")
Units11565 == StringUnits("headless")
Units17765 == StringUnits("n.data")
Units27643 == StringUnits("tested")
Units27644 == StringUnits("expected")
Units27645 == StringUnits("measure")
Units27646 == StringUnits("uncutTree")
Units27647 == StringUnits("firstSplit")
Units27648 == StringUnits("onlyNodeRetained")
Declarejclcod4f_2(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units3494, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), IdentifierValue(l1.s, ctx.lex, Units3407, TRUE, <<>>)) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Units27654 == StringUnits("./module.js")
ImportCalljclcod4f_11(s, ctx) ==
  LET r == Ok(s, Str(Units27654)) IN IF IsAbrupt(r) THEN r ELSE LET o == Ok(r.s, Undefined) IN IF IsAbrupt(o) THEN o ELSE HostImportCall(o.s, 300734575, Val(r), Val(o))
Awaitjclcod4f_12(s, ctx) == AwaitThen(GetValueThen(ImportCalljclcod4f_11(s, ctx)))
Resume18(pos, r) ==
  IF IsAbrupt(r)
  THEN r
  ELSE PropertyValue(r.s, Val(r), Str(Units776), pos)
MemberValuejclcod4f_13(s, ctx, pos) ==
  LET r == Awaitjclcod4f_12(s, ctx)
  IN  IF IsSuspended(r) THEN Pass(r, "Code", <<18, pos>>) ELSE Resume18(pos, r)
Units27655 == <<4588, 55407, 7, 49>>
Resume20(l1, susp20) == InitializeReferencedThen(Val(l1), susp20)
Units27656 == <<19>>
Resume19(d1) == IF IsAbrupt(d1) THEN d1 ELSE Ok(d1.s, Empty)
Declarejclcod4f_14(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units4722, TRUE)
  IN
  IF IsAbrupt(l1)
  THEN l1
  ELSE
  LET d1 ==
        LET susp20 == MemberValuejclcod4f_13(l1.s, ctx, Units27655)
        IN
        IF IsSuspended(susp20)
        THEN Pass(susp20, "Code", <<20, l1>>)
        ELSE Resume20(l1, susp20)
  IN  IF IsSuspended(d1) THEN Pass(d1, "Code", Units27656) ELSE Resume19(d1)
Declarejclcod4f_17(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units27643, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, False)) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Declarejclcod4f_18(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units691, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, Str(<<>>))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Declarejclcod4f_19(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units27644, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, Str(<<>>))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Units27657 == StringUnits("score")
Objectjclcod4f_20(s, ctx) ==
  LET o == OrdinaryObjectCreate(s, Intrinsic(s, "ObjectPrototype")) IN
  LET p1 == CreateDataThen(Val(o), Str(Units1781), Ok(o.s, Str(Units560))) IN IF IsAbrupt(p1) THEN p1 ELSE
  LET p2 == CreateDataThen(Val(o), Str(Units27657), Ok(p1.s, Num([k |-> "int", neg |-> FALSE, i |-> 8, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(p2) THEN p2 ELSE
  Ok(p2.s, Val(o))
Objectjclcod4f_21(s, ctx) ==
  LET o == OrdinaryObjectCreate(s, Intrinsic(s, "ObjectPrototype")) IN
  LET p1 == CreateDataThen(Val(o), Str(Units1875), Objectjclcod4f_20(o.s, ctx)) IN IF IsAbrupt(p1) THEN p1 ELSE
  Ok(p1.s, Val(o))
Arrayjclcod4f_22(s, ctx) ==
  LET a == ArrayCreate(s, 0, Intrinsic(s, "ArrayPrototype")) IN
  ArrayLiteralThen(Val(a), LET e1 == ArrayElementResult(Val(a), Str(Units333), Objectjclcod4f_21(a.s, ctx)) IN IF IsAbrupt(e1) THEN e1 ELSE
  Ok(e1.s, 1))
Objectjclcod4f_23(s, ctx) ==
  LET o == OrdinaryObjectCreate(s, Intrinsic(s, "ObjectPrototype")) IN
  LET p1 == CreateDataThen(Val(o), Str(Units11565), Ok(o.s, True)) IN IF IsAbrupt(p1) THEN p1 ELSE
  LET p2 == CreateDataThen(Val(o), Str(Units1996), Arrayjclcod4f_22(p1.s, ctx)) IN IF IsAbrupt(p2) THEN p2 ELSE
  Ok(p2.s, Val(o))
Argumentsjclcod4f_24(s, ctx) ==
  LET a1 == Objectjclcod4f_23(s, ctx) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units27658 == <<4588, 55407, 15, 14>>
Calljclcod4f_25(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units4722, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units27658, Val(c), Undefined, Argumentsjclcod4f_24(c.s, ctx), Units4722)
Declarejclcod4f_26(s, ctx) ==
  LET l1 == Ok(s, LocalReference(2, TRUE, Units1764, TRUE)) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), GetValueThen(Calljclcod4f_25(l1.s, ctx))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Memberjclcod4f_27(s, ctx) ==
  LET r == LocalValue(s, 1, Units655) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units1875), TRUE, Empty))
Units27659 == <<4588, 55407, 19, 25>>
Calljclcod4f_28(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_27(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units27659, Val(c).f, Val(c).this, Ok(c.s, <<Str(Units27657)>>), Units17765)
Bodyjclcod4f_2(s, f, ctx, args) ==
  LET bodyCtx == [ctx EXCEPT !.var = ctx.lex] IN
  LET e == GetValueThen(Calljclcod4f_28(s, bodyCtx)) IN IF IsAbrupt(e) THEN e ELSE Abrupt(e.s, Completion("return", Val(e), Empty))
Units27660 == StringUnits("cy.nodes.hierarchicalClustering.attributes")
CodeRecordjclcod4f_2 == [id |-> CodeBasejclcod4f + 2, strict |-> TRUE, kind |-> "normal", length |-> 1, sourceText |-> <<300734575, 227, 246>>, naming |-> [naming |-> "anonymous", sfi |-> <<>>, inferred |-> Units27660], bare |-> TRUE]
Arrowjclcod4f_29(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_2, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Arrayjclcod4f_30(s, ctx) ==
  LET a == ArrayCreate(s, 0, Intrinsic(s, "ArrayPrototype")) IN
  ArrayLiteralThen(Val(a), LET e1 == ArrayElementResult(Val(a), Str(Units333), Arrowjclcod4f_29(a.s, ctx, EmptyStr)) IN IF IsAbrupt(e1) THEN e1 ELSE
  Ok(e1.s, 1))
Objectjclcod4f_31(s, ctx) ==
  LET o == OrdinaryObjectCreate(s, Intrinsic(s, "ObjectPrototype")) IN
  LET p1 == CreateDataThen(Val(o), Str(Units8924), Ok(o.s, Str(Units9144))) IN IF IsAbrupt(p1) THEN p1 ELSE
  LET p2 == CreateDataThen(Val(o), Str(Units9122), LocalValue(p1.s, 1, Units355)) IN IF IsAbrupt(p2) THEN p2 ELSE
  LET p3 == CreateDataThen(Val(o), Str(Units8806), Arrayjclcod4f_30(p2.s, ctx)) IN IF IsAbrupt(p3) THEN p3 ELSE
  Ok(p3.s, Val(o))
Argumentsjclcod4f_32(s, ctx) ==
  LET a1 == Objectjclcod4f_31(s, ctx) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Memberjclcod4f_33(s, ctx) ==
  LET r == LocalValue(s, 2, Units1764) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units1839), TRUE, Empty))
Units27661 == <<4588, 55407, 16, 23>>
Units27662 == StringUnits("cy.nodes")
Calljclcod4f_34(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_33(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units27661, Val(c).f, Val(c).this, Ok(c.s, <<>>), Units27662)
Memberjclcod4f_35(s, ctx) ==
  LET r == GetValueThen(Calljclcod4f_34(s, ctx)) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units4302), TRUE, Empty))
Units27663 == <<4588, 55407, 16, 31>>
Calljclcod4f_36(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_35(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallArgumentsAt(Units27663, Val(c).f, Val(c).this, Argumentsjclcod4f_32(c.s, ctx))
Declarejclcod4f_37(s, ctx) ==
  LET l1 == Ok(s, LocalReference(3, TRUE, Units8837, TRUE)) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), GetValueThen(Calljclcod4f_36(l1.s, ctx))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Assignjclcod4f_38(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units27643, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Ok(t.s, True))
Memberjclcod4f_39(s, ctx) ==
  LET r == LocalValue(s, 3, Units8837) IN IF IsAbrupt(r) THEN r ELSE MemberKeyThen(Val(r), TRUE, Ok(r.s, Num([k |-> "int", neg |-> FALSE, i |-> 0, m |-> <<>>, e |-> 0])))
MemberValuejclcod4f_40(s, ctx, pos) ==
  LET r == GetValueThen(Memberjclcod4f_39(s, ctx)) IN IF IsAbrupt(r) THEN r ELSE PropertyValue(r.s, Val(r), Str(Units121), pos)
Units27664 == <<4588, 55407, 22, 31>>
Argumentsjclcod4f_41(s, ctx) ==
  LET a1 == MemberValuejclcod4f_40(s, ctx, Units27664) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units27665 == <<4588, 55407, 22, 12>>
Calljclcod4f_42(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units72, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units27665, Val(c), Undefined, Argumentsjclcod4f_41(c.s, ctx), Units72)
Assignjclcod4f_43(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units691, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), GetValueThen(Calljclcod4f_42(t.s, ctx)))
Assignjclcod4f_44(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units27644, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Ok(t.s, Str(Units334)))
Statementsjclcod4f_45(s, ctx) ==
  LET q1 == StatementResult(Declarejclcod4f_26(s, ctx), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  LET q2 == StatementResult(Declarejclcod4f_37(q1.s, ctx), Val(q1)) IN IF IsAbrupt(q2) THEN q2 ELSE
  LET q3 == StatementResult(Assignjclcod4f_38(q2.s, ctx), Val(q2)) IN IF IsAbrupt(q3) THEN q3 ELSE
  LET q4 == StatementResult(Assignjclcod4f_43(q3.s, ctx), Val(q3)) IN IF IsAbrupt(q4) THEN q4 ELSE
  StatementResult(Assignjclcod4f_44(q4.s, ctx), Val(q4))
Bodyjclcod4f_1(s, f, ctx, args) ==
  LET bodyCtx == [ctx EXCEPT !.var = ctx.lex] IN
  Statementsjclcod4f_45(s, bodyCtx)
CodeRecordjclcod4f_1 == [id |-> CodeBasejclcod4f + 1, strict |-> TRUE, kind |-> "normal", length |-> 1, sourceText |-> <<300734575, 1, 329>>, naming |-> [naming |-> "static", sfi |-> Units27645, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_46(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_1, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_47(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units27645, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_46(l1.s, ctx, Str(Units27645))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Units27666 == <<4588, 55407, 26, 32>>
Calljclcod4f_48(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units27645, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units27666, Val(c), Undefined, Ok(c.s, <<Num([k |-> "int", neg |-> FALSE, i |-> 0, m |-> <<>>, e |-> 0])>>), Units27645)
CodeRecordjclcod4f_3 == [id |-> CodeBasejclcod4f + 3, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 330, 345>>, naming |-> [naming |-> "static", sfi |-> Units27646, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_49(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_3, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_50(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units27646, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_49(l1.s, ctx, Str(Units27646))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Units27667 == <<4588, 55407, 27, 33>>
Calljclcod4f_51(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units27645, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units27667, Val(c), Undefined, Ok(c.s, <<Num([k |-> "int", neg |-> FALSE, i |-> 1, m |-> <<>>, e |-> 0])>>), Units27645)
CodeRecordjclcod4f_4 == [id |-> CodeBasejclcod4f + 4, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 346, 361>>, naming |-> [naming |-> "static", sfi |-> Units27647, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_52(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_4, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_53(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units27647, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_52(l1.s, ctx, Str(Units27647))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Unaryjclcod4f_54(s, ctx) ==
  UnaryThen("!", IdentifierValue(s, ctx.lex, Units27643, TRUE, <<>>))
Binaryjclcod4f_55(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units691, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE EqualityRightThen(Val(r), "===", IdentifierValue(r.s, ctx.lex, Units27644, TRUE, <<>>))
Logicaljclcod4f_56(s, ctx) ==
  LET r == Unaryjclcod4f_54(s, ctx) IN IF IsAbrupt(r) THEN r ELSE IF ToBooleanValue(Val(r)) THEN r ELSE Binaryjclcod4f_55(r.s, ctx)
CodeRecordjclcod4f_5 == [id |-> CodeBasejclcod4f + 5, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 362, 397>>, naming |-> [naming |-> "static", sfi |-> Units27648, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_57(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_5, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_58(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units27648, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_57(l1.s, ctx, Str(Units27648))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Codejclcod4f_1(s, f, ctx, args) ==
  LET r == Bodyjclcod4f_1([s EXCEPT !.frame = <<Arg(args, 1), Empty, Empty>>], f, ctx, args) IN [r EXCEPT !.s.frame = s.frame]
Codejclcod4f_2(s, f, ctx, args) ==
  LET r == Bodyjclcod4f_2([s EXCEPT !.frame = <<Arg(args, 1)>>], f, ctx, args) IN [r EXCEPT !.s.frame = s.frame]
Codejclcod4f_3(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  LET e == GetValueThen(Calljclcod4f_48(i.s, i.ctx)) IN IF IsAbrupt(e) THEN e ELSE Abrupt(e.s, Completion("return", Val(e), Empty))
Codejclcod4f_4(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  LET e == GetValueThen(Calljclcod4f_51(i.s, i.ctx)) IN IF IsAbrupt(e) THEN e ELSE Abrupt(e.s, Completion("return", Val(e), Empty))
Codejclcod4f_5(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  LET e == Logicaljclcod4f_56(i.s, i.ctx) IN IF IsAbrupt(e) THEN e ELSE Abrupt(e.s, Completion("return", Val(e), Empty))
VARIABLE heap
vars == <<heap>>
Step1(a) ==
  LET s == StepStart(a[1])
      converted == [s |-> s, args |-> <<>>]
  IN FaultActionOf(s, <<117, 110, 99, 117, 116, 84, 114, 101, 101>>, converted, {})
uncutTree == heap' \in ApplyTo(Step1, <<heap>>)
Step2(a) ==
  LET s == StepStart(a[1])
      converted == [s |-> s, args |-> <<>>]
  IN FaultActionOf(s, <<102, 105, 114, 115, 116, 83, 112, 108, 105, 116>>, converted, {})
firstSplit == heap' \in ApplyTo(Step2, <<heap>>)
Check3(a) ==
  LET converted == [s |-> StepStart(a[1]), args |-> <<>>]
  IN HoldsOf(converted.s, <<111, 110, 108, 121, 78, 111, 100, 101, 82, 101, 116, 97, 105, 110, 101, 100>>, converted.args)
onlyNodeRetained == ApplyTo(Check3, <<heap>>)
InitialSet == ApplyTo(InitialStates, InitialState)
Init == heap \in InitialSet
Next == \/ uncutTree
        \/ firstSplit
Spec == /\ Init
        /\ [][Next]_vars
====