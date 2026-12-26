---- MODULE PrefixOpDef ----
VARIABLE x
z ^+ == <<60, z>>
-. z == <<63, z>>
Init == x = 0 /\ ^+(4) = <<60, 4>> /\ -.(5) = <<63, 5>>
Next == UNCHANGED x
Inv == ^+(x) = <<60, x>>
====
