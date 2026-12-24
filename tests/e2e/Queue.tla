---- MODULE Queue ----
EXTENDS Naturals
Slots == 0..2

VARIABLES buf, head, tail, size

Init == /\ buf = [i \in Slots |-> 0]
        /\ head = 0 /\ tail = 0 /\ size = 0

Enqueue == /\ size < 3
           /\ buf' = [buf EXCEPT ![tail] = 1]
           /\ tail' = (IF tail < 2 THEN tail + 1 ELSE 0)
           /\ UNCHANGED head
           /\ size' = size + 1

Dequeue == /\ size > 0
           /\ buf' = [buf EXCEPT ![head] = 0]
           /\ head' = (IF head < 2 THEN head + 1 ELSE 0)
           /\ UNCHANGED tail
           /\ size' = size - 1

Next == Enqueue \/ Dequeue

Bounds == /\ size >= 0 /\ size <= 3
          /\ head \in Slots /\ tail \in Slots
          /\ (size = 0) => (head = tail)
====
