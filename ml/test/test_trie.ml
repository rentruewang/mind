open Mind.Trie

let () =
  let check name ok =
    print_endline ((if ok then "PASS  " else "FAIL  ") ^ name)
  in
  let build = List.fold_left (fun trie word -> add (chars word) trie) empty in
  let trie = build [ "car"; "card"; "care"; "dog" ] in
  let has word = mem (chars word) trie in
  let find prefix = List.sort compare (complete (chars prefix) trie) in
  check "has car" (has "car");
  check "has card" (has "card");
  check "ca is not a word" (not (has "ca"));
  check "cars is not a word" (not (has "cars"));
  check "empty is not a word" (not (has ""));
  check "complete car" (find "car" = [ "car"; "card"; "care" ]);
  check "complete d" (find "d" = [ "dog" ]);
  check "complete x" (find "x" = []);
  check "complete everything" (find "" = [ "car"; "card"; "care"; "dog" ])
