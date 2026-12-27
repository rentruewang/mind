(* Boards are flat lists: 81 numbers, row by row *)
let parse rows =
  List.concat_map
    (fun row -> List.init 9 (fun i -> Char.code row.[i] - Char.code '0'))
    rows

let solved =
  parse
    [
      "534678912";
      "672195348";
      "198342567";
      "859761423";
      "426853791";
      "713924856";
      "961537284";
      "287419635";
      "345286179";
    ]

let blank digits = List.map (fun d -> if List.mem d digits then 0 else d) solved

let one_blank =
  parse
    [
      "034678912";
      "672195348";
      "198342567";
      "859761423";
      "426853791";
      "713924856";
      "961537284";
      "287419635";
      "345286179";
    ]

let puzzle =
  parse
    [
      "530070000";
      "600195000";
      "098000060";
      "800060003";
      "400803001";
      "700020006";
      "060000280";
      "000419005";
      "000080079";
    ]

let top_row_empty =
  parse
    [
      "000000000";
      "600195000";
      "098000060";
      "800060003";
      "400803001";
      "700020006";
      "060000280";
      "000419005";
      "000080079";
    ]

(* No clash at the start, but it cannot be finished *)
let impossible =
  parse
    [
      "531070000";
      "600195000";
      "098000060";
      "800060003";
      "400803001";
      "700020006";
      "060000280";
      "000419005";
      "000080079";
    ]

(* Name, board, number of solutions *)
let cases =
  [
    ("already solved", solved, 1);
    ("one blank", one_blank, 1);
    ("puzzle", puzzle, 1);
    ("top row empty", top_row_empty, 2);
    ("no 1s or 2s", blank [ 1; 2 ], 2);
    ("no 1s, 2s or 3s", blank [ 1; 2; 3 ], 18);
    ("impossible", impossible, 0);
  ]

(* Is this a finished board that keeps the given numbers? *)
let valid given answer =
  let nine = List.init 9 Fun.id in
  let complete cells = List.sort compare cells = List.init 9 (fun i -> i + 1) in
  let at r c = List.nth answer ((r * 9) + c) in
  List.length answer = 81
  && List.for_all (fun r -> complete (List.map (fun c -> at r c) nine)) nine
  && List.for_all (fun c -> complete (List.map (fun r -> at r c) nine)) nine
  && List.for_all
       (fun b ->
         complete
           (List.map
              (fun i -> at ((b / 3 * 3) + (i / 3)) ((b mod 3 * 3) + (i mod 3)))
              nine))
       nine
  && List.for_all2 (fun g a -> g = 0 || g = a) given answer

let failed = ref false

let check name ok =
  if not ok then failed := true;
  Printf.printf "%s  %s\n%!" (if ok then "PASS" else "FAIL") name

let () =
  List.iter
    (fun (name, board, count) ->
      check ("first: " ^ name)
        (match Sudoku.sudoku_first (Iarray.of_list board) with
        | None -> count = 0
        | Some answer -> count > 0 && valid board answer);
      let answers = Sudoku.sudoku_all (Iarray.of_list board) in
      check ("all:   " ^ name)
        (List.length answers = count
        && List.length (List.sort_uniq compare answers) = count
        && List.for_all (valid board) answers))
    cases;
  if !failed then exit 1
