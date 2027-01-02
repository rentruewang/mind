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
