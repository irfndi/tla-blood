---- MODULE CsvWriteRecords ----
EXTENDS Naturals, TLC, CSV, IOUtils
VARIABLES x
Init == x = 0
Next == x < 3 /\ CSVWrite("%1$s,%2$s", <<x, x + 1>>, "tbreg.csv") /\ x' = x + 1
Post == /\ CSVRecords("tbreg.csv") = 3
        /\ IOExec(<<"rm", "-f", "tbreg.csv">>).exitValue = 0
====
