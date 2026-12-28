---- MODULE Wave23AssumeRegisters ----
EXTENDS Naturals, TLC
ASSUME TLCSet("s:tag", "a")
VARIABLE x
Init == x = 0
Next == /\ x < 2 /\ x' = x + 1
Post == LET named == TLCGet("all:named") IN /\ DOMAIN named = {"s:tag"}
                                           /\ named["s:tag"][1] = "a"
====
