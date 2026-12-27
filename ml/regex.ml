type ch = Char of char | Any | Star

let rec chars = function
  | [] -> []
  | head :: rest ->
      (match head with
      | 'a' .. 'z' -> Char head
      | '.' -> Any
      | '*' -> Star
      | _ -> invalid_arg "Impossible")
      :: chars rest

let rec matches (pats : ch list) (text : char list) : bool =
  let head_match (p1 : ch) t1 = p1 = Char t1 || p1 = Any in
  match (pats, text) with
  | [], [] -> true
  | _ :: Star :: pr, [] -> matches pr []
  | _, [] | [], _ -> false
  | Star :: _, _ -> invalid_arg "No"
  (* Choose match or no match, up to me. *)
  | p1 :: Star :: pr, t1 :: tr ->
      matches pr text || (head_match p1 t1 && matches pats tr)
  | p1 :: pr, t1 :: tr -> head_match p1 t1 && matches pr tr

let explode s = List.of_seq (String.to_seq s)

let () =
  let check pattern text expected =
    let ok = matches (chars (explode pattern)) (explode text) = expected in
    print_endline ((if ok then "PASS  " else "FAIL  ") ^ pattern ^ "  " ^ text)
  in
  check "abc" "abc" true;
  check "abc" "ab" false;
  check "a.c" "axc" true;
  check "a*" "" true;
  check "a*" "aaa" true;
  check "a*b" "aaab" true;
  check "a*a" "aaa" true;
  check ".*" "anything" true;
  check "c*a*b" "aab" true;
  check "a.*z" "abcz" true;
  check "a.*z" "abc" false;
  check "ab*" "abbc" false
