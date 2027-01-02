(* expr   ::= term   { ('+' | '-') term }
   term   ::= factor { ('*' | '/') factor }
   factor ::= number | '-' factor | '(' expr ')' *)

type op = Add | Sub | Mul | Div
type token = TNum of int | TOp of op | LParen | RParen
type expr = Num of int | Neg of expr | Bin of op * expr * expr

(* Step 1: skip spaces; numbers can have several digits *)
let tokenize (s : string) : token list =
  let chars = s |> String.to_seq |> List.of_seq in

  let rec find_digits = function
    | [] -> ([], [])
    | ('0' .. '9' as h) :: r ->
        let digits, r = find_digits r in
        (h :: digits, r)
    | all -> ([], all)
  in
  let find_num chars =
    let digits, rest = find_digits chars in
    let number i j = (10 * i) + int_of_char j - int_of_char '0' in
    (List.fold_left number 0 digits, rest)
  in

  let rec convert = function
    | [] -> []
    | ' ' :: r -> convert r
    | '0' .. '9' :: _ as p ->
        let d, r = find_num p in
        TNum d :: convert r
    | h :: r ->
        (match h with
        | '(' -> LParen
        | ')' -> RParen
        | '+' -> TOp Add
        | '-' -> TOp Sub
        | '*' -> TOp Mul
        | '/' -> TOp Div
        | _ -> failwith "Not possible.")
        :: convert r
  in

  convert chars

(* Step 2: each parser returns its expr and the unread tokens *)
let rec parse_expr (ts : token list) : expr * token list =
  let left, ts = parse_term ts in
  match ts with
  | TOp op :: rest ->
      let right, ts = List.drop 1 ts |> parse_term in
      (Bin (op, left, right), ts)
  | _ :: rest -> failwith "disallow"
  | [] -> (left, ts)

and parse_term (ts : token list) : expr * token list =
  let left, ts = parse_factor ts in
  match ts with
  | TOp op :: rest ->
      let right, ts = List.drop 1 ts |> parse_factor in
      (Bin (op, left, right), ts)
  | _ :: rest -> failwith "disallow"
  | [] -> (left, ts)

and parse_factor (ts : token list) : expr * token list =
  match ts with
  | TNum x :: ts -> (Num x, ts)
  | TOp Sub :: ts ->
      let expr, ts = parse_factor ts in
      (Neg expr, ts)
  | LParen :: ts -> (
      let expr, ts = parse_expr ts in
      match ts with RParen :: ts | ts -> (expr, ts))
  | _ -> failwith "not possible"

let operator = function
  | Add -> ( + )
  | Sub -> ( - )
  | Mul -> ( * )
  | Div -> ( / )

(* Step 3 *)
let rec eval (e : expr) : int =
  match e with
  | Num i -> i
  | Neg e -> -1 * eval e
  | Bin (op, left, right) ->
      let l = eval left and r = eval right in
      operator op l r

let solve (s : string) : int =
  match parse_expr (tokenize s) with
  | e, [] -> eval e
  | _ -> failwith "unread tokens"
