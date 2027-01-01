(* Copyright (c) RenChu Wang - All Rights Reserved *)

open Post_order

let case tokens expected =
  Alcotest.test_case (String.concat " " tokens) `Quick (fun () ->
      Alcotest.check
        (Alcotest.option Alcotest.int)
        "result" expected (eval_rpn tokens))

let () =
  Alcotest.run "calculator"
    [
      ( "eval_rpn",
        [
          case [ "2"; "3"; "+"; "4"; "*" ] (Some 20);
          case [ "7"; "2"; "-" ] (Some 5);
          case [ "4"; "0"; "/" ] None;
          case [ "1"; "+" ] None;
          case [ "1"; "2" ] None;
          case [ "1"; "x" ] None;
        ] );
    ]
