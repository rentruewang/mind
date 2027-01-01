(* Copyright (c) RenChu Wang - All Rights Reserved *)

(* Honestly a function (record if I group) would be better (a function of 'a -> 'a -> int),
    because inference takes care of the types so you can write just `let sort cmp xs`.

   See `merge_sort` for the abstract type things that get inferred.

   A module would only be better fit if I need the type myself,
    or when someone else is writing one (then I use a functor). *)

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

(* This is not automatically inferred.
    The signature for this packaged module couldn't be inferred.ocamllsp
    let rec merge_sort (module O) xs =  *)

(* This is not working because (type a) to the code inside the body,
    `merge_sort` is not polymorphic yet. *)
(* let rec merge_sort (type a) (module O : Ord with type t = a) (xs : a list) = *)

(* To the body of merge_sort, type a. already makes merge_sort polymorphic.
    Refer to the manual: locally abstract types (under langauge extensions). *)
let rec merge_sort : type a. (module Ord with type t = a) -> a list -> a list =
 fun (module O) xs ->
  let rec merge xs ys =
    match (xs, ys) with
    | _, [] -> xs
    | [], _ -> ys
    | x :: xr, y :: yr ->
        if O.compare x y <= 0 then x :: merge xr ys else y :: merge xs yr
  in

  let length = List.length xs in
  if length <= 1 then xs
  else
    let half = length / 2 in
    let first = merge_sort (module O) @@ List.take half xs in
    let second = merge_sort (module O) @@ List.drop half xs in
    merge first second
