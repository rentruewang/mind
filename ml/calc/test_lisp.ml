(* Copyright (c) RenChu Wang - All Rights Reserved *)

open Lisp

let () =
  assert (evaluate "(mult 3 (add 2 3))" = 15);
  assert (evaluate "(let x 2 (mult x (let x 3 y 4 (add x y))))" = 14);
  assert (evaluate "(let x 3 x 2 x)" = 2);
  assert (evaluate "(let x 1 y 2 x (add x y) (add x y))" = 5);
  assert (evaluate "(let x 2 (add (let x 3 (let x 4 x)) x))" = 6);
  assert (evaluate "(let a1 3 b2 (add a1 1) b2)" = 4);
  print_endline "all passed"
