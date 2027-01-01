---- MODULE InstancePropLocation ----
CONSTANT Target
VARIABLE x
Init == x = 0
Next == x' = 1
Spec == Init /\ [][Next]_x
Bad == INSTANCE InstancePropLocationInner WITH Target <- 2, x <- x
Refines == Bad!ISpec
====
