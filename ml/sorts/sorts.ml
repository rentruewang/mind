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
let isort_1 : 'a sorter = insertion_sort

(* type a. only allowed after a colon as type marker *)
let isort_2 : type a. (module Ord with type t = a) -> a list -> a list =
 (* Both input need to unpack M into module (pattern match),
    and box M into module to pass as arg. M by itself cannot be passed around,
    because `M` by itself is not a value, but `module M` is. *)
 fun (module M) xs ->
  insertion_sort (module M) xs

(* Syntax error: let-extension (with punning) expected.ocamllsp
   `let` cannot take a type parameters, only type can *)
(* let 'a isort : 'a sorter = insertion_sort *)
