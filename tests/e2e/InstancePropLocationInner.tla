---- MODULE InstancePropLocationInner ----
CONSTANT Target
VARIABLE x
IInit == x = 0
IStep == x' = Target
vars == <<x>>
ISpec == IInit /\ [][IStep]_vars
====
