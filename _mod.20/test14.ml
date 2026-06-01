module Fld = Paint.Fld
module P = Paint
let () =
  let mg = P.new_img () in
  let mg = P.add_clr 1 (1, 1, 1) mg in
  let mg = P.add_clr 0 (0, 0, 0) mg in
  let mg = P.add_rct (0, 0, 110, 20) 1 mg in

  let mg = P.add_ltr '0' 0 mg (5, 10) in
  let mg = P.add_ltr '1' 0 mg (15, 10) in
  let mg = P.add_ltr '2' 0 mg (25, 10) in
  let mg = P.add_ltr '3' 0 mg (35, 10) in
  let mg = P.add_ltr '4' 0 mg (45, 10) in
  let mg = P.add_ltr '5' 0 mg (55, 10) in
  let mg = P.add_ltr '6' 0 mg (65, 10) in
  let mg = P.add_ltr '7' 0 mg (75, 10) in
  let mg = P.add_ltr '8' 0 mg (85, 10) in
  let mg = P.add_ltr '9' 0 mg (95, 10) in

  P.print_img (0, 0, 110, 20) mg
