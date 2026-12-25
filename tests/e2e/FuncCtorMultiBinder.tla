---- MODULE FuncCtorMultiBinder ----
EXTENDS Integers
CONSTANT Procs
Levels == 0..2
Waiting == [proc \in Procs, target \in Levels |-> <<proc, target>>]
VARIABLE x
Init == x = Waiting[1, 2]
Next == UNCHANGED x
Inv == x = <<1, 2>>
====
