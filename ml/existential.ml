(* Copyright (c) RenChu Wang - All Rights Reserved *)

type ('s, 'i) steps = {
  init : 's;
  update : 's -> 'i -> 's;
  compute : 's -> float;
}

(* existential: same steps, but 's is hidden (not in the result type) *)
type 'i metric = Metric : ('s, 'i) steps -> 'i metric

(* metrics *)
let mean =
  {
    (* (float * int, float) steps *)
    init = (0., 0);
    update = (fun (sum, n) x -> (sum +. x, n + 1));
    compute = (fun (sum, n) -> sum /. float n);
  }

let max_ =
  {
    (* (float, float) steps *)
    init = neg_infinity;
    update = Float.max;
    compute = Fun.id;
  }

(* 1st operation: final result *)
let run (m : ('s, 'i) steps) : 'i list -> float =
 fun xs -> m.compute (List.fold_left m.update m.init xs)

(* 2nd operation: result after every input *)
let running (m : ('s, 'i) steps) : 'i list -> float list =
 fun xs ->
  List.fold_left_map
    (fun s x ->
      let s = m.update s x in
      (s, m.compute s))
    m.init xs
  |> snd

(* 3rd operation: no input list, push one input at a time *)
let live (m : ('s, 'i) steps) : 'i -> float =
  let state = ref m.init in
  fun x ->
    state := m.update !state x;
    m.compute !state

let print xs =
  print_endline (String.concat " " (List.map (Printf.sprintf "%g") xs))

let print_live push =
  let a = push 1. in
  let b = push 5. in
  print [ a; b ]

let () =
  let xs = [ 1.; 5.; 3. ] in

  (* existential: 's is hidden, so different states fit in one list.
      Don't need to pick the operation yet.
      
      Compiler names it $s (existential types),
      the type of `m` is ($s, float). 
     
      One note: if Metric is a single function not 3, then closure would be superior,
      because existential: `[ Metric mean; Metric max_ ]` + map with list,
      is not shorter than closure: `[ run mean; run max_ ]`. *)
  print_endline "existential";
  let all = [ Metric mean; Metric max_ ] in
  List.iter (fun (Metric m) -> print [ run m xs ]) all;
  List.iter (fun (Metric m) -> print (running m xs)) all;
  List.iter (fun (Metric m) -> print_live (live m)) all;

  (* closure: [ mean; max_ ] = type error: 's is visible, so their types differ.
     Without packing, you have to pick run, running or live early,
     so you need one list per operation. *)
  print_endline "closure";
  let all_run = [ run mean; run max_ ] in
  let all_running = [ running mean; running max_ ] in
  let all_live = [ live mean; live max_ ] in
  List.iter (fun f -> print [ f xs ]) all_run;
  List.iter (fun f -> print (f xs)) all_running;
  List.iter print_live all_live

(* both print: 3 / 5 / 1 3 3 / 1 5 5 / 1 3 / 1 5 *)
