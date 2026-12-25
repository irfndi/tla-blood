---- MODULE EvalStdlibHooks ----
EXTENDS Naturals, Sequences, IOUtils
VARIABLE x
Init == x = 0
Next == UNCHANGED x
Inv == /\ atoi("-17") = -17
       /\ atoi("42") = 42
       /\ atoi("0") = 0
       /\ (IOExec(<<"true">>)).exitValue = 0
       /\ (\E s \in Seq({1, 2}) : Len(s) = 3)
       /\ (\A s \in Seq({}) : Len(s) = 0)
       /\ ({ s \in Seq({1}) : Len(s) = 2 } = {<<1, 1>>})
====
