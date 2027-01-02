(* Copyright (c) RenChu Wang - All Rights Reserved *)

module Env = Map.Make (String)

type expr =
  | Num of int
  | Var of string
  | Add of expr * expr
  | Mult of expr * expr
  | Let of (string * expr) list * expr

(* given: "(add 1 2)" -> ["("; "add"; "1"; "2"; ")"] *)
let tokenize s =
  s |> String.split_on_char '(' |> String.concat "( "
  |> String.split_on_char ')' |> String.concat " )" |> String.split_on_char ' '

(* returns the parsed expr and the unconsumed tokens *)
let rec parse_expr (tokens : string list) : expr * string list = failwith "todo"

(* parses what follows "let": bindings, body, ")" *)
and parse_let (bindings : (string * expr) list) (tokens : string list) :
    expr * string list =
  failwith "todo"

let rec eval (env : int Env.t) (e : expr) : int = failwith "todo"

let evaluate s =
  let e, _ = parse_expr (tokenize s) in
  eval Env.empty e
