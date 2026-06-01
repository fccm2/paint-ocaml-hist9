module P = Paint
let () =
  let mg = P.new_img () in
  let mg = P.add_clr 1 (1, 1, 1) mg in
  let mg = P.add_clr 0 (0, 1, 1) mg in

  let add_ltr ltr d mg (x, y) =
    match ltr with
    | 'C' ->
        let mg = P.add_pnt (x+3, y-8) d mg in
        let mg = P.add_pnt (x+2, y-7) d mg in
        let mg = P.add_pnt (x+1, y-6) d mg in
        let mg = P.add_pnt (x+1, y-5) d mg in
        let mg = P.add_pnt (x+1, y-4) d mg in
        let mg = P.add_pnt (x+1, y-3) d mg in
        let mg = P.add_pnt (x+1, y-2) d mg in
        let mg = P.add_pnt (x+2, y-1) d mg in
        let mg = P.add_pnt (x+3, y-0) d mg in

        let mg = P.add_pnt (x+4, y-8) d mg in
        let mg = P.add_pnt (x+4, y-0) d mg in

        let mg = P.add_pnt (x+5, y-8) d mg in
        let mg = P.add_pnt (x+5, y-0) d mg in

        let mg = P.add_pnt (x+6, y-8) d mg in
        let mg = P.add_pnt (x+6, y-0) d mg in

        let mg = P.add_pnt (x+7, y-7) d mg in
        let mg = P.add_pnt (x+7, y-1) d mg in

        (mg)

    | 'B' ->
        let mg = P.add_pnt (x+1, y-8) d mg in
        let mg = P.add_pnt (x+1, y-7) d mg in
        let mg = P.add_pnt (x+1, y-6) d mg in
        let mg = P.add_pnt (x+1, y-5) d mg in
        let mg = P.add_pnt (x+1, y-4) d mg in
        let mg = P.add_pnt (x+1, y-3) d mg in
        let mg = P.add_pnt (x+1, y-2) d mg in
        let mg = P.add_pnt (x+1, y-1) d mg in
        let mg = P.add_pnt (x+1, y-0) d mg in

        let mg = P.add_pnt (x+2, y-8) d mg in
        let mg = P.add_pnt (x+2, y-0) d mg in
        let mg = P.add_pnt (x+2, y-4) d mg in

        let mg = P.add_pnt (x+3, y-8) d mg in
        let mg = P.add_pnt (x+3, y-0) d mg in
        let mg = P.add_pnt (x+3, y-4) d mg in

        let mg = P.add_pnt (x+4, y-8) d mg in
        let mg = P.add_pnt (x+4, y-0) d mg in
        let mg = P.add_pnt (x+4, y-4) d mg in

        let mg = P.add_pnt (x+5, y-8) d mg in
        let mg = P.add_pnt (x+5, y-0) d mg in
        let mg = P.add_pnt (x+5, y-4) d mg in

        let mg = P.add_pnt (x+6, y-7) d mg in
        let mg = P.add_pnt (x+7, y-6) d mg in
        let mg = P.add_pnt (x+6, y-5) d mg in
        let mg = P.add_pnt (x+6, y-3) d mg in
        let mg = P.add_pnt (x+7, y-2) d mg in
        let mg = P.add_pnt (x+6, y-1) d mg in

        (mg)

    | 'A' ->
        let mg = P.add_pnt (x+3, y-7) d mg in
        let mg = P.add_pnt (x+2, y-6) d mg in
        let mg = P.add_pnt (x+1, y-5) d mg in
        let mg = P.add_pnt (x+1, y-4) d mg in
        let mg = P.add_pnt (x+1, y-3) d mg in
        let mg = P.add_pnt (x+1, y-2) d mg in
        let mg = P.add_pnt (x+1, y-1) d mg in
        let mg = P.add_pnt (x+1, y-0) d mg in

        let mg = P.add_pnt (x+4, y-8) d mg in
        let mg = P.add_pnt (x+5, y-7) d mg in
        let mg = P.add_pnt (x+6, y-6) d mg in
        let mg = P.add_pnt (x+7, y-5) d mg in
        let mg = P.add_pnt (x+7, y-4) d mg in
        let mg = P.add_pnt (x+7, y-3) d mg in
        let mg = P.add_pnt (x+7, y-2) d mg in
        let mg = P.add_pnt (x+7, y-1) d mg in
        let mg = P.add_pnt (x+7, y-0) d mg in

        let mg = P.add_pnt (x+2, y-3) d mg in
        let mg = P.add_pnt (x+3, y-3) d mg in
        let mg = P.add_pnt (x+4, y-3) d mg in
        let mg = P.add_pnt (x+5, y-3) d mg in
        let mg = P.add_pnt (x+6, y-3) d mg in

        (mg)
    | _ ->
        (mg)
  in
  let mg = add_ltr 'A' 0 mg (10, 15) in
  let mg = add_ltr 'B' 0 mg (20, 15) in
  let mg = add_ltr 'C' 0 mg (30, 15) in

  (*
  let mg = P.add_pnt (10, 15) 1 mg in
  *)

  P.print_img (0, 0, 90, 45) mg
