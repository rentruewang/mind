type ch = Num of int | Left_br | Right_br | Char of char

let convert_one = function
  | '0' .. '9' as n -> Num (int_of_char n)
  | 'a' .. 'z' as c -> Char c
  | '[' -> Left_br
  | ']' -> Right_br
  | _ -> invalid_arg "Not possible"

let rec convert = function
  | [] -> []
  | x :: rest -> convert_one x :: convert rest

(* let rec build_string = function
  | [] -> ""
  | Char c :: rest -> String.make 1 c ^ build_string rest
  | Num a :: Num b :: rest -> build_string @@ (Num ((10 * a) + b) :: rest)
  | Num a :: rest -> build_string *)

let decode_string (s : string) : string =
  let list = String.to_seq s |> List.of_seq |> convert in

  failwith "TODO"

let () =
  assert (decode_string "3[a]2[bc]" = "aaabcbc");
  assert (decode_string "3[a2[c]]" = "accaccacc");
  (* nested *)
  assert (decode_string "2[abc]3[cd]ef" = "abcabccdcdcdef");
  assert (decode_string "10[a]" = String.make 10 'a');
  (* multi-digit *)
  assert (decode_string "abc" = "abc");
  assert (decode_string "" = "");
  print_endline "all passed"
