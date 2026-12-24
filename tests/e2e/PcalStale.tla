---- MODULE PcalStale ----
EXTENDS Naturals
(* --algorithm PcalStale
variables x = 0;
begin
  Step:
    while x < 3 do
      x := x + 1;
    end while;
end algorithm *)
\* BEGIN TRANSLATION
\* END TRANSLATION
Inv == x <= 3
====
