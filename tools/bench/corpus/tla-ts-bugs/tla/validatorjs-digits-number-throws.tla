---- MODULE ProgramCode ----
EXTENDS ESRuntime, ESCanonical
CodeBasejclcod4f == 161
Units176 == StringUnits("constructor")
Units107 == StringUnits("name")
Units344 == StringUnits("passes")
Units349 == StringUnits("String")
Units411 == StringUnits("true")
Units759 == StringUnits("Validator")
Units1076 == StringUnits("tested")
Units1077 == StringUnits("result")
Units1078 == StringUnits("textResult")
Units1079 == StringUnits("didCheckTextDigits")
Units1080 == StringUnits("checkNumericDigits")
Units1081 == StringUnits("checkTextDigits")
Units1082 == StringUnits("validatesNumberDigits")
Declarejclcod4f_2(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units1076, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, False)) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Declarejclcod4f_3(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units1077, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, Str(<<>>))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Declarejclcod4f_4(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units1078, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, Str(<<>>))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Declarejclcod4f_5(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units1079, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, False)) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Assignjclcod4f_6(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units1076, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Ok(t.s, True))
Units1083 == StringUnits("zip")
Objectjclcod4f_7(s, ctx) ==
  LET o == OrdinaryObjectCreate(s, Intrinsic(s, "ObjectPrototype")) IN
  LET p1 == CreateDataThen(Val(o), Str(Units1083), Ok(o.s, Num([k |-> "int", neg |-> FALSE, i |-> 12345, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(p1) THEN p1 ELSE
  Ok(p1.s, Val(o))
Units1084 == StringUnits("digits:5")
Objectjclcod4f_8(s, ctx) ==
  LET o == OrdinaryObjectCreate(s, Intrinsic(s, "ObjectPrototype")) IN
  LET p1 == CreateDataThen(Val(o), Str(Units1083), Ok(o.s, Str(Units1084))) IN IF IsAbrupt(p1) THEN p1 ELSE
  Ok(p1.s, Val(o))
Argumentsjclcod4f_9(s, ctx) ==
  LET a1 == Objectjclcod4f_7(s, ctx) IN IF IsAbrupt(a1) THEN a1 ELSE
  LET a2 == Objectjclcod4f_8(a1.s, ctx) IN IF IsAbrupt(a2) THEN a2 ELSE
  Ok(a2.s, <<Val(a1), Val(a2)>>)
Units1085 == <<4588, 55407, 11, 21>>
Newjclcod4f_10(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units759, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE NewNamedAt(Units1085, Val(r), Argumentsjclcod4f_9(r.s, ctx), Units759)
Memberjclcod4f_11(s, ctx) ==
  LET r == Newjclcod4f_10(s, ctx) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units344), TRUE, Empty))
Units1086 == <<4588, 55407, 11, 72>>
Calljclcod4f_12(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_11(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallArgumentsAt(Units1086, Val(c).f, Val(c).this, Ok(c.s, <<>>))
Argumentsjclcod4f_13(s, ctx) ==
  LET a1 == GetValueThen(Calljclcod4f_12(s, ctx)) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units1087 == <<4588, 55407, 11, 14>>
Calljclcod4f_14(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units349, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units1087, Val(c), Undefined, Argumentsjclcod4f_13(c.s, ctx), Units349)
Assignjclcod4f_15(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units1077, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), GetValueThen(Calljclcod4f_14(t.s, ctx)))
Statementsjclcod4f_16(s, ctx) ==
  StatementResult(Assignjclcod4f_15(s, ctx), Empty)
Units1088 == StringUnits("error")
MemberValuejclcod4f_17(s, ctx, pos) ==
  LET r == LocalValue(s, 1, Units1088) IN IF IsAbrupt(r) THEN r ELSE PropertyValue(r.s, Val(r), Str(Units176), pos)
Units1089 == <<4588, 55407, 13, 20>>
MemberValuejclcod4f_18(s, ctx, pos) ==
  LET r == MemberValuejclcod4f_17(s, ctx, Units1089) IN IF IsAbrupt(r) THEN r ELSE PropertyValue(r.s, Val(r), Str(Units107), pos)
Units1090 == <<4588, 55407, 13, 32>>
Assignjclcod4f_19(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units1077, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), MemberValuejclcod4f_18(t.s, ctx, Units1090))
Statementsjclcod4f_20(s, ctx) ==
  StatementResult(Assignjclcod4f_19(s, ctx), Empty)
Tryjclcod4f_21(s, ctx) ==
  LET r == Statementsjclcod4f_16(s, ctx) IN
  LET c == IF r.c.type = "throw" THEN IF IsExiting(r.s) THEN r ELSE Statementsjclcod4f_20(LocalInitialize(r.s, 1, r.c.value).s, ctx) ELSE r IN
  UpdateEmptyThen(Undefined, c)
Statementsjclcod4f_22(s, ctx) ==
  LET q1 == StatementResult(Assignjclcod4f_6(s, ctx), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  StatementResult(Tryjclcod4f_21(q1.s, ctx), Val(q1))
Bodyjclcod4f_1(s, f, ctx, args) ==
  LET bodyCtx == [ctx EXCEPT !.var = ctx.lex] IN
  Statementsjclcod4f_22(s, bodyCtx)
CodeRecordjclcod4f_1 == [id |-> CodeBasejclcod4f + 1, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 1, 177>>, naming |-> [naming |-> "static", sfi |-> Units1080, inferred |-> Empty], bare |-> TRUE]
Arrowjclcod4f_23(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_1, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_24(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units1080, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_23(l1.s, ctx, Str(Units1080))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Assignjclcod4f_25(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units1079, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Ok(t.s, True))
Units1091 == StringUnits("12345")
Objectjclcod4f_26(s, ctx) ==
  LET o == OrdinaryObjectCreate(s, Intrinsic(s, "ObjectPrototype")) IN
  LET p1 == CreateDataThen(Val(o), Str(Units1083), Ok(o.s, Str(Units1091))) IN IF IsAbrupt(p1) THEN p1 ELSE
  Ok(p1.s, Val(o))
Argumentsjclcod4f_28(s, ctx) ==
  LET a1 == Objectjclcod4f_26(s, ctx) IN IF IsAbrupt(a1) THEN a1 ELSE
  LET a2 == Objectjclcod4f_8(a1.s, ctx) IN IF IsAbrupt(a2) THEN a2 ELSE
  Ok(a2.s, <<Val(a1), Val(a2)>>)
Units1092 == <<4588, 55407, 19, 23>>
Newjclcod4f_29(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units759, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE NewNamedAt(Units1092, Val(r), Argumentsjclcod4f_28(r.s, ctx), Units759)
Memberjclcod4f_30(s, ctx) ==
  LET r == Newjclcod4f_29(s, ctx) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units344), TRUE, Empty))
Units1093 == <<4588, 55407, 19, 76>>
Calljclcod4f_31(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_30(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallArgumentsAt(Units1093, Val(c).f, Val(c).this, Ok(c.s, <<>>))
Argumentsjclcod4f_32(s, ctx) ==
  LET a1 == GetValueThen(Calljclcod4f_31(s, ctx)) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units1094 == <<4588, 55407, 19, 16>>
Calljclcod4f_33(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units349, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units1094, Val(c), Undefined, Argumentsjclcod4f_32(c.s, ctx), Units349)
Assignjclcod4f_34(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units1078, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), GetValueThen(Calljclcod4f_33(t.s, ctx)))
Statementsjclcod4f_35(s, ctx) ==
  LET q1 == StatementResult(Assignjclcod4f_25(s, ctx), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  StatementResult(Assignjclcod4f_34(q1.s, ctx), Val(q1))
CodeRecordjclcod4f_2 == [id |-> CodeBasejclcod4f + 2, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 178, 301>>, naming |-> [naming |-> "static", sfi |-> Units1081, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_36(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_2, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_37(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units1081, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_36(l1.s, ctx, Str(Units1081))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Unaryjclcod4f_38(s, ctx) ==
  UnaryThen("!", IdentifierValue(s, ctx.lex, Units1076, TRUE, <<>>))
Binaryjclcod4f_39(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units1077, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE EqualityRightThen(Val(r), "===", Ok(r.s, Str(Units411)))
Logicaljclcod4f_40(s, ctx) ==
  LET r == Unaryjclcod4f_38(s, ctx) IN IF IsAbrupt(r) THEN r ELSE IF ToBooleanValue(Val(r)) THEN r ELSE Binaryjclcod4f_39(r.s, ctx)
Unaryjclcod4f_41(s, ctx) ==
  UnaryThen("!", IdentifierValue(s, ctx.lex, Units1079, TRUE, <<>>))
Binaryjclcod4f_42(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units1078, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE EqualityRightThen(Val(r), "===", Ok(r.s, Str(Units411)))
Logicaljclcod4f_43(s, ctx) ==
  LET r == Unaryjclcod4f_41(s, ctx) IN IF IsAbrupt(r) THEN r ELSE IF ToBooleanValue(Val(r)) THEN r ELSE Binaryjclcod4f_42(r.s, ctx)
Logicaljclcod4f_44(s, ctx) ==
  LET r == Logicaljclcod4f_40(s, ctx) IN IF IsAbrupt(r) THEN r ELSE IF ~ToBooleanValue(Val(r)) THEN r ELSE Logicaljclcod4f_43(r.s, ctx)
CodeRecordjclcod4f_3 == [id |-> CodeBasejclcod4f + 3, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 302, 389>>, naming |-> [naming |-> "static", sfi |-> Units1082, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_45(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_3, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_46(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units1082, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_45(l1.s, ctx, Str(Units1082))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Codejclcod4f_1(s, f, ctx, args) ==
  LET r == Bodyjclcod4f_1([s EXCEPT !.frame = <<Empty>>], f, ctx, args) IN [r EXCEPT !.s.frame = s.frame]
Codejclcod4f_2(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  Statementsjclcod4f_35(i.s, i.ctx)
Codejclcod4f_3(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  LET e == Logicaljclcod4f_44(i.s, i.ctx) IN IF IsAbrupt(e) THEN e ELSE Abrupt(e.s, Completion("return", Val(e), Empty))
VARIABLE heap
vars == <<heap>>
Step1(a) ==
  LET s == StepStart(a[1])
      converted == [s |-> s, args |-> <<>>]
  IN FaultActionOf(s, <<99, 104, 101, 99, 107, 78, 117, 109, 101, 114, 105, 99, 68, 105, 103, 105, 116, 115>>, converted, {}, a, "checkNumericDigits throws: ", ", at model.ts:8")
checkNumericDigits == heap' \in ApplyTo(Step1, <<heap>>)
Step2(a) ==
  LET s == StepStart(a[1])
      converted == [s |-> s, args |-> <<>>]
  IN FaultActionOf(s, <<99, 104, 101, 99, 107, 84, 101, 120, 116, 68, 105, 103, 105, 116, 115>>, converted, {}, a, "checkTextDigits throws: ", ", at model.ts:17")
checkTextDigits == heap' \in ApplyTo(Step2, <<heap>>)
Check3(a) ==
  LET converted == [s |-> StepStart(a[1]), args |-> <<>>]
  IN HoldsOf(converted.s, <<118, 97, 108, 105, 100, 97, 116, 101, 115, 78, 117, 109, 98, 101, 114, 68, 105, 103, 105, 116, 115>>, converted.args)
validatesNumberDigits == ApplyTo(Check3, <<heap>>)
InitialSet == ApplyTo(InitialStates, InitialState)
Init == heap \in InitialSet
Next == \/ checkNumericDigits
        \/ checkTextDigits
Spec == /\ Init
        /\ [][Next]_vars
====