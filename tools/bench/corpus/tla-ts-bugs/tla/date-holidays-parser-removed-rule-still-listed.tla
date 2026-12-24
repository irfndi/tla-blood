---- MODULE ProgramCode ----
EXTENDS ESRuntime, ESCanonical
CodeBasejclcod4f == 210
Units23 == StringUnits("join")
Units25 == StringUnits("0")
Units94 == StringUnits("day")
Units143 == StringUnits("map")
Units218 == StringUnits("calendar")
Objectnve86xys_435(s, ctx) ==
  LET o == OrdinaryObjectCreate(s, Intrinsic(s, "ObjectPrototype")) IN
  Ok(o.s, Val(o))
Units284 == StringUnits("Holidays")
Units614 == StringUnits("holidays")
Units662 == StringUnits("langs")
Units721 == StringUnits("getRules")
Units726 == StringUnits("days")
Units1067 == StringUnits("rule")
Units1712 == StringUnits("setHoliday")
Units1759 == StringUnits("unsetRule")
Units1788 == StringUnits("en")
Units1825 == StringUnits("tested")
Units1826 == StringUnits("listed")
Units1827 == StringUnits("expected")
Units1828 == StringUnits("removeChristmasEve")
Units1829 == StringUnits("keepBoth")
Units1830 == StringUnits("availableRules")
Declarejclcod4f_2(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units1825, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, False)) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Declarejclcod4f_3(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units1826, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, Str(<<>>))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Declarejclcod4f_4(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units1827, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, Str(<<>>))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Arrayjclcod4f_5(s, ctx) ==
  LET a == ArrayCreate(s, 0, Intrinsic(s, "ArrayPrototype")) IN
  ArrayLiteralThen(Val(a), LET e1 == ArrayElementResult(Val(a), Str(Units25), Ok(a.s, Str(Units1788))) IN IF IsAbrupt(e1) THEN e1 ELSE
  Ok(e1.s, 1))
Objectjclcod4f_7(s, ctx) ==
  LET o == OrdinaryObjectCreate(s, Intrinsic(s, "ObjectPrototype")) IN
  LET p1 == CreateDataThen(Val(o), Str(Units662), Arrayjclcod4f_5(o.s, ctx)) IN IF IsAbrupt(p1) THEN p1 ELSE
  LET p2 == CreateDataThen(Val(o), Str(Units726), Objectnve86xys_435(p1.s, ctx)) IN IF IsAbrupt(p2) THEN p2 ELSE
  Ok(p2.s, Val(o))
Units1831 == StringUnits("US")
Objectjclcod4f_8(s, ctx) ==
  LET o == OrdinaryObjectCreate(s, Intrinsic(s, "ObjectPrototype")) IN
  LET p1 == CreateDataThen(Val(o), Str(Units1831), Objectjclcod4f_7(o.s, ctx)) IN IF IsAbrupt(p1) THEN p1 ELSE
  Ok(p1.s, Val(o))
Objectjclcod4f_9(s, ctx) ==
  LET o == OrdinaryObjectCreate(s, Intrinsic(s, "ObjectPrototype")) IN
  LET p1 == CreateDataThen(Val(o), Str(Units614), Objectjclcod4f_8(o.s, ctx)) IN IF IsAbrupt(p1) THEN p1 ELSE
  Ok(p1.s, Val(o))
Argumentsjclcod4f_10(s, ctx) ==
  LET a1 == Objectjclcod4f_9(s, ctx) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1), Str(Units1831)>>)
Units1832 == <<4588, 55407, 8, 20>>
Newjclcod4f_11(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units284, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE NewNamedAt(Units1832, Val(r), Argumentsjclcod4f_10(r.s, ctx), Units284)
Declarejclcod4f_12(s, ctx) ==
  LET l1 == Ok(s, LocalReference(1, TRUE, Units218, TRUE)) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Newjclcod4f_11(l1.s, ctx)) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Memberjclcod4f_13(s, ctx) ==
  LET r == LocalValue(s, 1, Units218) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units1712), TRUE, Empty))
Units1833 == <<4588, 55407, 9, 12>>
Units1834 == StringUnits("12-24")
Units1835 == StringUnits("Christmas Eve")
Units1836 == StringUnits("calendar.setHoliday")
Calljclcod4f_14(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_13(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units1833, Val(c).f, Val(c).this, Ok(c.s, <<Str(Units1834), Str(Units1835)>>), Units1836)
Units1837 == <<4588, 55407, 10, 12>>
Units1838 == StringUnits("12-25")
Units1839 == StringUnits("Christmas Day")
Calljclcod4f_16(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_13(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units1837, Val(c).f, Val(c).this, Ok(c.s, <<Str(Units1838), Str(Units1839)>>), Units1836)
Memberjclcod4f_17(s, ctx) ==
  LET r == LocalValue(s, 1, Units218) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units1759), TRUE, Empty))
Units1840 == <<4588, 55407, 11, 12>>
Units1841 == StringUnits("calendar.unsetRule")
Calljclcod4f_18(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_17(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units1840, Val(c).f, Val(c).this, Ok(c.s, <<Str(Units1834)>>), Units1841)
Assignjclcod4f_19(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units1825, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Ok(t.s, True))
MemberValuejclcod4f_20(s, ctx, pos) ==
  LET r == LocalValue(s, 1, Units94) IN IF IsAbrupt(r) THEN r ELSE PropertyValue(r.s, Val(r), Str(Units1067), pos)
Units1842 == <<4588, 55407, 13, 47>>
Bodyjclcod4f_2(s, f, ctx, args) ==
  LET bodyCtx == [ctx EXCEPT !.var = ctx.lex] IN
  LET e == MemberValuejclcod4f_20(s, bodyCtx, Units1842) IN IF IsAbrupt(e) THEN e ELSE Abrupt(e.s, Completion("return", Val(e), Empty))
CodeRecordjclcod4f_2 == [id |-> CodeBasejclcod4f + 2, strict |-> TRUE, kind |-> "normal", length |-> 1, sourceText |-> <<300734575, 280, 294>>, naming |-> [naming |-> "anonymous", sfi |-> <<>>, inferred |-> <<>>], bare |-> TRUE]
Arrowjclcod4f_21(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_2, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Argumentsjclcod4f_22(s, ctx) ==
  LET a1 == Arrowjclcod4f_21(s, ctx, EmptyStr) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Memberjclcod4f_23(s, ctx) ==
  LET r == LocalValue(s, 1, Units218) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units721), TRUE, Empty))
Units1843 == <<4588, 55407, 13, 21>>
Units1844 == StringUnits("calendar.getRules")
Calljclcod4f_24(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_23(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units1843, Val(c).f, Val(c).this, Ok(c.s, <<>>), Units1844)
Memberjclcod4f_25(s, ctx) ==
  LET r == GetValueThen(Calljclcod4f_24(s, ctx)) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units143), TRUE, Empty))
Units1845 == <<4588, 55407, 13, 32>>
Calljclcod4f_26(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_25(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallArgumentsAt(Units1845, Val(c).f, Val(c).this, Argumentsjclcod4f_22(c.s, ctx))
Memberjclcod4f_27(s, ctx) ==
  LET r == GetValueThen(Calljclcod4f_26(s, ctx)) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units23), TRUE, Empty))
Units1846 == <<4588, 55407, 13, 53>>
Units1847 == StringUnits(",")
Calljclcod4f_28(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_27(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallArgumentsAt(Units1846, Val(c).f, Val(c).this, Ok(c.s, <<Str(Units1847)>>))
Assignjclcod4f_29(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units1826, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), GetValueThen(Calljclcod4f_28(t.s, ctx)))
Assignjclcod4f_30(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units1827, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Ok(t.s, Str(Units1838)))
Statementsjclcod4f_31(s, ctx) ==
  LET q1 == StatementResult(Declarejclcod4f_12(s, ctx), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  LET q2 == StatementResult(GetValueThen(Calljclcod4f_14(q1.s, ctx)), Val(q1)) IN IF IsAbrupt(q2) THEN q2 ELSE
  LET q3 == StatementResult(GetValueThen(Calljclcod4f_16(q2.s, ctx)), Val(q2)) IN IF IsAbrupt(q3) THEN q3 ELSE
  LET q4 == StatementResult(GetValueThen(Calljclcod4f_18(q3.s, ctx)), Val(q3)) IN IF IsAbrupt(q4) THEN q4 ELSE
  LET q5 == StatementResult(Assignjclcod4f_19(q4.s, ctx), Val(q4)) IN IF IsAbrupt(q5) THEN q5 ELSE
  LET q6 == StatementResult(Assignjclcod4f_29(q5.s, ctx), Val(q5)) IN IF IsAbrupt(q6) THEN q6 ELSE
  StatementResult(Assignjclcod4f_30(q6.s, ctx), Val(q6))
Bodyjclcod4f_1(s, f, ctx, args) ==
  LET bodyCtx == [ctx EXCEPT !.var = ctx.lex] IN
  Statementsjclcod4f_31(s, bodyCtx)
CodeRecordjclcod4f_1 == [id |-> CodeBasejclcod4f + 1, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 1, 330>>, naming |-> [naming |-> "static", sfi |-> Units1828, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_32(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_1, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_33(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units1828, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_32(l1.s, ctx, Str(Units1828))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Units1848 == <<4588, 55407, 18, 20>>
Newjclcod4f_40(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units284, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE NewNamedAt(Units1848, Val(r), Argumentsjclcod4f_10(r.s, ctx), Units284)
Declarejclcod4f_41(s, ctx) ==
  LET l1 == Ok(s, LocalReference(1, TRUE, Units218, TRUE)) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Newjclcod4f_40(l1.s, ctx)) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Units1849 == <<4588, 55407, 19, 12>>
Calljclcod4f_43(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_13(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units1849, Val(c).f, Val(c).this, Ok(c.s, <<Str(Units1834), Str(Units1835)>>), Units1836)
Units1850 == <<4588, 55407, 20, 12>>
Calljclcod4f_45(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_13(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units1850, Val(c).f, Val(c).this, Ok(c.s, <<Str(Units1838), Str(Units1839)>>), Units1836)
Units1851 == <<4588, 55407, 22, 47>>
Bodyjclcod4f_4(s, f, ctx, args) ==
  LET bodyCtx == [ctx EXCEPT !.var = ctx.lex] IN
  LET e == MemberValuejclcod4f_20(s, bodyCtx, Units1851) IN IF IsAbrupt(e) THEN e ELSE Abrupt(e.s, Completion("return", Val(e), Empty))
CodeRecordjclcod4f_4 == [id |-> CodeBasejclcod4f + 4, strict |-> TRUE, kind |-> "normal", length |-> 1, sourceText |-> <<300734575, 579, 593>>, naming |-> [naming |-> "anonymous", sfi |-> <<>>, inferred |-> <<>>], bare |-> TRUE]
Arrowjclcod4f_48(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_4, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Argumentsjclcod4f_49(s, ctx) ==
  LET a1 == Arrowjclcod4f_48(s, ctx, EmptyStr) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units1852 == <<4588, 55407, 22, 21>>
Calljclcod4f_51(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_23(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units1852, Val(c).f, Val(c).this, Ok(c.s, <<>>), Units1844)
Memberjclcod4f_52(s, ctx) ==
  LET r == GetValueThen(Calljclcod4f_51(s, ctx)) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units143), TRUE, Empty))
Units1853 == <<4588, 55407, 22, 32>>
Calljclcod4f_53(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_52(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallArgumentsAt(Units1853, Val(c).f, Val(c).this, Argumentsjclcod4f_49(c.s, ctx))
Memberjclcod4f_54(s, ctx) ==
  LET r == GetValueThen(Calljclcod4f_53(s, ctx)) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units23), TRUE, Empty))
Units1854 == <<4588, 55407, 22, 53>>
Calljclcod4f_55(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_54(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallArgumentsAt(Units1854, Val(c).f, Val(c).this, Ok(c.s, <<Str(Units1847)>>))
Assignjclcod4f_56(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units1826, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), GetValueThen(Calljclcod4f_55(t.s, ctx)))
Units1855 == StringUnits("12-24,12-25")
Assignjclcod4f_57(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units1827, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Ok(t.s, Str(Units1855)))
Statementsjclcod4f_58(s, ctx) ==
  LET q1 == StatementResult(Declarejclcod4f_41(s, ctx), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  LET q2 == StatementResult(GetValueThen(Calljclcod4f_43(q1.s, ctx)), Val(q1)) IN IF IsAbrupt(q2) THEN q2 ELSE
  LET q3 == StatementResult(GetValueThen(Calljclcod4f_45(q2.s, ctx)), Val(q2)) IN IF IsAbrupt(q3) THEN q3 ELSE
  LET q4 == StatementResult(Assignjclcod4f_19(q3.s, ctx), Val(q3)) IN IF IsAbrupt(q4) THEN q4 ELSE
  LET q5 == StatementResult(Assignjclcod4f_56(q4.s, ctx), Val(q4)) IN IF IsAbrupt(q5) THEN q5 ELSE
  StatementResult(Assignjclcod4f_57(q5.s, ctx), Val(q5))
Bodyjclcod4f_3(s, f, ctx, args) ==
  LET bodyCtx == [ctx EXCEPT !.var = ctx.lex] IN
  Statementsjclcod4f_58(s, bodyCtx)
CodeRecordjclcod4f_3 == [id |-> CodeBasejclcod4f + 3, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 331, 635>>, naming |-> [naming |-> "static", sfi |-> Units1829, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_59(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_3, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_60(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units1829, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_59(l1.s, ctx, Str(Units1829))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Unaryjclcod4f_61(s, ctx) ==
  UnaryThen("!", IdentifierValue(s, ctx.lex, Units1825, TRUE, <<>>))
Binaryjclcod4f_62(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units1826, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE EqualityRightThen(Val(r), "===", IdentifierValue(r.s, ctx.lex, Units1827, TRUE, <<>>))
Logicaljclcod4f_63(s, ctx) ==
  LET r == Unaryjclcod4f_61(s, ctx) IN IF IsAbrupt(r) THEN r ELSE IF ToBooleanValue(Val(r)) THEN r ELSE Binaryjclcod4f_62(r.s, ctx)
CodeRecordjclcod4f_5 == [id |-> CodeBasejclcod4f + 5, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 636, 671>>, naming |-> [naming |-> "static", sfi |-> Units1830, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_64(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_5, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_65(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units1830, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_64(l1.s, ctx, Str(Units1830))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Codejclcod4f_1(s, f, ctx, args) ==
  LET r == Bodyjclcod4f_1([s EXCEPT !.frame = <<Empty>>], f, ctx, args) IN [r EXCEPT !.s.frame = s.frame]
Codejclcod4f_2(s, f, ctx, args) ==
  LET r == Bodyjclcod4f_2([s EXCEPT !.frame = <<Arg(args, 1)>>], f, ctx, args) IN [r EXCEPT !.s.frame = s.frame]
Codejclcod4f_3(s, f, ctx, args) ==
  LET r == Bodyjclcod4f_3([s EXCEPT !.frame = <<Empty>>], f, ctx, args) IN [r EXCEPT !.s.frame = s.frame]
Codejclcod4f_4(s, f, ctx, args) ==
  LET r == Bodyjclcod4f_4([s EXCEPT !.frame = <<Arg(args, 1)>>], f, ctx, args) IN [r EXCEPT !.s.frame = s.frame]
Codejclcod4f_5(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  LET e == Logicaljclcod4f_63(i.s, i.ctx) IN IF IsAbrupt(e) THEN e ELSE Abrupt(e.s, Completion("return", Val(e), Empty))
VARIABLE heap
vars == <<heap>>
Step1(a) ==
  LET s == StepStart(a[1])
      converted == [s |-> s, args |-> <<>>]
  IN FaultActionOf(s, <<114, 101, 109, 111, 118, 101, 67, 104, 114, 105, 115, 116, 109, 97, 115, 69, 118, 101>>, converted, {}, a, "removeChristmasEve throws: ", ", at model.ts:7")
removeChristmasEve == heap' \in ApplyTo(Step1, <<heap>>)
Step2(a) ==
  LET s == StepStart(a[1])
      converted == [s |-> s, args |-> <<>>]
  IN FaultActionOf(s, <<107, 101, 101, 112, 66, 111, 116, 104>>, converted, {}, a, "keepBoth throws: ", ", at model.ts:17")
keepBoth == heap' \in ApplyTo(Step2, <<heap>>)
Check3(a) ==
  LET converted == [s |-> StepStart(a[1]), args |-> <<>>]
  IN HoldsOf(converted.s, <<97, 118, 97, 105, 108, 97, 98, 108, 101, 82, 117, 108, 101, 115>>, converted.args)
availableRules == ApplyTo(Check3, <<heap>>)
InitialSet == ApplyTo(InitialStates, InitialState)
Init == heap \in InitialSet
Next == \/ removeChristmasEve
        \/ keepBoth
Spec == /\ Init
        /\ [][Next]_vars
====