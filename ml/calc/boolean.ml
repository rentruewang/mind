type expr = Lit of bool | Not of expr | And of expr list | Or of expr list

let explode s = List.of_seq (String.to_seq s)
let str_of_chars chars = chars |> List.to_seq |> String.of_seq

let no_handle chars =
  chars |> str_of_chars |> Printf.sprintf "Not handled: %s\n" |> failwith

(* Parse one expr from the front, return it with the unconsumed chars *)
let rec parse_expr (cs : char list) : expr * char list =
  match cs with
  | 't' :: rest -> (Lit true, rest)
  | 'f' :: rest -> (Lit false, rest)
  | '&' :: '(' :: rest ->
      let exprs, rest = parse_args rest in
      (And exprs, rest)
  | '|' :: '(' :: rest ->
      let exprs, rest = parse_args rest in
      (Or exprs, rest)
  (* Only single expression possible. Need to close the ) by itself. *)
  | '!' :: '(' :: rest -> (
      match parse_args rest with
      | [ expr ], rest -> (Not expr, rest)
      | _ -> failwith "Impossible not expression.")
  | _ -> failwith "Impossible syntax."

(* Parse "e1,e2,...)" and consume the closing paren *)
and parse_args (cs : char list) : expr list * char list =
  match cs with
  | [] -> ([], [])
  | _ -> (
      let expr, rest = parse_expr cs in
      match rest with
      | [] -> ([], [])
      (* Finish recursion. *)
      | ')' :: rest -> ([ expr ], rest)
      (* Loop the next. *)
      | ',' :: rest ->
          let next, rest = parse_args rest in
          (expr :: next, rest)
      (* Should not exist. *)
      | chars -> no_handle chars)

let rec eval (e : expr) : bool =
  match e with
  | Lit l -> l
  | Or [] -> false
  | And [] -> true
  | Or (e :: rest) -> eval e || (eval @@ Or rest)
  | And (e :: rest) -> eval e && (eval @@ And rest)
  | Not e -> not @@ eval e

let solve s =
  let e, _ = parse_expr (explode s) in
  eval e
