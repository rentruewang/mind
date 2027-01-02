open Mind.Bsearch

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
