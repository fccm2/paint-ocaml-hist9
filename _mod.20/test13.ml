module P = Paint
module Fld = P.Fld
let () =
  let mg = P.new_img () in
  let mg = P.add_clr 0 (0, 0, 0) mg in
  let mg = P.add_clr 1 (1, 1, 1) mg in
  let mg = P.add_rct (0, 0, 110, 20) 1 mg in
  let x, y = (95, 10) in
  let ps = [
    (x+3, y-8);
    (x+7, y-6);
    (x+7, y-5);
    (x+6, y-4);

    (x+2, y-7);
    (x+2, y-6);
    (x+2, y-5);
    (*
    (x+2, y-1);
    (x+2, y-2);
    (x+2, y-3);
    *)

    (x+3, y-4);
    (x+4, y-4);
    (x+5, y-4);
 
    (x+4, y-8);
    (x+5, y-8);
    (x+6, y-8);
    (x+7, y-7);

    (x+3, y-0);
    (x+4, y-0);
    (x+5, y-0);
    (x+6, y-0);
    (x+7, y-1);

    (x+7, y-2);
    (x+7, y-3);
  ] in
  let mg = Fld.fld_init (fun mg p -> P.add_pnt p 0 mg) mg ps in
  let x, y = (85, 10) in
  let ps = [
    (x+3, y-8);
    (x+7, y-6);
    (x+7, y-5);
    (x+6, y-4);

    (x+2, y-7);
    (x+2, y-6);
    (x+2, y-5);
    (x+2, y-1);
    (x+2, y-2);
    (x+2, y-3);

    (x+3, y-4);
    (x+4, y-4);
    (x+5, y-4);
 
    (x+4, y-8);
    (x+5, y-8);
    (x+6, y-8);
    (x+7, y-7);

    (x+3, y-0);
    (x+4, y-0);
    (x+5, y-0);
    (x+6, y-0);
    (x+7, y-1);

    (x+7, y-2);
    (x+7, y-3);
  ] in
  let mg = Fld.fld_init (fun mg p -> P.add_pnt p 0 mg) mg ps in
  let x, y = (75, 10) in
  let ps = [
    (x+7, y-8);
    (x+6, y-8);
    (x+5, y-8);
    (x+4, y-8);
    (x+3, y-8);
    (x+2, y-8);
    (x+1, y-8);

    (x+3, y-4);
    (x+5, y-4);

    (x+6, y-7);
    (x+5, y-6);
    (x+4, y-5);
    (x+4, y-4);
    (x+4, y-3);
    (x+4, y-2);
    (x+4, y-1);
    (x+4, y-0);
  ] in
  let mg = Fld.fld_init (fun mg p -> P.add_pnt p 0 mg) mg ps in
  let x, y = (65, 10) in
  let ps = [
    (x+6, y-4);

    (x+2, y-6);
    (x+2, y-5);
    (x+2, y-4);
    (x+2, y-3);
    (x+2, y-2);
    (x+2, y-1);

    (x+7, y-1);
    (x+7, y-2);
    (x+7, y-3);

    (x+5, y-4);
    (x+4, y-4);
    (x+3, y-4);
 
    (x+3, y-7);
    (x+4, y-8);
    (x+5, y-8);
    (x+6, y-8);

    (x+3, y-0);
    (x+4, y-0);
    (x+5, y-0);
    (x+6, y-0);
  ] in
  let mg = Fld.fld_init (fun mg p -> P.add_pnt p 0 mg) mg ps in
  let x, y = (55, 10) in
  let ps = [
    (x+2, y-0);
    (x+1, y-1);
 
    (x+3, y-0);
    (x+4, y-0);
    (x+5, y-0);
    (x+6, y-0);
    (x+7, y-1);

    (x+7, y-2);
    (x+7, y-3);
 
    (x+6, y-8);
    (x+5, y-8);
    (x+4, y-8);
    (x+3, y-8);
    (x+2, y-8);

    (x+1, y-8);
    (x+1, y-7);
    (x+1, y-6);
    (x+1, y-5);

    (x+2, y-5);
    (x+3, y-5);
    (x+4, y-5);
    (x+5, y-5);
    (x+6, y-5);
    (x+7, y-4);
  ] in
  let mg = Fld.fld_init (fun mg p -> P.add_pnt p 0 mg) mg ps in
  let x, y = (45, 10) in
  let ps = [
    (x+2, y-3);
    (x+3, y-3);
    (x+4, y-3);
    (x+5, y-3);
    (x+7, y-3);

    (x+1, y-3);
    (x+2, y-4);
    (x+3, y-5);
    (x+4, y-6);
    (x+5, y-7);
 
    (x+6, y-8);
    (x+6, y-7);
    (x+6, y-6);
    (x+6, y-5);
    (x+6, y-4);
    (x+6, y-3);
    (x+6, y-2);
    (x+6, y-1);
    (x+6, y-0);
  ] in
  let mg = Fld.fld_init (fun mg p -> P.add_pnt p 0 mg) mg ps in
  let x, y = (35, 10) in
  let ps = [
    (x+3, y-8);
    (x+2, y-7);
    (x+2, y-6);
    (x+7, y-6);
    (x+7, y-5);
    (x+6, y-4);

    (x+5, y-4);
 
    (x+4, y-8);
    (x+5, y-8);
    (x+6, y-8);
    (x+7, y-7);

    (x+2, y-1);
    (x+3, y-0);
    (x+4, y-0);
    (x+5, y-0);
    (x+6, y-0);
    (x+7, y-1);

    (x+7, y-2);
    (x+7, y-3);
  ] in
  let mg = Fld.fld_init (fun mg p -> P.add_pnt p 0 mg) mg ps in
  let x, y = (25, 10) in
  let ps = [
    (x+3, y-8);
    (x+2, y-7);
    (x+2, y-6);
    (x+7, y-6);
    (x+7, y-5);
    (x+6, y-4);
 
    (x+3, y-1);
    (x+4, y-2);
    (x+5, y-3);
 
    (x+2, y-0);
    (x+3, y-0);
    (x+4, y-0);
    (x+5, y-0);
    (x+6, y-0);
    (x+7, y-0);
 
    (x+4, y-8);
    (x+5, y-8);
    (x+6, y-8);
    (x+7, y-7);
  ] in
  let mg = Fld.fld_init (fun mg p -> P.add_pnt p 0 mg) mg ps in
  let x, y = (15, 10) in
  let ps = [
    (x+2, y-6);
    (x+3, y-7);
    (x+4, y-8);
 
    (x+3, y-0);
    (x+4, y-0);
    (x+5, y-0);
 
    (x+4, y-7);
    (x+4, y-6);
    (x+4, y-5);
    (x+4, y-4);
    (x+4, y-3);
    (x+4, y-2);
    (x+4, y-1);
  ] in
  let mg = Fld.fld_init (fun mg p -> P.add_pnt p 0 mg) mg ps in
  let x, y = (5, 10) in
  let ps = [
    (x+2, y-8);
    (x+1, y-7);
    (x+1, y-6);
    (x+1, y-5);
    (x+1, y-4);
    (x+1, y-3);
    (x+1, y-2);
    (x+1, y-1);
    (x+2, y-0);
 
    (x+3, y-8);
    (x+3, y-0);
 
    (x+4, y-8);
    (x+4, y-0);
 
    (x+5, y-8);
    (x+5, y-0);
 
    (x+6, y-8);
    (x+6, y-0);
 
    (x+4, y-5);
    (x+4, y-4);
    (x+4, y-3);

    (x+7, y-7);
    (x+7, y-6);
    (x+7, y-5);
    (x+7, y-4);
    (x+7, y-3);
    (x+7, y-2);
    (x+7, y-1);
  ] in
  let mg = Fld.fld_init (fun mg p -> P.add_pnt p 0 mg) mg ps in
  P.print_img (0, 0, 110, 20) mg
