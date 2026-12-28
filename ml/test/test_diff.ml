open Mind.Diff

(* Own types need a printer, to show on failure. *)
let change =
  let show = function
    | Keep line -> "  " ^ line
    | Remove line -> "- " ^ line
    | Add line -> "+ " ^ line
  in
  Alcotest.testable (Fmt.of_to_string show) ( = )

let case name before after expected =
  Alcotest.test_case name `Quick (fun () ->
      Alcotest.check (Alcotest.list change) "changes" expected
        (diff before after))

let () =
  Alcotest.run "diff"
    [
      ( "diff",
        [
          case "same" [ "a"; "b" ] [ "a"; "b" ] [ Keep "a"; Keep "b" ];
          case "add" [] [ "a" ] [ Add "a" ];
          case "remove" [ "a" ] [] [ Remove "a" ];
          case "insert" [ "a"; "c" ] [ "a"; "b"; "c" ]
            [ Keep "a"; Add "b"; Keep "c" ];
          case "change" [ "a"; "b"; "c" ] [ "a"; "x"; "c" ]
            [ Keep "a"; Remove "b"; Add "x"; Keep "c" ];
          case "move" [ "a"; "b"; "c" ] [ "b"; "c"; "a" ]
            [ Remove "a"; Keep "b"; Keep "c"; Add "a" ];
        ] );
    ]
