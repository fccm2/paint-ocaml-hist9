module P = Paint
module Lst = Paint.Lst
module Qdcv = P.Quad.Quad_curv
let () =
  let mg = P.new_img () in
  let mg = P.add_clr 0 (1, 1, 1) mg in

  let x, y = (10, 5) in
  let mg = P.add_pnt (x, y) 0 mg in

  let ps = ref [] in
  for t = 0 to 100 do
    let p0 = (2, 8) in
    let p1 = (6, 2) in
    let p2 = (9, 6) in
    let p = Qdcv.pnt (p0, p1, p2) t in
    ps := p :: !ps
  done;
  let mg = Lst.iter_appnd (P.add_pnt) 0 !ps mg in

  P.print_img (0, 0, 15, 10) mg
