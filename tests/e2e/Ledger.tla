---- MODULE Ledger ----
EXTENDS Naturals
Accts == {1, 2, 3}

VARIABLES balance

Init == balance = [a \in Accts |-> 2]

Transfer == \E a \in Accts : \E b \in Accts :
              (a /= b /\ balance[a] >= 1
               /\ balance' = [balance EXCEPT ![a] = balance[a] - 1, ![b] = balance[b] + 1])

Freeze == \E a \in Accts : balance[a] = 0 /\ balance' = [balance EXCEPT ![a] = 0]

Next == Transfer \/ Freeze

Total == balance[1] + balance[2] + balance[3] = 6

Balanced == \A a \in Accts : \E b \in Accts : balance[a] <= balance[b]

NoZero == \A a \in Accts : balance[a] > 0
====
