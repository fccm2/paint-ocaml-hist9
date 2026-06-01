module Fld = Paint.Fld
module P = Paint
let () =
  let mg = P.new_img () in
  let mg = P.add_clr 1 (1, 1, 1) mg in
  let mg = P.add_clr 0 (0, 0, 0) mg in
  let mg = P.add_rct (0, 0, 282, 33) 1 mg in

  let mg = P.add_ltr 'a' 0 mg (10, 25) in
  let mg = P.add_ltr 'b' 0 mg (20, 25) in
  let mg = P.add_ltr 'c' 0 mg (30, 25) in
  let mg = P.add_ltr 'd' 0 mg (40, 25) in
  let mg = P.add_ltr 'e' 0 mg (50, 25) in

  let mg = P.add_ltr 'f' 0 mg (60, 25) in
  let mg = P.add_ltr 'g' 0 mg (70, 25) in
  let mg = P.add_ltr 'h' 0 mg (80, 25) in
  let mg = P.add_ltr 'i' 0 mg (90, 25) in
  let mg = P.add_ltr 'j' 0 mg (100, 25) in
  let mg = P.add_ltr 'k' 0 mg (110, 25) in
  let mg = P.add_ltr 'l' 0 mg (120, 25) in
  let mg = P.add_ltr 'm' 0 mg (130, 25) in
  let mg = P.add_ltr 'n' 0 mg (140, 25) in
  let mg = P.add_ltr 'o' 0 mg (150, 25) in

  let mg = P.add_ltr 'p' 0 mg (160, 25) in
  let mg = P.add_ltr 'q' 0 mg (170, 25) in
  let mg = P.add_ltr 'r' 0 mg (180, 25) in
  let mg = P.add_ltr 's' 0 mg (190, 25) in
  let mg = P.add_ltr 't' 0 mg (200, 25) in
  let mg = P.add_ltr 'u' 0 mg (210, 25) in
  let mg = P.add_ltr 'v' 0 mg (220, 25) in
  let mg = P.add_ltr 'w' 0 mg (230, 25) in

  let mg = P.add_ltr 'x' 0 mg (240, 25) in
  let mg = P.add_ltr 'y' 0 mg (250, 25) in
  let mg = P.add_ltr 'z' 0 mg (260, 25) in

  let mg = P.add_ltr 'A' 0 mg (10, 11) in
  let mg = P.add_ltr 'B' 0 mg (20, 11) in
  let mg = P.add_ltr 'C' 0 mg (30, 11) in
  let mg = P.add_ltr 'D' 0 mg (40, 11) in
  let mg = P.add_ltr 'E' 0 mg (50, 11) in
  let mg = P.add_ltr 'F' 0 mg (60, 11) in
  let mg = P.add_ltr 'G' 0 mg (70, 11) in
  let mg = P.add_ltr 'H' 0 mg (80, 11) in
  let mg = P.add_ltr 'I' 0 mg (90, 11) in
  let mg = P.add_ltr 'J' 0 mg (100, 11) in
  let mg = P.add_ltr 'K' 0 mg (110, 11) in
  let mg = P.add_ltr 'L' 0 mg (120, 11) in
  let mg = P.add_ltr 'M' 0 mg (130, 11) in
  let mg = P.add_ltr 'N' 0 mg (140, 11) in
  let mg = P.add_ltr 'O' 0 mg (150, 11) in
  let mg = P.add_ltr 'P' 0 mg (160, 11) in
  let mg = P.add_ltr 'Q' 0 mg (170, 11) in
  let mg = P.add_ltr 'R' 0 mg (180, 11) in
  let mg = P.add_ltr 'S' 0 mg (190, 11) in
  let mg = P.add_ltr 'T' 0 mg (200, 11) in
  let mg = P.add_ltr 'U' 0 mg (210, 11) in
  let mg = P.add_ltr 'V' 0 mg (220, 11) in
  let mg = P.add_ltr 'W' 0 mg (230, 11) in
  let mg = P.add_ltr 'X' 0 mg (240, 11) in
  let mg = P.add_ltr 'Y' 0 mg (250, 11) in
  let mg = P.add_ltr 'Z' 0 mg (260, 11) in

  (*
  let mg = P.add_pnt (10, 15) 1 mg in
  *)

  P.print_img (0, 0, 282, 33) mg

