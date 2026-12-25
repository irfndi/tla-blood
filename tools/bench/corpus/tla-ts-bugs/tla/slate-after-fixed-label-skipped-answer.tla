---- MODULE ProgramCode ----
EXTENDS ESRuntime, ESCanonical
CodeBasejclcod4f == 574
Units17 == StringUnits("editor")
Units28 == StringUnits("join")
Units43 == StringUnits("undefined")
Units96 == StringUnits("0")
Units97 == StringUnits("1")
Units129 == StringUnits("node")
Units181 == StringUnits("editor.isSelectable")
Units182 == StringUnits("point")
Units251 == StringUnits("text")
Units363 == StringUnits("after")
Units435 == StringUnits("createEditor")
Units557 == StringUnits("type")
Units729 == StringUnits("children")
Arraynve86xys_2611(s, ctx) ==
  LET a == ArrayCreate(s, 0, Intrinsic(s, "ArrayPrototype")) IN
  ArrayLiteralThen(Val(a), LET e1 == ArrayElementResult(Val(a), Str(Units96), Ok(a.s, Num([k |-> "int", neg |-> FALSE, i |-> 0, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(e1) THEN e1 ELSE
  Ok(e1.s, 1))
Membernve86xys_3817(s, ctx) ==
  LET r == LocalValue(s, 1, Units17) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units179), TRUE, Empty))
Units1398 == StringUnits("result")
MemberValuenve86xys_7105(s, ctx, pos) ==
  LET r == LocalValue(s, 2, Units182) IN IF IsAbrupt(r) THEN r ELSE PropertyValue(r.s, Val(r), Str(Units163), pos)
MemberValuenve86xys_8448(s, ctx, pos) ==
  LET r == LocalValue(s, 2, Units182) IN IF IsAbrupt(r) THEN r ELSE PropertyValue(r.s, Val(r), Str(Units27), pos)
Objectnve86xys_8760(s, ctx) ==
  LET o == OrdinaryObjectCreate(s, Intrinsic(s, "ObjectPrototype")) IN
  LET p1 == CreateDataThen(Val(o), Str(Units729), Arraynve86xys_8759(o.s, ctx)) IN IF IsAbrupt(p1) THEN p1 ELSE
  Ok(p1.s, Val(o))
Units3909 == StringUnits("Editor")
Units3911 == StringUnits("tested")
Units3912 == StringUnits("expected")
Units3913 == StringUnits("check")
Units3914 == StringUnits("fixedLabel")
Units3915 == StringUnits("editableLabel")
Units3916 == StringUnits("reachesAnswer")
Declarejclcod4f_2(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units3911, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, False)) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Declarejclcod4f_3(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units1398, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, Str(<<>>))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Declarejclcod4f_4(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units3912, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, Str(<<>>))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Units3917 == <<4588, 55407, 8, 18>>
Calljclcod4f_5(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units435, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units3917, Val(c), Undefined, Ok(c.s, <<>>), Units435)
Declarejclcod4f_6(s, ctx) ==
  LET l1 == Ok(s, LocalReference(1, TRUE, Units17, TRUE)) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), GetValueThen(Calljclcod4f_5(l1.s, ctx))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Memberjclcod4f_7(s, ctx) ==
  LET r == LocalValue(s, 1, Units17) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units729), TRUE, Empty))
Units3918 == StringUnits("Name")
Objectjclcod4f_8(s, ctx) ==
  LET o == OrdinaryObjectCreate(s, Intrinsic(s, "ObjectPrototype")) IN
  LET p1 == CreateDataThen(Val(o), Str(Units251), Ok(o.s, Str(Units3918))) IN IF IsAbrupt(p1) THEN p1 ELSE
  Ok(p1.s, Val(o))
Arrayjclcod4f_9(s, ctx) ==
  LET a == ArrayCreate(s, 0, Intrinsic(s, "ArrayPrototype")) IN
  ArrayLiteralThen(Val(a), LET e1 == ArrayElementResult(Val(a), Str(Units96), Objectjclcod4f_8(a.s, ctx)) IN IF IsAbrupt(e1) THEN e1 ELSE
  Ok(e1.s, 1))
Units3919 == StringUnits("label")
Objectjclcod4f_10(s, ctx) ==
  LET o == OrdinaryObjectCreate(s, Intrinsic(s, "ObjectPrototype")) IN
  LET p1 == CreateDataThen(Val(o), Str(Units557), Ok(o.s, Str(Units3919))) IN IF IsAbrupt(p1) THEN p1 ELSE
  LET p2 == CreateDataThen(Val(o), Str(Units729), Arrayjclcod4f_9(p1.s, ctx)) IN IF IsAbrupt(p2) THEN p2 ELSE
  Ok(p2.s, Val(o))
Arrayjclcod4f_14(s, ctx) ==
  LET a == ArrayCreate(s, 0, Intrinsic(s, "ArrayPrototype")) IN
  ArrayLiteralThen(Val(a), LET e1 == ArrayElementResult(Val(a), Str(Units96), Objectjclcod4f_10(a.s, ctx)) IN IF IsAbrupt(e1) THEN e1 ELSE
  LET e2 == ArrayElementResult(Val(a), Str(Units97), Objectnve86xys_8760(e1.s, ctx)) IN IF IsAbrupt(e2) THEN e2 ELSE
  Ok(e2.s, 2))
Assignjclcod4f_15(s, ctx) ==
  LET t == Memberjclcod4f_7(s, ctx) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Arrayjclcod4f_14(t.s, ctx))
Units3920 == StringUnits("skipLabel")
Unaryjclcod4f_17(s, ctx) ==
  UnaryThen("!", IdentifierValue(s, ctx.lex, Units3920, TRUE, <<>>))
MemberValuejclcod4f_18(s, ctx, pos) ==
  LET r == LocalValue(s, 1, Units129) IN IF IsAbrupt(r) THEN r ELSE PropertyValue(r.s, Val(r), Str(Units557), pos)
Units3921 == <<4588, 55407, 13, 52>>
Binaryjclcod4f_19(s, ctx) ==
  LET r == MemberValuejclcod4f_18(s, ctx, Units3921) IN IF IsAbrupt(r) THEN r ELSE EqualityRightThen(Val(r), "!==", Ok(r.s, Str(Units3919)))
Logicaljclcod4f_20(s, ctx) ==
  LET r == Unaryjclcod4f_17(s, ctx) IN IF IsAbrupt(r) THEN r ELSE IF ToBooleanValue(Val(r)) THEN r ELSE Binaryjclcod4f_19(r.s, ctx)
Bodyjclcod4f_2(s, f, ctx, args) ==
  LET bodyCtx == [ctx EXCEPT !.var = ctx.lex] IN
  LET e == Logicaljclcod4f_20(s, bodyCtx) IN IF IsAbrupt(e) THEN e ELSE Abrupt(e.s, Completion("return", Val(e), Empty))
CodeRecordjclcod4f_2 == [id |-> CodeBasejclcod4f + 2, strict |-> TRUE, kind |-> "normal", length |-> 1, sourceText |-> <<300734575, 197, 239>>, naming |-> [naming |-> "anonymous", sfi |-> <<>>, inferred |-> Units181], bare |-> TRUE]
Arrowjclcod4f_21(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_2, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Assignjclcod4f_22(s, ctx) ==
  LET t == Membernve86xys_3817(s, ctx) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Arrowjclcod4f_21(t.s, ctx, EmptyStr))
Argumentsjclcod4f_24(s, ctx) ==
  LET a1 == LocalValue(s, 1, Units17) IN IF IsAbrupt(a1) THEN a1 ELSE
  LET a2 == Arraynve86xys_2611(a1.s, ctx) IN IF IsAbrupt(a2) THEN a2 ELSE
  Ok(a2.s, <<Val(a1), Val(a2)>>)
Memberjclcod4f_25(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units3909, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units363), TRUE, Empty))
Units3922 == <<4588, 55407, 14, 24>>
Units3923 == StringUnits("Editor.after")
Calljclcod4f_26(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_25(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units3922, Val(c).f, Val(c).this, Argumentsjclcod4f_24(c.s, ctx), Units3923)
Declarejclcod4f_27(s, ctx) ==
  LET l1 == Ok(s, LocalReference(2, TRUE, Units182, TRUE)) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), GetValueThen(Calljclcod4f_26(l1.s, ctx))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Assignjclcod4f_28(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units3911, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Ok(t.s, True))
Units3924 == <<4588, 55407, 16, 26>>
Memberjclcod4f_30(s, ctx) ==
  LET r == MemberValuenve86xys_8448(s, ctx, Units3924) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units28), TRUE, Empty))
Units3925 == <<4588, 55407, 16, 31>>
Units3926 == StringUnits(".")
Units3927 == StringUnits("point.path.join")
Calljclcod4f_31(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_30(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units3925, Val(c).f, Val(c).this, Ok(c.s, <<Str(Units3926)>>), Units3927)
Units3928 == StringUnits("/")
Binaryjclcod4f_32(s, ctx) ==
  LET r == GetValueThen(Calljclcod4f_31(s, ctx)) IN IF IsAbrupt(r) THEN r ELSE BinaryRightThen(Val(r), "+", Ok(r.s, Str(Units3928)))
Units3929 == <<4588, 55407, 16, 62>>
Argumentsjclcod4f_34(s, ctx) ==
  LET a1 == MemberValuenve86xys_7105(s, ctx, Units3929) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units3930 == StringUnits("String")
Units3931 == <<4588, 55407, 16, 49>>
Calljclcod4f_35(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units3930, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units3931, Val(c), Undefined, Argumentsjclcod4f_34(c.s, ctx), Units3930)
Binaryjclcod4f_36(s, ctx) ==
  LET r == Binaryjclcod4f_32(s, ctx) IN IF IsAbrupt(r) THEN r ELSE BinaryRightThen(Val(r), "+", GetValueThen(Calljclcod4f_35(r.s, ctx)))
Conditionaljclcod4f_37(s, ctx) ==
  LET r == LocalValue(s, 2, Units182) IN IF IsAbrupt(r) THEN r ELSE IF ToBooleanValue(Val(r)) THEN Binaryjclcod4f_36(r.s, ctx) ELSE Ok(r.s, Str(Units43))
Assignjclcod4f_38(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units1398, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Conditionaljclcod4f_37(t.s, ctx))
Units3932 == StringUnits("1.0/0")
Assignjclcod4f_39(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units3912, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Ok(t.s, Str(Units3932)))
Statementsjclcod4f_40(s, ctx) ==
  LET q1 == StatementResult(Declarejclcod4f_6(s, ctx), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  LET q2 == StatementResult(Assignjclcod4f_15(q1.s, ctx), Val(q1)) IN IF IsAbrupt(q2) THEN q2 ELSE
  LET q3 == StatementResult(Assignjclcod4f_22(q2.s, ctx), Val(q2)) IN IF IsAbrupt(q3) THEN q3 ELSE
  LET q4 == StatementResult(Declarejclcod4f_27(q3.s, ctx), Val(q3)) IN IF IsAbrupt(q4) THEN q4 ELSE
  LET q5 == StatementResult(Assignjclcod4f_28(q4.s, ctx), Val(q4)) IN IF IsAbrupt(q5) THEN q5 ELSE
  LET q6 == StatementResult(Assignjclcod4f_38(q5.s, ctx), Val(q5)) IN IF IsAbrupt(q6) THEN q6 ELSE
  StatementResult(Assignjclcod4f_39(q6.s, ctx), Val(q6))
Bodyjclcod4f_1(s, f, ctx, args) ==
  LET env == ctx.lex s1 == CreateBindings(s, env, <<Units3920>>, TRUE, FALSE) IN
  LET b1 == InitializeBoundName(s1, [ctx EXCEPT !.lex = env], Units3920, Arg(args, 1), env, TRUE) IN IF IsAbrupt(b1) THEN b1 ELSE
  LET varEnv == env s4 == CreateVarBindings(b1.s, env, <<>>, env, FALSE, {}) IN
  LET bodyCtx == [ctx EXCEPT !.lex = varEnv, !.var = varEnv] IN
  LET s6 == CreateLexicalDeclarations(s4, varEnv, <<[names |-> <<>>, isConst |-> TRUE], [names |-> <<>>, isConst |-> TRUE]>>, 1) IN
  Statementsjclcod4f_40(s6, bodyCtx)
CodeRecordjclcod4f_1 == [id |-> CodeBasejclcod4f + 1, strict |-> TRUE, kind |-> "normal", length |-> 1, sourceText |-> <<300734575, 1, 408>>, naming |-> [naming |-> "static", sfi |-> Units3913, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_41(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_1, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_42(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units3913, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_41(l1.s, ctx, Str(Units3913))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Units3933 == <<4588, 55407, 21, 3>>
Calljclcod4f_43(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units3913, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units3933, Val(c), Undefined, Ok(c.s, <<True>>), Units3913)
Statementsjclcod4f_44(s, ctx) ==
  StatementResult(GetValueThen(Calljclcod4f_43(s, ctx)), Empty)
CodeRecordjclcod4f_3 == [id |-> CodeBasejclcod4f + 3, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 409, 432>>, naming |-> [naming |-> "static", sfi |-> Units3914, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_45(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_3, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_46(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units3914, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_45(l1.s, ctx, Str(Units3914))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Units3934 == <<4588, 55407, 25, 3>>
Calljclcod4f_47(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units3913, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units3934, Val(c), Undefined, Ok(c.s, <<False>>), Units3913)
Statementsjclcod4f_48(s, ctx) ==
  StatementResult(GetValueThen(Calljclcod4f_47(s, ctx)), Empty)
CodeRecordjclcod4f_4 == [id |-> CodeBasejclcod4f + 4, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 433, 457>>, naming |-> [naming |-> "static", sfi |-> Units3915, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_49(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_4, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_50(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units3915, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_49(l1.s, ctx, Str(Units3915))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Unaryjclcod4f_51(s, ctx) ==
  UnaryThen("!", IdentifierValue(s, ctx.lex, Units3911, TRUE, <<>>))
Binaryjclcod4f_52(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units1398, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE EqualityRightThen(Val(r), "===", IdentifierValue(r.s, ctx.lex, Units3912, TRUE, <<>>))
Logicaljclcod4f_53(s, ctx) ==
  LET r == Unaryjclcod4f_51(s, ctx) IN IF IsAbrupt(r) THEN r ELSE IF ToBooleanValue(Val(r)) THEN r ELSE Binaryjclcod4f_52(r.s, ctx)
CodeRecordjclcod4f_5 == [id |-> CodeBasejclcod4f + 5, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 458, 493>>, naming |-> [naming |-> "static", sfi |-> Units3916, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_54(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_5, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_55(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units3916, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_54(l1.s, ctx, Str(Units3916))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Codejclcod4f_1(s, f, ctx, args) ==
  LET r == Bodyjclcod4f_1([s EXCEPT !.frame = <<Empty, Empty>>], f, ctx, args) IN [r EXCEPT !.s.frame = s.frame]
Codejclcod4f_2(s, f, ctx, args) ==
  LET r == Bodyjclcod4f_2([s EXCEPT !.frame = <<Arg(args, 1)>>], f, ctx, args) IN [r EXCEPT !.s.frame = s.frame]
Codejclcod4f_3(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  Statementsjclcod4f_44(i.s, i.ctx)
Codejclcod4f_4(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  Statementsjclcod4f_48(i.s, i.ctx)
Codejclcod4f_5(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  LET e == Logicaljclcod4f_53(i.s, i.ctx) IN IF IsAbrupt(e) THEN e ELSE Abrupt(e.s, Completion("return", Val(e), Empty))
VARIABLE heap
vars == <<heap>>
Step1(a) ==
  LET s == StepStart(a[1])
      converted == [s |-> s, args |-> <<>>]
  IN FaultActionOf(s, <<102, 105, 120, 101, 100, 76, 97, 98, 101, 108>>, converted, {})
fixedLabel == heap' \in ApplyTo(Step1, <<heap>>)
Step2(a) ==
  LET s == StepStart(a[1])
      converted == [s |-> s, args |-> <<>>]
  IN FaultActionOf(s, <<101, 100, 105, 116, 97, 98, 108, 101, 76, 97, 98, 101, 108>>, converted, {})
editableLabel == heap' \in ApplyTo(Step2, <<heap>>)
Check3(a) ==
  LET converted == [s |-> StepStart(a[1]), args |-> <<>>]
  IN HoldsOf(converted.s, <<114, 101, 97, 99, 104, 101, 115, 65, 110, 115, 119, 101, 114>>, converted.args)
reachesAnswer == ApplyTo(Check3, <<heap>>)
InitialSet == ApplyTo(InitialStates, InitialState)
Init == heap \in InitialSet
Next == \/ fixedLabel
        \/ editableLabel
Spec == /\ Init
        /\ [][Next]_vars
====