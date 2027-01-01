(* Copyright (c) RenChu Wang - All Rights Reserved *)

type change = Keep of string | Remove of string | Add of string

let diff (before : string list) (after : string list) : change list =
  let table = Hashtbl.create (List.length before * List.length after) in

  let rec diff_rec before after =
    match (before, after) with
    | [], [] -> []
    | l, [] -> List.map (fun s -> Remove s) l
    | [], l -> List.map (fun s -> Add s) l
    | bh :: br, ah :: ar ->
        if bh = ah then Keep bh :: diff_cached br ar
        else
          let drop_b = diff_cached br after in
          let drop_a = diff_cached before ar in
          if List.length drop_b < List.length drop_a then Remove bh :: drop_b
          else Add ah :: drop_a
  and diff_cached before after =
    let key = (before, after) in
    match Hashtbl.find_opt table key with
    | Some v -> v
    | None ->
        let answer = diff_rec before after in
        Hashtbl.add table key answer;
        answer
  in

  diff_rec before after
