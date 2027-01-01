(* Copyright (c) RenChu Wang - All Rights Reserved *)

module Char_map = Map.Make (Char)

type trie = { is_word : bool; next : trie Char_map.t }

let empty = { is_word = false; next = Char_map.empty }
let chars s = List.of_seq (String.to_seq s)

let rec add (word : char list) (trie : trie) : trie =
  match word with
  | [] -> { is_word = true; next = trie.next }
  | first :: rest ->
      let sub_trie =
        Option.value (Char_map.find_opt first trie.next) ~default:empty
      in
      let map = Char_map.add first (add rest sub_trie) trie.next in
      { is_word = trie.is_word; next = map }

let rec mem (word : char list) (trie : trie) : bool =
  match word with
  | [] -> trie.is_word
  | first :: rest -> (
      match Char_map.find_opt first trie.next with
      | None -> false
      | Some trie -> mem rest trie)

let rec complete (prefix : char list) (trie : trie) : string list = []
(* match prefix with
  | first :: rest -> (
      match Char_map.find_opt first trie.next with
      | None -> []
      | Some trie ->
          complete rest trie |> List.map (fun s -> String.make 1 first ^ s))
  (* At the end of query, search all sub words *)
  | [] ->
    let rec search tr: trie: string list = 
      trie.next |> Char_map.mapi (fun _ sub -> search sub) |> Char_map.to_list in
      if List.length found = 0 then  *)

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
