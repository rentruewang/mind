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
  (* Note: this is bugged because it stops at first ],
      this is because in "normal" recursion, you only recurse for each [],
      but here you use recursion also for loops, so you can't tell them apart.
  
      utop # decode_string "2[a2[b]c]d";;
      - : string = "abbabbcd" *)
  | Left_br :: rest -> build_string rest
  | Char c :: rest ->
      let finished, others = build_string rest in
      (String.make 1 c ^ finished, others)
  | Num a :: others -> (
      match others with
      | Num b :: rest -> build_string @@ (Num ((10 * a) + b) :: rest)
      | rest ->
          let finished, others = build_string rest in
          let result = List.init a (fun _ -> finished) |> String.concat "" in
          (result, others)
      | _ -> failwith "Impossible")

let rec build_until_done list =
  match build_string list with
  | s, [] -> s
  | s, some -> s ^ build_until_done some

let decode_string (s : string) : string =
  let list = String.to_seq s |> List.of_seq |> convert in
  build_until_done list
