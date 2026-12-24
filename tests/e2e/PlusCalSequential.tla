---- MODULE PlusCalSequential ----
EXTENDS Naturals
(* --algorithm Sequential {
  variables x = 0, y = 0, done = FALSE;
  macro Bump(v) { x := x + v; }
  procedure AddY(k)
    begin
      A1: y := y + k;
      A2: return;
    end procedure;
  {
    L0: while x < 3 do
      either
        Bump(1);
      or
        with k \in {2} do
          Bump(k);
        end with;
      end either;
    end while;
    L1: call AddY(5);
    L2: done := TRUE;
  }
} *)
Inv == x <= 4 /\ y <= 5
NeverDone == ~done
====
