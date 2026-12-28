open Mind.Circle

let check input expected () =
  Alcotest.(check bool) input expected (is_bounded input)

let case input expected =
  let name = if input = "" then "(empty)" else input in
  Alcotest.test_case name `Quick (check input expected)

(* 4 passes always end facing north, so bounded <=> back at the origin *)
let oracle s =
  let r = String.fold_left step { x = 0; y = 0; dir = North } (s ^ s ^ s ^ s) in
  r.x = 0 && r.y = 0

(* every string of length n over G, L, R *)
let rec strings n =
  if n = 0 then [ "" ]
  else
    strings (n - 1) |> List.concat_map (fun s -> [ "G" ^ s; "L" ^ s; "R" ^ s ])

let test_exhaustive () =
  List.init 7 strings |> List.concat
  |> List.iter (fun s -> check s (oracle s) ())

let bounded = List.map (fun s -> case s true)
let unbounded = List.map (fun s -> case s false)

let () =
  Alcotest.run "robot"
    [
      ("no movement", bounded [ ""; "L"; "LLLL" ]);
      ("back at origin", bounded [ "GGLLGG"; "GLLG"; "GLGLGLGL" ]);
      ("ends turned", bounded [ "GL"; "GLG"; "GGRG"; "GLLGG" ]);
      ( "unbounded",
        unbounded [ "G"; "GG"; "GRGL"; "GLGR"; "LLLLG"; "LLGRR"; "GLGLGGLGL" ]
      );
      ( "exhaustive",
        [ Alcotest.test_case "length 0 to 6" `Quick test_exhaustive ] );
    ]
