---- MODULE Tlab207InstanceSelector ----
EXTENDS Integers
CONSTANT D
INSTANCE Tlab207InstanceSelectorBase WITH E <- D, y <- 0
Foo == INSTANCE Tlab207InstanceSelectorBase WITH E <- 43, y <- 0
VARIABLE x
Init == x = 0
Next == x' = x
Inv == Foo!Thm!2!2 = 42
====
