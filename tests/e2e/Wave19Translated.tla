---- MODULE Wave19Translated ----
VARIABLE chosen
(*
--algorithm Wave19Translated {
  variable chosen = {};
  { skip }
}
*)
\***** BEGIN TRANSLATION
Init == chosen = {}
Next == UNCHANGED chosen
Spec == Init /\ [][Next]_chosen
\***** END TRANSLATION
====
