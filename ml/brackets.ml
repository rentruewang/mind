(* # is_balanced "([]{})";;
- : bool = true
# is_balanced "a(b)c";;
- : bool = true
# is_balanced "";;
- : bool = true
# is_balanced "([)]";;
- : bool = false
# is_balanced "((";;
- : bool = false
# is_balanced ")";;
- : bool = false *)

(* I know the imperative solution,
   which is push left bracket and pop while right and compare.
   but how to make a recursive solution (as a more FP solution)?

   Main challenge: I also know that stack can be emulated by call stack, but how?

   -> Start a recursion as a push operation to get rid of the intermediate.
 *)

let is_balanced (question : string) : bool =
  let is_left = function
    | "[" | "(" | "{" -> true
    | "]" | ")" | "}" -> false
    | _ -> invalid_arg "Not handled."
  in
  let is_right token = not @@ is_left token in
  let is_bracket = function
    | "[" | "(" | "{" | "]" | ")" | "}" -> true
    | _ -> false
  in
  let matching = function
    | "[" -> "]"
    | "(" -> ")"
    | "{" -> "}"
    | _ -> invalid_arg "Not handled."
  in

  (* Match the matched ones, return the rest. If empty then we win.
     If starts with left, trim, if starts with right, keep. *)
  let rec rest_not_matched = function
    | left :: rest as all when is_left left -> (
        match rest_not_matched rest with
        | next :: after when next = matching left -> rest_not_matched after
        | _ -> all (* failed: give back something non-empty *))
    | other -> other (* [] or a right bracket: stop here *)
  in

  let question_list : string list =
    question |> String.to_seq
    |> Seq.map (String.make 1)
    |> List.of_seq |> List.filter is_bracket
  in
  rest_not_matched question_list = []
