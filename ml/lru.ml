(* The key for LRU. `order` does not need to be contiguous,
    just monotonous increasing, so just get the max of map and +1. *)
module Int_map = Map.Make (Int)

(* store: key -> (value, stamp), order: stamp -> key, cap: capacity *)
type 'a lru = {
  store : ('a * int) Int_map.t;
  order : int Int_map.t;
  cap : int;
  size : int;
}

let create cap = { store = Int_map.empty; order = Int_map.empty; cap; size = 0 }

let next_stamp order =
  match Int_map.max_binding_opt order with
  | None -> 0
  | Some (stamp, _) -> stamp + 1

let put (key : int) (value : 'a) { store; order; size; cap } : 'a lru =
  (* Drop the old stamp if the key exists. *)
  let order =
    match Int_map.find_opt key store with
    | Some (_, old) -> Int_map.remove old order
    | None -> order
  in

  (* Adding is cheap, also it's in both if / else branch, so do it first. *)
  let stamp = next_stamp order in
  let store = Int_map.add key (value, stamp) store in

  (* Drop the old stamp if the key exists. *)
  let order, size =
    match Int_map.find_opt key store with
    | Some (_, old) -> (Int_map.remove old order, size - 1)
    | None -> (order, size)
  in

  if size < cap then { store; order; size = size + 1; cap }
  else
    (* If size is too big, remove. *)
    let min_stamp, min_key = Int_map.min_binding order in
    let order = Int_map.remove min_stamp order in
    let store = Int_map.remove min_key store in
    { store; order; cap; size = cap }

let get (key : int) (lru : 'a lru) : 'a option * 'a lru =
  match Int_map.find_opt key lru.store with
  | None -> (None, lru)
  (* Using the logic inside put to update the order. *)
  | Some (v, _) -> (Some v, put key v lru)
