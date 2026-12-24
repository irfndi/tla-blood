---- MODULE Utf8Lexer ----
VARIABLE x
Init == x = "٣٢"
Next == UNCHANGED x
Inv == x = "٣٢"
====
