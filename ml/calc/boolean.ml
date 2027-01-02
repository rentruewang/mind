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
  | head :: '(' :: rest ->
      let exprs, rest = parse_args rest in
      let expr =
        match (head, exprs) with
        | '&', _ -> And exprs
        | '|', _ -> Or exprs
        (* Only single expression possible. *)
        | '!', [ expr ] -> Not expr
        | _ -> failwith "Invalid token."
      in
      (expr, rest)
  | _ -> failwith "Impossible syntax"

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
  | Or es -> es |> List.exists eval
  | And es -> es |> List.for_all eval
  | Not e -> eval e |> not

let solve s =
  let e, _ = parse_expr (explode s) in
  eval e
