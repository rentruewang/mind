open Boolean

let rec pp ppf = function
  | Lit b -> Fmt.pf ppf "Lit %b" b
  | Not e -> Fmt.pf ppf "Not (%a)" pp e
  | And es -> Fmt.pf ppf "And [%a]" Fmt.(list ~sep:semi pp) es
  | Or es -> Fmt.pf ppf "Or [%a]" Fmt.(list ~sep:semi pp) es

let expr = Alcotest.testable pp ( = )

let evals name e want =
  Alcotest.test_case name `Quick (fun () ->
      Alcotest.(check bool) name want (eval e))

let parses s want =
  Alcotest.test_case s `Quick (fun () ->
      Alcotest.(check (pair expr (list char))) s want (parse_expr (explode s)))

let solves s want =
  Alcotest.test_case s `Quick (fun () -> Alcotest.(check bool) s want (solve s))

let () =
  Alcotest.run "1106 Parsing a Boolean Expression"
    [
      ( "1 eval",
        [
          evals "true" (Lit true) true;
          evals "false" (Lit false) false;
          evals "not" (Not (Lit false)) true;
          evals "and" (And [ Lit true; Lit false ]) false;
          evals "or" (Or [ Lit false; Lit true ]) true;
        ] );
      ( "2 parse_expr",
        [
          parses "t" (Lit true, []);
          parses "t,f)" (Lit true, [ ','; 'f'; ')' ]);
          parses "!(f)" (Not (Lit false), []);
          parses "&(t,f)" (And [ Lit true; Lit false ], []);
          parses "|(!(t),f),t" (Or [ Not (Lit true); Lit false ], [ ','; 't' ]);
        ] );
      ( "3 solve",
        [
          solves "f" false;
          solves "&(|(f))" false;
          solves "|(f,f,f,t)" true;
          solves "!(&(f,t))" true;
          solves "|(&(t,f,t),!(t))" false;
          solves "!(&(!(t),&(f),|(f)))" true;
        ] );
    ]
