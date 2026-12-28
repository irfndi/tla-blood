---- MODULE Wave16ActionInner ----
EXTENDS Naturals
CONSTANT K
VARIABLE x
AtK == x = K
Reaches == []<><<AtK'>>_x
====
