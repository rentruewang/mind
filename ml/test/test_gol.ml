open Mind

let case name grid expected =
  Alcotest.test_case name `Quick (fun () ->
      Alcotest.check
        (Alcotest.list Alcotest.string)
        "next" expected (Gol.step grid))

let () =
  Alcotest.run "gol"
    [
      ( "step",
        [
          case "lonely" [ "..."; ".#."; "..." ] [ "..."; "..."; "..." ];
          case "block"
            [ "...."; ".##."; ".##."; "...." ]
            [ "...."; ".##."; ".##."; "...." ];
          case "blinker" [ "..."; "###"; "..." ] [ ".#."; ".#."; ".#." ];
          case "corner" [ "##."; "#.."; "..." ] [ "##."; "##."; "..." ];
          case "not square" [ "###."; "...." ] [ ".#.."; ".#.." ];
          case "glider"
            [ ".#..."; "..#.."; "###.."; "....."; "....." ]
            [ "....."; "#.#.."; ".##.."; ".#..."; "....." ];
        ] );
    ]
