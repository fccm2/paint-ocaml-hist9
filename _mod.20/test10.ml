module P = Paint
module Lst = Paint.Lst
module Cbcv = P.Cubic.Cub_curv
let () =
  let mg = P.new_img () in
  let mg = P.add_clr 0 (1, 1, 1) mg in

  let x, y = ( 4, 8) in
  let mg = P.add_pnt (x, y) 0 mg in

  let ps = ref [] in
  for t = 0 to 100 do
    let p0 = ( 4,  8) in
    let p1 = (20,  8) in
    let p2 = (20, 20) in
    let p3 = (40, 20) in
    let p = Cbcv.pnt (p0, p1, p2, p3) t in
    ps := p :: !ps
  done;
  let mg = Lst.iter_appnd (P.add_pnt) 0 !ps mg in

  P.print_img (0, 0, 45, 30) mg
