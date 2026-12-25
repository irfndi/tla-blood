---- MODULE SeqConcatLazyFunc ----
EXTENDS Naturals, Sequences
FlattenSeq(seqs) ==
  IF Len(seqs) = 0 THEN seqs ELSE
    LET flatten[i \in 1..Len(seqs)] ==
        IF i = 1 THEN seqs[i] ELSE flatten[i - 1] \o seqs[i]
    IN flatten[Len(seqs)]
VARIABLE x
Init == x = FlattenSeq(<<<<1, 2>>, <<5>>>>)
Next == UNCHANGED x
Inv == x = <<1, 2, 5>>
====
