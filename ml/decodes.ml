type ch = Num of int | Left_br | Right_br | Char of char

let convert_one = function
  | '0' .. '9' as n -> Num (int_of_char n - int_of_char '0')
  | 'a' .. 'z' as c -> Char c
  | '[' -> Left_br
  | ']' -> Right_br
  | _ -> invalid_arg "Not possible"

let rec convert = function
  | [] -> []
  | x :: rest -> convert_one x :: convert rest

(* If in imperative programming, I can implicitly update the current state,
    then check if there are left over tokens. This is FP, so I have to return both. *)
let rec build_string list : string * ch list =
  match list with
  | [] -> ("", [])
  | Right_br :: rest -> ("", rest)
  | Left_br :: rest -> build_string rest
  | Char c :: rest ->
      let finished, others = build_string rest in
      (String.make 1 c ^ finished, others)
  | Num a :: Num b :: rest -> build_string @@ (Num ((10 * a) + b) :: rest)
  (* 2[a]b -> inner = a, but we must continue get b, or else if we exit,
      b would not be consumed. Return things from same stack frame in imperative. *)
  | Num a :: rest ->
      let inner, others = build_string rest in
      let level, others = build_string others in
      let inner_multiplied = List.init a (fun _ -> inner) |> String.concat "" in
      (inner_multiplied ^ level, others)
(* Note: this is bugged because it stops at first ],
    because in imperative, you only recurse for each [], so boundary is clear.
    Here you use recursion also for loops, so you can't tell them apart.

    utop # decode_string "2[a2[b]c]d";;
    - : string = "abbabbcd"
  | Num a :: rest ->
      let finished, others = build_string rest in
      let result = List.init a (fun _ -> finished) |> String.concat "" in
      (result, others) *)

let rec build_until_done list =
  match build_string list with
  | s, [] -> s
  | s, some -> s ^ build_until_done some

let decode_string (s : string) : string =
  let list = String.to_seq s |> List.of_seq |> convert in
  build_until_done list
