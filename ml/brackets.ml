(* Copyright (c) RenChu Wang - All Rights Reserved *)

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
let is_left = function
  | "[" | "(" | "{" -> true
  | "]" | ")" | "}" -> false
  | _ -> invalid_arg "Not handled."

let is_bracket = function
  | "[" | "(" | "{" | "]" | ")" | "}" -> true
  | _ -> false

let matching = function
  | "[" -> "]"
  | "(" -> ")"
  | "{" -> "}"
  | _ -> invalid_arg "Not handled."

let question_list question =
  question |> String.to_seq
  |> Seq.map (String.make 1)
  |> List.of_seq |> List.filter is_bracket

let is_balanced_1 (question : string) : bool =
  (* Match the matched ones, return the rest. If empty then we win.
     If starts with left, trim, if starts with right, keep. 
      
     Observe that this is more awkward than the imperative stack based version,
     becasue FP is less "powerful", and each recursive call is an implicit push,
     so we don't get to decide to push (no match) or pop (matched).*)
  let rec rest_not_matched = function
    | left :: rest as all when is_left left -> (
        match rest_not_matched rest with
        | next :: after when next = matching left -> rest_not_matched after
        | _ -> all (* failed: give back something non-empty *))
    | other -> other (* [] or a right bracket: stop here *)
  in

  [] = rest_not_matched @@ question_list question

let is_balanced_2 (question : string) : bool =
  (* This one is way closer to the imperative version.
     Maintain a stack and selectively recursive call the right one.*)
  let rec stack_based stack = function
    (* When terminate, stack should be empty. *)
    | [] -> stack = []
    | (("(" | "[" | "{") as left) :: rest -> stack_based (left :: stack) rest
    | ((")" | "]" | "}") as right) :: rest -> (
        match stack with
        | left :: below when right = matching left -> stack_based below rest
        | _ -> false (* No match possible *))
    | _ :: rest -> stack_based stack rest
  in
  stack_based [] @@ question_list question
