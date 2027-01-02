open Mind.Regex

let case pattern text expected =
  Alcotest.test_case
    (pattern ^ " " ^ text)
    `Quick
    (fun () ->
      Alcotest.check Alcotest.bool "matches" expected
        (matches (chars (explode pattern)) (explode text)))

let () =
  Alcotest.run "regex"
    [
      ( "matches",
        [
          case "abc" "abc" true;
          case "abc" "ab" false;
          case "a.c" "axc" true;
          case "a*" "" true;
          case "a*" "aaa" true;
          case "a*b" "aaab" true;
          case "a*a" "aaa" true;
          case ".*" "anything" true;
          case "c*a*b" "aab" true;
          case "a.*z" "abcz" true;
          case "a.*z" "abc" false;
          case "ab*" "abbc" false;
          case "a*b*" "" true;
          case "a*b*" "a" true;
        ] );
    ]
