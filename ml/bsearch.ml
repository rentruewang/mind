type tree = Leaf | Node of tree * int * tree

(* Find size or give value if size is desired.. *)
type size_or_value = Size of int | Found of int

(* This works very similar to let@ = Option.bind *)
let ( let@ ) x f = match x with Found _ as f -> f | Size size -> f size

let rec find k = function
  (* Used in the condition later.
      If k <= 0 it's already found anyways, so don't care. *)
  | _ when k <= 0 -> Size k
  | Leaf -> Size 0
  | Node (left, value, right) ->
      let@ sl = find k left in
      let@ sr = find (k - sl - 1) right in
      if sl + 1 = k then Found value else Size (sl + 1 + sr)

(* See how nested this is? *)
let rec find_0 k = function
  | Leaf -> Size 0
  | Node (left, value, right) -> (
      match find_0 k left with
      | Size size_l -> (
          if k = size_l + 1 then Found value
          else
            match find_0 (k - size_l - 1) right with
            | Size size_r -> Size (size_l + 1 + size_r)
            | found -> found)
      | found -> found)

(* This is find, directly translated from find_0. The guard removes the if/else nest. *)
let rec find_1 k = function
  | Leaf -> Size 0
  | Node (left, value, right) ->
      let@ sl = find_1 k left in
      if sl + 1 = k then Found value
      else
        let@ sr = find_1 (k - sl - 1) right in
        Size (sl + 1 + sr)

let kth_smallest (k : int) (t : tree) : int option =
  (* Since we must find size first before knowing kth, we compute size.
      But note that we can compute them together like this s.t. it's 1 pass. *)
  match find k t with
  | Found v -> Some v
  | Size _ -> None

let n l v r = Node (l, v, r)
let s v = Node (Leaf, v, Leaf)
let t1 = n (n Leaf 1 (s 2)) 3 (s 4)
let t2 = n (n (n (s 1) 2 Leaf) 3 (s 4)) 5 (s 6)
let show = function None -> "None" | Some v -> Printf.sprintf "Some %d" v

let test name k t expected =
  let got = kth_smallest k t in
  if got = expected then Printf.printf "✅ %s\n" name
  else
    Printf.printf "❌ %s: expected %s, got %s\n" name (show expected) (show got)

let () =
  test "single node" 1 (s 5) (Some 5);
  test "t1 k=1" 1 t1 (Some 1);
  test "t1 k=2" 2 t1 (Some 2);
  test "t2 k=3" 3 t2 (Some 3);
  test "last, far right" 6 t2 (Some 6);
  test "k > size" 7 t2 None;
  test "empty" 1 Leaf None
