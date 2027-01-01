(* Copyright (c) RenChu Wang - All Rights Reserved *)

type dir = North | East | South | West
type robot = { x : int; y : int; dir : dir }

let turn_left = function
  | North -> West
  | West -> South
  | South -> East
  | East -> North

let turn_right = function
  | North -> East
  | East -> South
  | South -> West
  | West -> North

(* destructure the record in the parameter *)
let forward { x; y; dir } =
  match dir with
  | North -> { x; y = y + 1; dir }
  | South -> { x; y = y - 1; dir }
  | East -> { x = x + 1; y; dir }
  | West -> { x = x - 1; y; dir }

let step r = function
  | 'G' -> forward r
  | 'L' -> { r with dir = turn_left r.dir }
  | 'R' -> { r with dir = turn_right r.dir }
  | _ -> failwith "bye"

let is_bounded (s : string) : bool =
  (* Perform simulation. *)
  let rec sim robot = function
    | [] -> robot
    | head :: steps ->
        let next = step robot head in
        sim next steps
  in

  (* Just perform simulation. *)
  let final_robot =
    s |> String.to_seq |> List.of_seq |> sim { x = 0; y = 0; dir = North }
  in

  (* Orthogonal to the movement -> will move in square. *)
  let { x; y; dir } = final_robot in
  match dir with
  (* E/S/W -> the next cycle the movement will rotate by 90, 180, 270,
     so it will move in squares always because it will land on the circle. *)
  | East | West | South -> true
  (* N -> No change to the next cycle, so the movement will be multiplied. *)
  | North -> x = 0 && y = 0
