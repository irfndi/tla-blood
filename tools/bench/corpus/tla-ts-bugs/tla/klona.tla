---- MODULE ProgramCode ----
EXTENDS ESRuntime, ESCanonical
CodeBasejclcod4f == 3
Units24 == StringUnits("klona")
Units37 == StringUnits("length")
Units72 == StringUnits("buffer")
Units78 == StringUnits("slice")
Units86 == StringUnits("notes")
Units87 == StringUnits("expected")
Units88 == StringUnits("copy")
Units89 == StringUnits("copyAll")
Units90 == StringUnits("keepsSelection")
Declarejclcod4f_2(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units86, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, Str(<<>>))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Declarejclcod4f_3(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units87, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, Str(<<>>))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Units91 == StringUnits("fromFirst")
Conditionaljclcod4f_4(s, ctx) ==
  LET r == LocalValue(s, 1, Units91) IN IF IsAbrupt(r) THEN r ELSE IF ToBooleanValue(Val(r)) THEN Ok(r.s, Num([k |-> "int", neg |-> FALSE, i |-> 0, m |-> <<>>, e |-> 0])) ELSE Ok(r.s, Num([k |-> "int", neg |-> FALSE, i |-> 1, m |-> <<>>, e |-> 0]))
Units92 == StringUnits("start")
Declarejclcod4f_5(s, ctx) ==
  LET l1 == Ok(s, LocalReference(3, TRUE, Units92, TRUE)) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Conditionaljclcod4f_4(l1.s, ctx)) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Arrayjclcod4f_6(s, ctx) ==
  LET a == ArrayCreate(s, 0, Intrinsic(s, "ArrayPrototype")) IN
  ArrayLiteralThen(Val(a), LET e1 == ArrayElementResult(Val(a), Str(<<48>>), Ok(a.s, Num([k |-> "int", neg |-> FALSE, i |-> 60, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(e1) THEN e1 ELSE
  LET e2 == ArrayElementResult(Val(a), Str(<<49>>), Ok(e1.s, Num([k |-> "int", neg |-> FALSE, i |-> 64, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(e2) THEN e2 ELSE
  LET e3 == ArrayElementResult(Val(a), Str(<<50>>), Ok(e2.s, Num([k |-> "int", neg |-> FALSE, i |-> 67, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(e3) THEN e3 ELSE
  Ok(e3.s, 3))
Argumentsjclcod4f_7(s, ctx) ==
  LET a1 == Arrayjclcod4f_6(s, ctx) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units93 == StringUnits("Uint8Array")
Units94 == <<4588, 55407, 8, 15>>
Newjclcod4f_8(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units93, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE NewNamedAt(Units94, Val(r), Argumentsjclcod4f_7(r.s, ctx), Units93)
Units95 == StringUnits("row")
Declarejclcod4f_9(s, ctx) ==
  LET l1 == Ok(s, LocalReference(4, TRUE, Units95, TRUE)) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Newjclcod4f_8(l1.s, ctx)) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
MemberValuejclcod4f_10(s, ctx, pos) ==
  LET r == LocalValue(s, 4, Units95) IN IF IsAbrupt(r) THEN r ELSE PropertyValue(r.s, Val(r), Str(Units72), pos)
Units96 == <<4588, 55407, 9, 37>>
Argumentsjclcod4f_11(s, ctx) ==
  LET a1 == MemberValuejclcod4f_10(s, ctx, Units96) IN IF IsAbrupt(a1) THEN a1 ELSE
  LET a2 == LocalValue(a1.s, 3, Units92) IN IF IsAbrupt(a2) THEN a2 ELSE
  LET a3 == LocalValue(a2.s, 2, Units37) IN IF IsAbrupt(a3) THEN a3 ELSE
  Ok(a3.s, <<Val(a1), Val(a2), Val(a3)>>)
Units97 == StringUnits("DataView")
Units98 == <<4588, 55407, 9, 20>>
Newjclcod4f_12(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units97, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE NewNamedAt(Units98, Val(r), Argumentsjclcod4f_11(r.s, ctx), Units97)
Units99 == StringUnits("selected")
Declarejclcod4f_13(s, ctx) ==
  LET l1 == Ok(s, LocalReference(5, TRUE, Units99, TRUE)) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Newjclcod4f_12(l1.s, ctx)) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Argumentsjclcod4f_14(s, ctx) ==
  LET a1 == LocalValue(s, 5, Units99) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units100 == <<4588, 55407, 10, 17>>
Calljclcod4f_15(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units24, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units100, Val(c), Undefined, Argumentsjclcod4f_14(c.s, ctx), Units24)
Units101 == StringUnits("clone")
Declarejclcod4f_16(s, ctx) ==
  LET l1 == Ok(s, LocalReference(6, TRUE, Units101, TRUE)) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), GetValueThen(Calljclcod4f_15(l1.s, ctx))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
MemberValuejclcod4f_17(s, ctx, pos) ==
  LET r == LocalValue(s, 6, Units101) IN IF IsAbrupt(r) THEN r ELSE PropertyValue(r.s, Val(r), Str(Units72), pos)
Units102 == StringUnits("byteOffset")
MemberValuejclcod4f_18(s, ctx, pos) ==
  LET r == LocalValue(s, 6, Units101) IN IF IsAbrupt(r) THEN r ELSE PropertyValue(r.s, Val(r), Str(Units102), pos)
Units103 == StringUnits("byteLength")
MemberValuejclcod4f_19(s, ctx, pos) ==
  LET r == LocalValue(s, 6, Units101) IN IF IsAbrupt(r) THEN r ELSE PropertyValue(r.s, Val(r), Str(Units103), pos)
Units104 == <<4588, 55407, 11, 32>>
Units105 == <<4588, 55407, 11, 46>>
Units106 == <<4588, 55407, 11, 64>>
Argumentsjclcod4f_20(s, ctx) ==
  LET a1 == MemberValuejclcod4f_17(s, ctx, Units104) IN IF IsAbrupt(a1) THEN a1 ELSE
  LET a2 == MemberValuejclcod4f_18(a1.s, ctx, Units105) IN IF IsAbrupt(a2) THEN a2 ELSE
  LET a3 == MemberValuejclcod4f_19(a2.s, ctx, Units106) IN IF IsAbrupt(a3) THEN a3 ELSE
  Ok(a3.s, <<Val(a1), Val(a2), Val(a3)>>)
Units107 == <<4588, 55407, 11, 11>>
Newjclcod4f_21(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units93, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE NewNamedAt(Units107, Val(r), Argumentsjclcod4f_20(r.s, ctx), Units93)
Units108 == StringUnits("join")
Memberjclcod4f_22(s, ctx) ==
  LET r == Newjclcod4f_21(s, ctx) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units108), TRUE, Empty))
Units109 == <<4588, 55407, 11, 76>>
Units110 == StringUnits(",")
Calljclcod4f_23(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_22(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallArgumentsAt(Units109, Val(c).f, Val(c).this, Ok(c.s, <<Str(Units110)>>))
Assignjclcod4f_24(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units86, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), GetValueThen(Calljclcod4f_23(t.s, ctx)))
Binaryjclcod4f_25(s, ctx) ==
  LET r == LocalValue(s, 3, Units92) IN IF IsAbrupt(r) THEN r ELSE BinaryRightThen(Val(r), "+", LocalValue(r.s, 2, Units37))
Argumentsjclcod4f_26(s, ctx) ==
  LET a1 == LocalValue(s, 3, Units92) IN IF IsAbrupt(a1) THEN a1 ELSE
  LET a2 == Binaryjclcod4f_25(a1.s, ctx) IN IF IsAbrupt(a2) THEN a2 ELSE
  Ok(a2.s, <<Val(a1), Val(a2)>>)
Memberjclcod4f_27(s, ctx) ==
  LET r == LocalValue(s, 4, Units95) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units78), TRUE, Empty))
Units111 == <<4588, 55407, 12, 18>>
Units112 == StringUnits("row.slice")
Calljclcod4f_28(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_27(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units111, Val(c).f, Val(c).this, Argumentsjclcod4f_26(c.s, ctx), Units112)
Memberjclcod4f_29(s, ctx) ==
  LET r == GetValueThen(Calljclcod4f_28(s, ctx)) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units108), TRUE, Empty))
Units113 == <<4588, 55407, 12, 47>>
Calljclcod4f_30(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_29(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallArgumentsAt(Units113, Val(c).f, Val(c).this, Ok(c.s, <<Str(Units110)>>))
Assignjclcod4f_31(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units87, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), GetValueThen(Calljclcod4f_30(t.s, ctx)))
Statementsjclcod4f_32(s, ctx) ==
  LET q1 == StatementResult(Declarejclcod4f_5(s, ctx), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  LET q2 == StatementResult(Declarejclcod4f_9(q1.s, ctx), Val(q1)) IN IF IsAbrupt(q2) THEN q2 ELSE
  LET q3 == StatementResult(Declarejclcod4f_13(q2.s, ctx), Val(q2)) IN IF IsAbrupt(q3) THEN q3 ELSE
  LET q4 == StatementResult(Declarejclcod4f_16(q3.s, ctx), Val(q3)) IN IF IsAbrupt(q4) THEN q4 ELSE
  LET q5 == StatementResult(Assignjclcod4f_24(q4.s, ctx), Val(q4)) IN IF IsAbrupt(q5) THEN q5 ELSE
  StatementResult(Assignjclcod4f_31(q5.s, ctx), Val(q5))
Bodyjclcod4f_1(s, f, ctx, args) ==
  LET bodyCtx == [ctx EXCEPT !.var = ctx.lex] IN
  Statementsjclcod4f_32(s, bodyCtx)
CodeRecordjclcod4f_1 == [id |-> CodeBasejclcod4f + 1, strict |-> TRUE, kind |-> "normal", length |-> 2, sourceText |-> <<300734575, 1, 357>>, naming |-> [naming |-> "static", sfi |-> Units88, inferred |-> Empty], bare |-> TRUE]
Arrowjclcod4f_33(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_1, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_34(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units88, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_33(l1.s, ctx, Str(Units88))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Units114 == <<4588, 55407, 16, 15>>
Newjclcod4f_37(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units93, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE NewNamedAt(Units114, Val(r), Argumentsjclcod4f_7(r.s, ctx), Units93)
Declarejclcod4f_38(s, ctx) ==
  LET l1 == Ok(s, LocalReference(1, TRUE, Units95, TRUE)) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Newjclcod4f_37(l1.s, ctx)) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
MemberValuejclcod4f_39(s, ctx, pos) ==
  LET r == LocalValue(s, 1, Units95) IN IF IsAbrupt(r) THEN r ELSE PropertyValue(r.s, Val(r), Str(Units72), pos)
Units115 == <<4588, 55407, 17, 40>>
Argumentsjclcod4f_40(s, ctx) ==
  LET a1 == MemberValuejclcod4f_39(s, ctx, Units115) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units116 == <<4588, 55407, 17, 23>>
Newjclcod4f_41(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units97, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE NewNamedAt(Units116, Val(r), Argumentsjclcod4f_40(r.s, ctx), Units97)
Argumentsjclcod4f_42(s, ctx) ==
  LET a1 == Newjclcod4f_41(s, ctx) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units117 == <<4588, 55407, 17, 17>>
Calljclcod4f_43(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units24, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units117, Val(c), Undefined, Argumentsjclcod4f_42(c.s, ctx), Units24)
Declarejclcod4f_44(s, ctx) ==
  LET l1 == Ok(s, LocalReference(2, TRUE, Units101, TRUE)) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), GetValueThen(Calljclcod4f_43(l1.s, ctx))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
MemberValuejclcod4f_45(s, ctx, pos) ==
  LET r == LocalValue(s, 2, Units101) IN IF IsAbrupt(r) THEN r ELSE PropertyValue(r.s, Val(r), Str(Units72), pos)
MemberValuejclcod4f_46(s, ctx, pos) ==
  LET r == LocalValue(s, 2, Units101) IN IF IsAbrupt(r) THEN r ELSE PropertyValue(r.s, Val(r), Str(Units102), pos)
MemberValuejclcod4f_47(s, ctx, pos) ==
  LET r == LocalValue(s, 2, Units101) IN IF IsAbrupt(r) THEN r ELSE PropertyValue(r.s, Val(r), Str(Units103), pos)
Units118 == <<4588, 55407, 18, 32>>
Units119 == <<4588, 55407, 18, 46>>
Units120 == <<4588, 55407, 18, 64>>
Argumentsjclcod4f_48(s, ctx) ==
  LET a1 == MemberValuejclcod4f_45(s, ctx, Units118) IN IF IsAbrupt(a1) THEN a1 ELSE
  LET a2 == MemberValuejclcod4f_46(a1.s, ctx, Units119) IN IF IsAbrupt(a2) THEN a2 ELSE
  LET a3 == MemberValuejclcod4f_47(a2.s, ctx, Units120) IN IF IsAbrupt(a3) THEN a3 ELSE
  Ok(a3.s, <<Val(a1), Val(a2), Val(a3)>>)
Units121 == <<4588, 55407, 18, 11>>
Newjclcod4f_49(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units93, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE NewNamedAt(Units121, Val(r), Argumentsjclcod4f_48(r.s, ctx), Units93)
Memberjclcod4f_50(s, ctx) ==
  LET r == Newjclcod4f_49(s, ctx) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units108), TRUE, Empty))
Units122 == <<4588, 55407, 18, 76>>
Calljclcod4f_51(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_50(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallArgumentsAt(Units122, Val(c).f, Val(c).this, Ok(c.s, <<Str(Units110)>>))
Assignjclcod4f_52(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units86, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), GetValueThen(Calljclcod4f_51(t.s, ctx)))
Units123 == StringUnits("60,64,67")
Assignjclcod4f_53(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units87, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Ok(t.s, Str(Units123)))
Statementsjclcod4f_54(s, ctx) ==
  LET q1 == StatementResult(Declarejclcod4f_38(s, ctx), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  LET q2 == StatementResult(Declarejclcod4f_44(q1.s, ctx), Val(q1)) IN IF IsAbrupt(q2) THEN q2 ELSE
  LET q3 == StatementResult(Assignjclcod4f_52(q2.s, ctx), Val(q2)) IN IF IsAbrupt(q3) THEN q3 ELSE
  StatementResult(Assignjclcod4f_53(q3.s, ctx), Val(q3))
Bodyjclcod4f_2(s, f, ctx, args) ==
  LET bodyCtx == [ctx EXCEPT !.var = ctx.lex] IN
  Statementsjclcod4f_54(s, bodyCtx)
CodeRecordjclcod4f_2 == [id |-> CodeBasejclcod4f + 2, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 358, 570>>, naming |-> [naming |-> "static", sfi |-> Units89, inferred |-> Empty], bare |-> TRUE]
Arrowjclcod4f_55(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_2, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_56(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units89, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_55(l1.s, ctx, Str(Units89))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Binaryjclcod4f_57(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units86, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE EqualityRightThen(Val(r), "===", IdentifierValue(r.s, ctx.lex, Units87, TRUE, <<>>))
CodeRecordjclcod4f_3 == [id |-> CodeBasejclcod4f + 3, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 571, 594>>, naming |-> [naming |-> "static", sfi |-> Units90, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_58(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_3, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_59(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units90, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_58(l1.s, ctx, Str(Units90))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Codejclcod4f_1(s, f, ctx, args) ==
  LET r == Bodyjclcod4f_1([s EXCEPT !.frame = <<Arg(args, 1), Arg(args, 2), Empty, Empty, Empty, Empty>>], f, ctx, args) IN [r EXCEPT !.s.frame = s.frame]
Codejclcod4f_2(s, f, ctx, args) ==
  LET r == Bodyjclcod4f_2([s EXCEPT !.frame = <<Empty, Empty>>], f, ctx, args) IN [r EXCEPT !.s.frame = s.frame]
Codejclcod4f_3(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  LET e == Binaryjclcod4f_57(i.s, i.ctx) IN IF IsAbrupt(e) THEN e ELSE Abrupt(e.s, Completion("return", Val(e), Empty))
VARIABLE heap
vars == <<heap>>
Step3(a) ==
  LET s == StepStart(a[1])
      converted == LET e1 == Convert1(s, a[2])
            e2 == Convert2(e1.s, a[3])
        IN [s |-> e2.s, args |-> <<e1.v, e2.v>>]
  IN FaultActionOf(s, <<99, 111, 112, 121>>, converted, {}, a, "copy throws: ", ", at model.ts:6")
copy(fromFirst, length) == heap' \in ApplyTo(Step3, <<heap, fromFirst, length>>)
Step4(a) ==
  LET s == StepStart(a[1])
      converted == [s |-> s, args |-> <<>>]
  IN FaultActionOf(s, <<99, 111, 112, 121, 65, 108, 108>>, converted, {}, a, "copyAll throws: ", ", at model.ts:15")
copyAll == heap' \in ApplyTo(Step4, <<heap>>)
Check5(a) ==
  LET converted == [s |-> StepStart(a[1]), args |-> <<>>]
  IN HoldsOf(converted.s, <<107, 101, 101, 112, 115, 83, 101, 108, 101, 99, 116, 105, 111, 110>>, converted.args)
keepsSelection == ApplyTo(Check5, <<heap>>)
InitialSet == ApplyTo(InitialStates, InitialState)
Init == heap \in InitialSet
Next == \/ \E fromFirst \in BOOLEAN, length \in {1, 2} : copy(fromFirst, length)
        \/ copyAll
Spec == /\ Init
        /\ [][Next]_vars
====