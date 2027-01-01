(* Copyright (c) RenChu Wang - All Rights Reserved *)

(* Demonstration of nested loops (without damaging signature) *)

(* let ( let* ) x f = List.concat_map f x translates to for ... if append,
   as concat_map (flat map) flattens nested lists. *)
let ( let* ) x f = List.concat_map f x

(* let ( let+ ) x f = List.find_map f x translates to for ... if break,
   as find_map will be Some -> return Some then upper layer is Some,
   so the layer will not be nested. *)
let ( let+ ) x f = List.find_map f x

(* let ( let@ ) = Option.bind simply unpacks the option,
   and allow you to use the value inside (you return None if current step fail).
*)
let ( let@ ) = Option.bind

(* Next position, use let* for fun. *)
let next_pos (x : int) (y : int) : (int * int) list =
  let* xv = [ 1; 2 ] in
  let* yv = [ 1; 2 ] in
  let* xs = [ 1; -1 ] in
  let* ys = [ 1; -1 ] in
  if xv <> yv then [ (x + (xs * xv), y + (ys * yv)) ] else []

let delta =
  [ ((1, 2), (1, -2), (2, 1), (2, -1), (-1, 2), (-1, -2), (-2, 1), (-2, -1)) ]

let tour (n : int) : (int * int) list option =
  (* path = squares visited before this one, newest first *)
  let rec tour_from x y path =
    let path = (x, y) :: path in
    if List.length path = n * n then Some (List.rev path)
    else
      let valid_next_pos =
        next_pos x y
        |> List.filter (fun (x, y) -> x >= 0 && x < n && y >= 0 && y < n)
        (* If (x, y) is member, then this position is visited. *)
        |> List.filter @@ fun (x, y) -> not @@ List.mem (x, y) path
      in
      (* let+ for for ... if break *)
      let+ nx, ny = valid_next_pos in
      tour_from nx ny path
  in
  tour_from 0 0 []
