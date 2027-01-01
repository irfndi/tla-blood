---- MODULE Wave126AssumeSelectors ----
EXTENDS Integers
VARIABLE x
Tup == <<11, <<22, 33>>, 44>>
OneItem == /\ Tup[1] = 11
Inner == /\ (/\ 1 = 1 /\ 2 = 3)
         /\ TRUE
ASSUME OneItem!1
ASSUME OneItem!1!<<!2 = 1
ASSUME Inner!1!1!>>!>> = 3
Init == x = 0
Next == x' = x
Inv == x >= 0
====
