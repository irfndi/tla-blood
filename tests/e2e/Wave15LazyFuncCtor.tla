---- MODULE Wave15LazyFuncCtor ----
EXTENDS Integers, TLC
VARIABLE x
Init == x = 0
Next == UNCHANGED x
f1[i \in Int] == i + 2
f2[i, j \in Int] == i + j
f3[i, j \in Int, <<k, l>> \in Int \X Int, m \in {5, 7, 8}] ==
  i + 2 * j + 3 * k + 4 * l + 5 * m
f4[i, j \in Int] == [a |-> i, b |-> j]
g1 == [f4 EXCEPT ![1, 2].a = 22, ![1, 3].b = 33]
h[i, j \in {1, 2}, k \in {3, 4}] == i + j + k
Inv ==
  /\ f1[3] = 5
  /\ [i, j \in Int |-> i + j][3, 4] = 7
  /\ [i, j \in Int |-> i + j][<<3, 4>>] = 7
  /\ f3[1, 2, <<3, 4>>, 5] = 55
  /\ f3[<<1, 2, <<3, 4>>, 5>>] = 55
  /\ g1[1, 3].a = 1 /\ g1[1, 2].a = 22
  /\ [f1 EXCEPT ![3] = [i \in Int |-> @ + i]][3][7] = 12
  /\ DOMAIN h = {1, 2} \X {1, 2} \X {3, 4}
  /\ [i, j \in {1, 2}, k \in {3, 4} |-> i + j + k][1, 2, 4] = 7
====
