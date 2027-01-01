---- MODULE Wave130JsonNative ----
EXTENDS Json, IOUtils, Sequences, Integers, FiniteSets, TLC
Sh(cmd) == IOExec(<<"sh", "-c", cmd>>)
ASSUME JsonSerialize("target/json/wave130.json", <<1, [a |-> 1]>>)
ASSUME Sh("cat target/json/wave130.json").stdout = "[1,{\"a\":1}]"
ASSUME JsonDeserialize("target/json/wave130.json") = <<1, [a |-> 1]>>
ASSUME ndJsonSerialize("target/json/wave130.ndjson", <<1, [a |-> "x"], 2>>)
ASSUME ndJsonDeserialize("target/json/wave130.ndjson") = <<1, [a |-> "x"], 2>>
VARIABLE x
Init == x = 0
Next == UNCHANGED x
Inv == x = 0
====
