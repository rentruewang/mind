let suite is_balanced =
  let case text expected =
    Alcotest.test_case text `Quick (fun () ->
        Alcotest.check Alcotest.bool "balanced" expected (is_balanced text))
  in
  [
    case "([]{})" true;
    case "a(b)c" true;
    case "" true;
    case "([)]" false;
    case "((" false;
    case ")" false;
  ]

let () =
  Alcotest.run "brackets"
    [
      ("call stack", suite Mind.Brackets.is_balanced_1);
      ("stack", suite Mind.Brackets.is_balanced_2);
    ]
