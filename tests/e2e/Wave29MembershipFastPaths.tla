---- MODULE Wave29MembershipFastPaths ----
EXTENDS Naturals, Integers, Sequences, FiniteSets
VARIABLES b, n, s, t
Init ==
  /\ b \in BOOLEAN
  /\ n \in 0..1
  /\ s \in SUBSET {1, 2}
  /\ t = <<1, "a">>
Next ==
  \/ /\ b' \in BOOLEAN
     /\ n' \in {0, 1}
     /\ s' \in {x \in SUBSET {1, 2} : x /= {}}
     /\ t' \in {<<1, "a">>, <<2, "b">>}
  \/ UNCHANGED <<b, n, s, t>>
  \/ /\ UNCHANGED b
     /\ n' = n
     /\ s' = s
     /\ t' = t
Inv ==
  /\ b \in BOOLEAN
  /\ n \in Nat
  /\ n \in Int
  /\ "a" \in STRING
  /\ "a" \in {"a", "b"}
  /\ n \in {0, 1, 2}
  /\ s \in SUBSET {1, 2}
  /\ t = <<1, "a">> \/ t = <<2, "b">>
  /\ LET c == n IN c \in 0..1
  /\ {1, 2} = {2, 1}
  /\ <<1, 2>> = <<1, 2>>
  /\ [a |-> 1, b |-> {2, 3}] = [b |-> {3, 2}, a |-> 1]
  /\ [x \in {1, 2} |-> x] \in [{1, 2} -> {1, 2}]
  /\ [x \in {1, 2} |-> x] /= [x \in {1, 2} |-> 3]
====
