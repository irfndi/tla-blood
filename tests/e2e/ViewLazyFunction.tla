---- MODULE ViewLazyFunction ----
EXTENDS Sequences, FiniteSets
CONSTANT Servers
VARIABLE cLogs
Init == cLogs = [s \in Servers |-> <<>>]
Next == \/ cLogs' = [s \in Servers |-> <<1>>]
        \/ cLogs' = [s \in Servers |-> <<1, 2>>]
        \/ UNCHANGED cLogs
View == [s \in Servers |-> Len(cLogs[s]) * 0]
====
