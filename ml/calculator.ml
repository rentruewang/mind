(* let* x = value in body   =>   ( let* ) value (fun x -> body)
   With let ( let* ) x f = List.map f x, it becomes List.map (fun x -> body) value *)

(* Calculator example *)
(* ------------------ *)

(* # eval_rpn ["2"; "3"; "+"; "4"; "*"];;
- : int option = Some 20
# eval_rpn ["7"; "2"; "-"];;
- : int option = Some 5
# eval_rpn ["4"; "0"; "/"];;
- : int option = None
# eval_rpn ["1"; "+"];;
- : int option = None
# eval_rpn ["1"; "2"];;
- : int option = None
# eval_rpn ["1"; "x"];;
- : int option = None *)


let rec eval_rpn (tokens : string list) : int option =
  match tokens with
  (* Push to stack, keep going. *)
  | a :: b :: op :: rest ->
      let ( let+ ) x f = Option.bind x f in
      let+ number =
        (* Use this s.t. we don't have nested option option *)
        let ( let* ) x f = Option.bind (int_of_string_opt x) f in
        let* l = a in
        let* r = b in
        match op with
        | "+" -> Some (l + r)
        | "-" -> Some (l - r)
        | "*" -> Some (l * r)
        | "/" -> Some (l / r)
        | _ -> None
      in
      eval_rpn @@ (string_of_int number :: rest)
  | [ single ] -> int_of_string_opt single
  | _ -> None
