(* expr   ::= term   { ('+' | '-') term }
   term   ::= factor { ('*' | '/') factor }
   factor ::= number | '-' factor | '(' expr ')' *)

type op = Add | Sub | Mul | Div
type token = TNum of int | TOp of op | LParen | RParen
type expr = Num of int | Neg of expr | Bin of op * expr * expr

(* Step 1: skip spaces; numbers can have several digits *)
let tokenize (s : string) : token list = failwith "todo"

(* Step 2: each parser returns its expr and the unread tokens *)
let rec parse_expr (ts : token list) : expr * token list = failwith "todo"
and parse_term (ts : token list) : expr * token list = failwith "todo"
and parse_factor (ts : token list) : expr * token list = failwith "todo"

(* Step 3 *)
let rec eval (e : expr) : int = failwith "todo"

let solve (s : string) : int =
  match parse_expr (tokenize s) with
  | e, [] -> eval e
  | _ -> failwith "unread tokens"
