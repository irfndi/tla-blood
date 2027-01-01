---- MODULE Wave133SpecDisjunctionInit ----
VARIABLE s
InitOne == s = 0
InitTwo == s = 1
Spec == /\ \/ InitOne \/ InitTwo
        /\ [][UNCHANGED s]_s
====
