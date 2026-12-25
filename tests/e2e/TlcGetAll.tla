---- MODULE TlcGetAll ----
EXTENDS Naturals, TLC
VARIABLE x
Init == x = 0 /\ TLCSet(3, 7) /\ TLCSet("s:count", 2) /\ TLCGet("all")[3][1] = 7 /\ TLCGet("all:named")["s:count"][1] = 2
Next == UNCHANGED x
Inv == DOMAIN TLCGet("all") = {3} /\ DOMAIN TLCGet("all:named") = {"s:count"}
====
