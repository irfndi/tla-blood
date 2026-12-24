---- MODULE PlusCalProcesses ----
EXTENDS Naturals
(* --algorithm Processes {
  variables shared = 0;
  define { Limit == 2 }
  fair process (P \in 1..2) {
    variables local = 0;
    {
      Top: while shared < Limit do
        with k \in {1, 2} do
          await shared + k <= Limit;
          shared := shared + k;
          local := local + 1;
        end with;
      end while;
      Jump: goto Finish;
      Skipped: shared := 99;
      Finish: skip;
    }
  }
} *)
Inv == shared <= 2
SharedAtMostOne == shared <= 1
====
