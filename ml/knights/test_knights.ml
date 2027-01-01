(* Copyright (c) RenChu Wang - All Rights Reserved *)

open Knights

let moves =
  [ (1, 2); (2, 1); (2, -1); (1, -2); (-1, -2); (-2, -1); (-2, 1); (-1, 2) ]

(* ===== Tests ===== *)
let valid n path =
  let rec jumps = function
    | (a, b) :: ((c, d) :: _ as rest) ->
        abs ((a - c) * (b - d)) = 2 && jumps rest
    | _ -> true
  in
  let on_board (r, c) = r >= 0 && r < n && c >= 0 && c < n in
  List.length (List.sort_uniq compare path) = n * n
  && List.length path = n * n
  && List.for_all on_board path && jumps path

let () =
  let check name ok =
    print_endline ((if ok then "PASS  " else "FAIL  ") ^ name)
  in
  let solved n =
    match tour n with Some path -> valid n path | None -> false
  in
  check "1x1" (tour 1 = Some [ (0, 0) ]);
  check "3x3 impossible" (tour 3 = None);
  check "4x4 impossible" (tour 4 = None);
  check "5x5" (solved 5);
  check "6x6" (solved 6)
