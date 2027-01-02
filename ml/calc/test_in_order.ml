open In_order

let pp_op ppf op =
  Fmt.string ppf
    (match op with Add -> "Add" | Sub -> "Sub" | Mul -> "Mul" | Div -> "Div")

let pp_token ppf = function
  | TNum n -> Fmt.pf ppf "TNum %d" n
  | TOp op -> Fmt.pf ppf "TOp %a" pp_op op
  | LParen -> Fmt.string ppf "LParen"
  | RParen -> Fmt.string ppf "RParen"

let rec pp_expr ppf = function
  | Num n -> Fmt.pf ppf "Num %d" n
  | Neg e -> Fmt.pf ppf "Neg (%a)" pp_expr e
  | Bin (op, a, b) -> Fmt.pf ppf "Bin (%a, %a, %a)" pp_op op pp_expr a pp_expr b

let tokens = Alcotest.(list (testable pp_token ( = )))
let expr = Alcotest.testable pp_expr ( = )

let case name typ want f =
  Alcotest.test_case name `Quick (fun () -> Alcotest.check typ name want (f ()))

let tokenizes s want = case s tokens want (fun () -> tokenize s)

let parses name ts want =
  case name Alcotest.(pair expr tokens) want (fun () -> parse_expr ts)

let evals name e want = case name Alcotest.int want (fun () -> eval e)
let solves s want = case s Alcotest.int want (fun () -> solve s)

let () =
  Alcotest.run "224 + 227 Basic Calculator"
    [
      ( "1 tokenize",
        [
          tokenizes "42" [ TNum 42 ];
          tokenizes " 1 + 23 " [ TNum 1; TOp Add; TNum 23 ];
          tokenizes "-(4/2)*3"
            [
              TOp Sub; LParen; TNum 4; TOp Div; TNum 2; RParen; TOp Mul; TNum 3;
            ];
        ] );
      ( "2 parse",
        [
          parses "1" [ TNum 1 ] (Num 1, []);
          parses "1-2-3 groups left"
            [ TNum 1; TOp Sub; TNum 2; TOp Sub; TNum 3 ]
            (Bin (Sub, Bin (Sub, Num 1, Num 2), Num 3), []);
          parses "1+2*3 binds * first"
            [ TNum 1; TOp Add; TNum 2; TOp Mul; TNum 3 ]
            (Bin (Add, Num 1, Bin (Mul, Num 2, Num 3)), []);
          parses "-1+2 negates only 1"
            [ TOp Sub; TNum 1; TOp Add; TNum 2 ]
            (Bin (Add, Neg (Num 1), Num 2), []);
          parses "1) leaves the paren" [ TNum 1; RParen ] (Num 1, [ RParen ]);
        ] );
      ( "3 eval",
        [
          evals "neg" (Neg (Num 5)) (-5);
          evals "bin" (Bin (Sub, Num 1, Bin (Mul, Num 2, Num 3))) (-5);
        ] );
      ( "4 solve",
        [
          solves "1 + 1" 2;
          solves "1-2-3" (-4);
          solves "100/10/5" 2;
          solves "3+2*2" 7;
          solves " 3+5 / 2 " 5;
          solves "-7/2" (-3);
          solves "2*(3+4) - -1" 15;
          solves "(1+(4+5+2)-3)+(6+8)" 23;
          solves "-(2+3)*2" (-10);
        ] );
    ]
