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
