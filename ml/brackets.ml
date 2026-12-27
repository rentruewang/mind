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
   -> Return None in recursion or else we don't know sub expression answer,
      becasue when sub failed the parent will also fail.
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

  (* Match the matched ones, return the rest. If empty then we win. *)
  let rec rest_not_matched : string list -> string list option = function
    | token :: (next_one :: rest as headless) -> (
        if
          (* If is right side -> not a good expression *)
          is_right token
        then
          None
          (* If is left side, compare with next,
             or enter recursion to remove the middle ones.*)
        else
          let matching_token = matching token in
          if next_one = matching_token then rest_not_matched rest
          else
            match rest_not_matched headless with
            | Some popped -> rest_not_matched @@ (token :: popped)
            | None -> None (* Both the [single] case and the []. *))
    | [] -> Some []
    | [ _ ] -> None
  in

  let question_list : string list =
    question |> String.to_seq
    |> Seq.map (String.make 1)
    |> List.of_seq |> List.filter is_bracket
  in
  Option.is_some @@ rest_not_matched question_list
