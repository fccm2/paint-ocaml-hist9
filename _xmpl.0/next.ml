module P = Paint
module Fld = P.Fld
let () =
  let mg = P.new_img () in
  let mg = P.add_clr 0 (0, 0, 0) mg in
  let mg = P.add_clr 1 (1, 1, 1) mg in

  let mg = P.add_rct (0, 0, 12, 10) 1 mg in

  let ps = [
    (1, 4);
    (1, 5);

    (2, 3);
    (2, 6);

    (3, 2);
    (3, 7);

    (4, 1);
    (4, 8);

    (5, 3);
    (5, 6);

    (6, 3);
    (6, 6);

    (7, 3);
    (7, 6);

    (8, 3);
    (8, 6);
  ] in
  let ps = List.map (fun (x, y) -> (12-x-1, y)) ps in
  let mg = Fld.fld_init (fun mg p -> P.add_pnt p 0 mg) mg ps in

  P.print_img (0, 0, 12, 10) mg
