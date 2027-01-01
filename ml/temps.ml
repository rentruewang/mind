(* Copyright (c) RenChu Wang - All Rights Reserved *)

let daily_temps temps =
  (* Monotonic stack: pop until strictly warmer than [temp]. *)
  let rec drop temp = function
    | (t, _) :: rest when t <= temp -> drop temp rest
    | stack -> stack
  in

  (* Keep stack as well as answers. *)
  let step (i, temp) (stack, results) =
    let stack = drop temp stack in
    let wait = match stack with [] -> 0 | (_, j) :: _ -> j - i in
    ((temp, i) :: stack, wait :: results)
  in
  (* Fold right is cleaner: the wait is [j - i], written at [i].
      Fold left would need a map (update [i] at step [j]). *)
  let indexed = List.mapi (fun i t -> (i, t)) temps in
  List.fold_right step indexed ([], []) |> snd

let () =
  assert (
    daily_temps [ 73; 74; 75; 71; 69; 72; 76; 73 ] = [ 1; 1; 4; 2; 1; 1; 0; 0 ]);
  assert (daily_temps [ 30; 40; 50; 60 ] = [ 1; 1; 1; 0 ]);
  assert (daily_temps [ 30; 60; 90 ] = [ 1; 1; 0 ]);
  assert (daily_temps [ 50; 50; 51 ] = [ 2; 1; 0 ]);
  (* equal is not warmer *)
  assert (daily_temps [ 90; 80; 70 ] = [ 0; 0; 0 ]);
  assert (daily_temps [] = []);
  (* must be O(n) and stack-safe *)
  assert (
    List.length (daily_temps (List.init 1_000_000 (fun i -> -i))) = 1_000_000);
  print_endline "all passed"
