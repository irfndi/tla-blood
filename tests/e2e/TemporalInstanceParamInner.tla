---- MODULE TemporalInstanceParamInner ----
EXTENDS Naturals
CONSTANT K
VARIABLE x
AtK == x = K
Reaches == []<>(x = K)
====
