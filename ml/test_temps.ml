open Mind.Temps

let () =
  assert (
    daily_temps [ 73; 74; 75; 71; 69; 72; 76; 73 ] = [ 1; 1; 4; 2; 1; 1; 0; 0 ]);
  assert (daily_temps [ 30; 40; 50; 60 ] = [ 1; 1; 1; 0 ]);
  assert (daily_temps [ 30; 60; 90 ] = [ 1; 1; 0 ]);
  assert (daily_temps [ 50; 50; 51 ] = [ 2; 1; 0 ]);
  (* equal is not warmer *)
  assert (daily_temps [ 90; 80; 70 ] = [ 0; 0; 0 ]);
  assert (daily_temps [] = []);
  (* must be O(n) and stack-safe *)
  assert (
    List.length (daily_temps (List.init 1_000_000 (fun i -> -i))) = 1_000_000);
  print_endline "all passed"
