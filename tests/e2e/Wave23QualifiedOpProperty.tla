---- MODULE Wave23QualifiedOpProperty ----
EXTENDS Naturals
VARIABLE s
abs == INSTANCE Wave23QualifiedOpAbs
Init == s = 0
Next == s' = IF s < 2 THEN s + 1 ELSE 0
SPEC == Init /\ [][Next]_s
PropertyE == abs!Double(abs!Test3, s)
====
