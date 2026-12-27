let ( let* ) x f = List.concat_map f x
let w_of grid = List.length grid
let h_of grid = grid |> List.hd |> String.length

let alive_next (grid : string list) i j =
  let w = w_of grid in
  let h = h_of grid in

  (* Get all neighbors easily. *)
  let neighbors =
    let in_range w x = x >= 0 && x < w in
    let* dx = [ -1; 0; 1 ] in
    let* dy = [ -1; 0; 1 ] in
    let x, y = (i + dx, j + dy) in
    if (dx <> 0 || dy <> 0) && in_range w x && in_range h y then [ (x, y) ]
    else []
  in

  (* If the current grid is alive. *)
  let alive_now i j =
    let cur =
      grid
      |> List.mapi (fun idx str -> if i = idx then Some str.[j] else None)
      |> List.filter_map Fun.id |> List.hd
    in
    cur = '#'
  in

  (* Get the alive positions in list. *)
  let alive_nieghbors =
    neighbors |> List.filter (fun (i, j) -> alive_now i j)
  in

  if alive_now i j then
    let l = List.length alive_nieghbors in
    List.mem l [ 2; 3 ]
  else List.length alive_nieghbors = 3

let next_token grid i j = if alive_next grid i j then '#' else '.'

let step (grid : string list) : string list =
  let w = w_of grid in
  let h = h_of grid in

  let rec each_row row : string list =
    let rec each_col col : char list =
      if col >= h then [] else next_token grid row col :: each_col (col + 1)
    in
    if row >= w then []
    else (each_col 0 |> List.to_seq |> String.of_seq) :: each_row (row + 1)
  in

  each_row 0

let () =
  let check name grid expected =
    print_endline ((if step grid = expected then "PASS  " else "FAIL  ") ^ name)
  in
  check "lonely cell dies" [ "..."; ".#."; "..." ] [ "..."; "..."; "..." ];
  check "block stays"
    [ "...."; ".##."; ".##."; "...." ]
    [ "...."; ".##."; ".##."; "...." ];
  check "blinker turns" [ "..."; "###"; "..." ] [ ".#."; ".#."; ".#." ];
  check "corner is born" [ "##."; "#.."; "..." ] [ "##."; "##."; "..." ];
  check "not square" [ "###."; "...." ] [ ".#.."; ".#.." ];
  check "glider"
    [ ".#..."; "..#.."; "###.."; "....."; "....." ]
    [ "....."; "#.#.."; ".##.."; ".#..."; "....." ]
