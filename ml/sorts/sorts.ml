module type Ord = sig
  type t

  val compare : t -> t -> int
end

(* 'a is a placeholder. *)
type 'a sorter = (module Ord with type t = 'a) -> 'a list -> 'a list

let insertion_sort (type a) (module O : Ord with type t = a) (xs : a list) :
    a list =
  let rec insert_head sorted x =
    match sorted with
    | y :: rest ->
        if O.compare x y > 0 then y :: insert_head rest x else x :: sorted
    | [] -> [ x ]
  in
  List.fold_left insert_head xs []

(* Allowed *)
let isort : 'a sorter = insertion_sort

(* Syntax error: let-extension (with punning) expected.ocamllsp
   `let` cannot take a type parameters, only type can *)
(* let 'a isort : 'a sorter = insertion_sort *)
