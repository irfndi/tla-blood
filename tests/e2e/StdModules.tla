---- MODULE StdModules ----
EXTENDS Naturals, Integers, Sequences, FiniteSets, Bags, TLC, Json, CSV, IOUtils, Randomization, Folds, Variants, TLCExt
VARIABLE x
Init == x = 0
Next == UNCHANGED x
Spec == Init /\ [][Next]_x
Inv == /\ ToSet(<<1, 2, 2>>) = {1, 2}
       /\ Contains(<<1, 2>>, 2)
       /\ RemoveAt(<<1, 2, 3>>, 2) = <<1, 3>>
       /\ IsPrefix(<<1>>, <<1, 2>>)
       /\ FoldLeft(LAMBDA a, b : a - b, 10, <<1, 2, 3>>) = 4
       /\ FoldRight(LAMBDA a, b : <<a, b>>, <<1, 2>>, 0) = <<1, <<2, 0>> >>
       /\ BoundedSeq({0, 1}, 1) = {<<>>, <<0>>, <<1>>}
       /\ RandomElement({1, 2}) \in {1, 2}
       /\ VariantTag(Variant("T", 5)) = "T"
       /\ VariantGetOrElse("T", Variant("T", 5), 0) = 5
       /\ kSubset(2, {1, 2, 3}) = {{1, 2}, {1, 3}, {2, 3}}
       /\ SetToSortSeq({3, 1, 2}, LAMBDA a, b : a < b) = <<1, 2, 3>>
       /\ Sum({1, 2, 3}) = 6
       /\ JsonSerialize("out.json", <<1>>)
       /\ CSVWriteRecord("r", ",", TRUE, "f.csv")
       /\ IOSerialize(1, "f", FALSE)
====
