---- MODULE Wave44InternedStrings ----
EXTENDS Integers, TLC
VARIABLES s, r, f, n

Strings == {"alice", "bob"}
Recs == {[a |-> 1, b |-> "alice"], [a |-> 2, b |-> "bob"]}
Funcs == {[x |-> "alice", y |-> "bob"], [x |-> "bob", y |-> "alice"]}

Init == /\ s = "alice"
        /\ r = [a |-> 0, b |-> "alice"]
        /\ f = [x |-> "alice", y |-> "bob"]
        /\ n = 0

Next == /\ s' = IF s = "alice" THEN "bob" ELSE "alice"
        /\ r' = [a |-> IF n < 2 THEN n + 1 ELSE n, b |-> s]
        /\ f' = [x |-> s, y |-> f.y]
        /\ n' = IF n < 2 THEN n + 1 ELSE n

Inv == /\ s \in Strings
       /\ \A rv \in Recs : rv.a >= 1 /\ rv.b \in Strings
       /\ \A fv \in Funcs : fv["x"] = "alice" \/ fv["x"] = "bob"
       /\ r.b \in Strings
       /\ r.a >= 0
       /\ f.x \in Strings
       /\ f.y \in Strings
       /\ [a |-> 1, b |-> "alice"] \in {[a |-> 1, b |-> "alice"]}
       /\ f.x \o "" = f.x
       /\ DOMAIN f = {"x", "y"}
       /\ s = "alice" \/ s = "bob"
====
