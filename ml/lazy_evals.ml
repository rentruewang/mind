(* Copyright (c) RenChu Wang - All Rights Reserved *)

let call_and_print number = print_endline number

let () =
  (* 3,4,3 *)
  call_and_print "3";
  call_and_print "4";
  call_and_print "3";

  (* Only 5 once *)
  call_and_print "-------------";
  let lazy_call_and_print = lazy (call_and_print "5") in
  let () = Lazy.force lazy_call_and_print in
  let () = Lazy.force lazy_call_and_print in
  ()
