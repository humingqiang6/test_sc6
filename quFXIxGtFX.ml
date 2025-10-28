(* OCaml program to calculate factorial recursively *)

let rec factorial n =
  if n <= 1 then
    1
  else
    n * factorial (n - 1)

(* Example usage *)
let () =
  print_int (factorial 5);
  print_newline ();
  print_int (factorial 0);
  print_newline ();
  print_int (factorial 10);
  print_newline ()
