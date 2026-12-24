---- MODULE ImplicationPrecedence ----
EXTENDS Naturals
VARIABLES s, d
Init == /\ s = "absent"
        /\ d = 0
Next == \/ /\ s = "absent" /\ s' = "open" /\ d' = d
        \/ /\ s /= "submitted" /\ s' = "submitted" /\ d' = d + 1
Spec == Init /\ [][Next]_<<s, d>>
\* The continuation conjunection belongs inside the implication (TLA+
\* precedence: /\ binds tighter than =>). A parser that closes the
\* implication at the newline-line bullet reports this violated at Init.
DeliverableOnce ==
    (s = "submitted" => d = 1 /\ d \in {1, 2})
