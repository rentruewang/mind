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

let () =
  assert (evaluate "(mult 3 (add 2 3))" = 15);
  assert (evaluate "(let x 2 (mult x (let x 3 y 4 (add x y))))" = 14);
  assert (evaluate "(let x 3 x 2 x)" = 2);
  assert (evaluate "(let x 1 y 2 x (add x y) (add x y))" = 5);
  assert (evaluate "(let x 2 (add (let x 3 (let x 4 x)) x))" = 6);
  assert (evaluate "(let a1 3 b2 (add a1 1) b2)" = 4);
  print_endline "all passed"
