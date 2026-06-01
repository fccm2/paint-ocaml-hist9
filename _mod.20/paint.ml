module Fld = struct
  let fld_init f init lst =
    let rec aux temp_res lst =
      match lst with
      | v::tl -> aux (f temp_res v) tl
      | [] -> temp_res
    in
    aux init lst
  let fld f init n =
    let rec aux d temp_res =
      if d>=n then temp_res else
      let res_next = f d temp_res in
      aux (d+1) res_next
    in
    aux 0 init
end
module Lst = struct
  let iter_appnd f d ps mg =
    let rec aux_iter ps mg =
      match ps with
      | p :: ps -> aux_iter ps (f (p) d mg)
      | [] -> mg
    in
    aux_iter ps mg

  let diff ps0 ps1 =
    let is_in p ps =
      let rec aux_in ps =
        match ps with
        | p0::ps -> if p0 = p then true else aux_in ps
        | [] -> false
      in
      aux_in ps
    in
    let rec aux ps0 ps1 cc =
      match ps0 with
      | p::ps0 -> if is_in p ps1 then aux ps0 ps1 cc else aux ps0 ps1 (p::cc)
      | [] -> cc
    in
    aux ps0 ps1 []
  let lst_fltr f lst =
    let rec aux lst cc =
      match lst with
      | v::tl -> aux tl (if f v then (v::cc) else cc)
      | [] -> cc
    in
    aux lst []
  let rev_append this lst =
    let rec aux_appd this lst =
      match this with
      | v::tl -> aux_appd tl (v::lst)
      | [] -> lst
    in
    aux_appd this lst
  let ass_find key lst =
    let rec aux lst =
      match lst with
      | (this_key, this_ass)::lst -> if this_key = key then this_ass else aux lst
      | [] -> raise Not_found
    in
    aux lst
end

let new_img () =
  [], []

let add_pnt (x, y) d img =
  match img with
  | pnt, clr ->
    (((x, y), d)::pnt, clr)

let add_crl (xc, yc) r d mg =
  let x1, y1 = (xc+r, yc+r) in
  let x0, y0 = (xc-r, yc-r) in
  let w, h = (x1-x0+1, y1-y0+1) in
  let x, y = (x0, y0) in
  let mg =
    Fld.fld (fun i mg ->
      Fld.fld (fun j mg ->
        let ti = xc - (i+x) in
        let tj = yc - (j+y) in
        let td = (ti * ti) + (tj * tj) in
        if td < (r * r)
        then add_pnt (i+x, j+y) d mg else mg
      ) mg h
    ) mg w
  in
  (mg)

let new_ln_h (x0, x1) y =
  let x0, x1 = if x0 < x1 then x0, x1 else x1, x0 in
  let rec iter_acc = (fun cc x ->
    if x <= x1 then iter_acc ((x, y)::cc) (x+1) else cc
  ) in
  let cc = iter_acc [] x0 in
  (cc)

let new_ln_v x (y0, y1) =
  let y0, y1 = if y0 < y1 then y0, y1 else y1, y0 in
  let rec iter_acc = (fun cc y ->
    if y <= y1 then iter_acc ((x, y)::cc) (y+1) else cc
  ) in
  let cc = iter_acc [] y0 in
  (cc)

let new_crl (xc, yc) r =
  let x1, y1 = (xc+r, yc+r) in
  let x0, y0 = (xc-r, yc-r) in
  let rec iter_acc = (fun cc y ->
    if y <= y1 then begin
      let h_ln = new_ln_h (x0, x1) y in
      let h_ln = Lst.lst_fltr (fun (x, y) ->
        let ti, tj = x - xc, y - yc in
        if ((ti * ti) + (tj * tj)) < (r * r) then true else false) h_ln in
      let cc = Lst.rev_append h_ln cc in
      iter_acc cc (y+1)
    end else cc
  ) in
  let cc = iter_acc [] y0 in
  (cc)

let new_rct (x, y, w, h) =
  let x0, x1 = x, x+w in
  let y0, y1 = y, y+h in
  let rec iter_acc = (fun cc y ->
    if y <= y1 then begin
      let h_ln = new_ln_h (x0, x1) y in
      let cc = Lst.rev_append h_ln cc in
      iter_acc cc (y+1)
    end else cc
  ) in
  let cc = iter_acc [] y0 in
  (cc)

let add_rct (x, y, w, h) d mg =
  let mg =
    Fld.fld (fun i mg ->
      Fld.fld (fun j mg ->
        add_pnt (i+x, j+y) d mg
      ) mg h
    ) mg w
  in
  (mg)

let add_clr d (r, g, b) img =
  match img with
  | pnt, clr ->
    (pnt, (d, (r, g, b))::clr)

let add_rgb d (r, g, b) img =
  match img with
  | pnt, clr ->
    (pnt, (d, (r, g, b))::clr)

 (*
  * (0, 0, 360, 240)
  *
  * (10, 10, 140, 90)
  *)
let print_img (x, y, w, h) img =
  print_endline "P3";
  print_endline ((string_of_int w) ^ " " ^ (string_of_int h));
  print_endline ("255");
  for j=y to pred (h-y) do
  for i=x to pred (w-x) do
  try
    match img with
    | pnt, clr ->
      let this_pnt_key = Lst.ass_find (i, j) pnt in
      let this_color = Lst.ass_find this_pnt_key (clr) in
      let r, g, b = this_color in
      let r, g, b = (r * 255, g * 255, b * 255) in
      if i<>0 then print_string (" ");
      print_string ((string_of_int r) ^ " " ^ (string_of_int g) ^ " " ^ (string_of_int b));
  with Not_found ->
    if i<>0 then
    print_string (" ");
    print_string ((string_of_int 0) ^ " " ^ (string_of_int 0) ^ " " ^ (string_of_int 0));
  done ;
  print_newline ();
  done


let print_rgb (x, y, w, h) img =
  print_endline "P3";
  print_endline ((string_of_int w) ^ " " ^ (string_of_int h));
  print_endline ("255");
  for j=y to pred (h-y) do
  for i=x to pred (w-x) do
  try
    match img with
    | pnt, clr ->
      let this_pnt_key = Lst.ass_find (i, j) pnt in
      let this_color = Lst.ass_find this_pnt_key (clr) in
      let r, g, b = this_color in
      let r, g, b = (r, g, b) in
      if i<>0 then print_string (" ");
      print_string ((string_of_int r) ^ " " ^ (string_of_int g) ^ " " ^ (string_of_int b));
  with Not_found ->
    if i<>0 then
    print_string (" ");
    print_string ((string_of_int 0) ^ " " ^ (string_of_int 0) ^ " " ^ (string_of_int 0));
  done ;
  print_newline ();
  done


type pnt = (int * int)
type ndx = int
type clr = (int * int * int)
type mg = (pnt * ndx) list * (ndx * clr) list


let add_ln_bk (ax, ay) (bx, by) d mg =

  let x0 = ax in
  let x2 = bx in
  let x1 = (ax + bx) / 2 in

  let y0 = ay in
  let y1 = by in

  let ps0 = new_ln_h (x0, x1) y0 in
  let ps4 = new_ln_v x1 (y0, y1) in
  let ps1 = new_ln_h (x1, x2) y1 in

  let mg = Lst.iter_appnd (add_pnt) d ps0 mg in
  let mg = Lst.iter_appnd (add_pnt) d ps4 mg in
  let mg = Lst.iter_appnd (add_pnt) d ps1 mg in

  (mg)


let strk_rct (x, y, w, h) d mg =
  let ax, ay = (x, y) in
  let bx, by = (x+w, y+h) in

  let x0, x1 = ax, bx in
  let y0, y1 = ay, by in

  let ps0 = new_ln_v x0 (y0, y1) in
  let ps1 = new_ln_v x1 (y0, y1) in

  let ps5 = new_ln_h (x0, x1) y0 in
  let ps4 = new_ln_h (x0, x1) y1 in

  let mg = Lst.iter_appnd (add_pnt) d ps0 mg in
  let mg = Lst.iter_appnd (add_pnt) d ps4 mg in
  let mg = Lst.iter_appnd (add_pnt) d ps1 mg in
  let mg = Lst.iter_appnd (add_pnt) d ps5 mg in

  (mg)


let interv_map ab cd (e) =
  let a, b = (ab) in
  let c, d = (cd) in
  let ab_diff = (b - a) in
  let cd_diff = (d - c) in
  let f = (e - a) in
  ((f * cd_diff) / ab_diff) + c

let new_ln (x0, y0) (x1, y1) =
  let ab = (x0, x1) in
  let cd = (y0, y1) in
  let xd = if x1 > x0 then x1 - x0 else x0 - x1 in
  let yd = if y1 > y0 then y1 - y0 else y0 - y1 in
  let ps = ref [] in
  if xd > yd then
    for e = x0 to x1 do
      let r = interv_map ab cd (e) in
      let x, y = (e, r) in
      ps := (x, y) :: !ps
    done
  else
    for e = y0 to y1 do
      let r = interv_map cd ab (e) in
      let x, y = (r, e) in
      ps := (x, y) :: !ps
    done
  ; !ps
;;


let add_ln (x0, y0) (x1, y1) d mg =
  let ps = new_ln (x0, y0) (x1, y1) in

  let rec aux_iter ps mg =
    match ps with
    | p :: ps -> aux_iter ps (add_pnt (p) d mg)
    | [] -> mg
  in
  aux_iter ps mg

module Vec2d = struct
type vec2d = int * int  (* x, y *)

let add (ax, ay) (bx, by) =
  (ax + bx,
   ay + by)

let sub (ax, ay) (bx, by) =
  (ax - bx,
   ay - by)

let mul (x, y) k =
  (x * k,
   y * k)

let div (x, y) k =
  (x / k,
   y / k)

let ( +. ) = add ;;
let ( -. ) = sub ;;
let ( *. ) = mul ;;
let ( /. ) = div ;;
end

module Quad = struct
module Quad_curv = struct
  let interval = (0, 100)

  let pnt (p0, p1, p2) t =
    let ti = 100 - t in
    Vec2d.(
      ( p0 *. ((ti * ti) / 100) +.
        p1 *. ((2 * ti * t) / 100) +.
        p2 *. ((t * t) / 100)
      ) /. 100
    )

end
end

module Cubic = struct
module Cub_curv = struct
  let interval = (0, 100)

  let pnt (p1, p2, p3, p4) t =
    let ti = 100 - t in
    let ti2 = ti * ti in
    let ti3 = ti * ti2 in
    let t2 = t * t in
    let t3 = t * t2 in
    Vec2d.(
      ( p1 *. (ti3 / 100_00) +.
        p2 *. ((3 * ti2 * t) / 100_00) +.
        p3 *. ((3 * ti * t2) / 100_00) +.
        p4 *. (t3 / 100_00)
      ) /. 100
    )

end
end


let new_cb (p0, p1, p2, p3) =
  let ps = ref [] in
  for t = 0 to 100 do
    let p = Cubic.Cub_curv.pnt (p0, p1, p2, p3) t in
    ps := p :: !ps
  done;
  !ps

let new_qd (p0, p1, p2) =
  let ps = ref [] in
  for t = 0 to 100 do
    let p = Quad.Quad_curv.pnt (p0, p1, p2) t in
    ps := p :: !ps
  done;
  !ps


let add_cb (p0, p1, p2, p3) d mg =
  let ps = new_cb (p0, p1, p2, p3) in
  let mg = Fld.fld_init (fun mg p -> add_pnt p d mg) mg ps in
  (mg)

let add_qd (p0, p1, p2) d mg =
  let ps = new_qd (p0, p1, p2) in
  let mg = Fld.fld_init (fun mg p -> add_pnt p d mg) mg ps in
  (mg)

let ltr_9_ps (x, y) = [
  (x+3, y-8);
  (x+7, y-6);
  (x+7, y-5);
  (x+6, y-4);

  (x+2, y-7);
  (x+2, y-6);
  (x+2, y-5);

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
]
let ltr_8_ps (x, y) = [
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
]
let ltr_7_ps (x, y) = [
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
]
let ltr_6_ps (x, y) = [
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
]
let ltr_5_ps (x, y) = [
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
]
let ltr_4_ps (x, y) = [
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
]
let ltr_3_ps (x, y) = [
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
]
let ltr_2_ps (x, y) = [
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
]
let ltr_1_ps (x, y) = [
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
]
let ltr_0_ps (x, y) = [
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
]


let ltr_z_ps (x, y) = [
  (x+1, y-0);
  (x+2, y-0);
  (x+3, y-0);
  (x+4, y-0);
  (x+5, y-0);

  (x+1, y-4);
  (x+2, y-4);
  (x+3, y-4);
  (x+4, y-4);
  (x+5, y-4);

  (x+2, y-1);
  (x+3, y-2);
  (x+4, y-3);
]
let ltr_y_ps (x, y) = [
  (x+3, y-0);
  (x+3, y-1);

  (x+3, y-2);
  (x+4, y-3);
  (x+5, y-4);

  (x+2, y-3);
  (x+1, y-4);
]
let ltr_x_ps (x, y) = [
  (x+1, y-0);
  (x+2, y-1);
  (x+3, y-2);
  (x+4, y-3);
  (x+5, y-4);

  (x+2, y-3);
  (x+1, y-4);

  (x+4, y-1);
  (x+5, y-0);
]
let ltr_w_ps (x, y) = [
  (x+1, y-2);
  (x+2, y-1);
  (x+3, y-0);
  (x+4, y-1);
  (x+5, y-0);

  (x+1, y-3);
  (x+1, y-4);

  (x+6, y-1);
  (x+7, y-2);

  (x+7, y-3);
  (x+7, y-4);
]
let ltr_v_ps (x, y) = [
  (x+1, y-2);
  (x+2, y-1);
  (x+3, y-0);
  (x+4, y-1);

  (x+1, y-3);
  (x+1, y-4);

  (x+5, y-2);
  (x+5, y-3);
  (x+5, y-4);
]
let ltr_u_ps (x, y) = [
  (x+2, y-0);
  (x+1, y-1);

  (x+3, y-0);
  (x+4, y-0);
  (x+5, y-0);
  (x+6, y-1);
  (x+6, y-2);
  (x+6, y-3);

  (x+1, y-2);
  (x+1, y-3);
  (x+1, y-4);

  (x+6, y-4);
]
let ltr_t_ps (x, y) = [
  (x+2, y-0);
  (x+1, y-1);
  (x+1, y-2);
  (x+1, y-3);
  (x+1, y-4);
  (x+1, y-5);
  (x+1, y-6);

  (x+2, y-4);
  (x+3, y-4);
  (x+3, y-0);
]
let ltr_s_ps (x, y) = [
  (x+1, y-1);
  (x+2, y-0);
  (x+3, y-0);
  (x+4, y-0);
  (x+5, y-0);

  (x+6, y-1);
  (x+6, y-2);
  (x+5, y-3);

  (x+4, y-3);
  (x+3, y-3);
  (x+2, y-3);

  (x+1, y-4);
  (x+2, y-5);

  (x+3, y-5);
  (x+4, y-5);
  (x+5, y-5);
]
let ltr_r_ps (x, y) = [
  (x+1, y-0);
  (x+1, y-1);
  (x+1, y-2);
  (x+1, y-3);
  (x+1, y-4);
  (x+1, y-5);

  (x+2, y-4);
  (x+3, y-5);

  (x+4, y-5);
]
let ltr_q_ps (x, y) = [
  (x+2, y-0);
  (x+1, y-1);

  (x+3, y-0);
  (x+4, y-0);
  (x+5, y-0);
  (x+6, y-0);
  (x+7, y-1);

  (x+1, y-2);
  (x+1, y-3);
  (x+1, y-4);
  (x+2, y-5);
  (x+3, y-5);
  (x+4, y-5);
  (x+5, y-5);
  (x+6, y-5);
  (x+7, y-4);

  (x+7, y-2);
  (x+7, y-3);

  (x+7, y-0);
  (x+7, y+1);
  (x+7, y+2);
  (x+7, y+3);
]
let ltr_p_ps (x, y) = [
  (x+2, y-0);
  (x+1, y-1);

  (x+1, y-0);

  (x+3, y-0);
  (x+4, y-0);
  (x+5, y-0);
  (x+6, y-0);
  (x+7, y-1);
  (x+7, y-2);
  (x+7, y-3);
  (x+7, y-4);

  (x+1, y-2);
  (x+1, y-3);

  (x+1, y-4);

  (x+2, y-5);
  (x+3, y-5);
  (x+4, y-5);
  (x+5, y-5);
  (x+6, y-5);

  (x+1, y+1);
  (x+1, y+2);
  (x+1, y+3);
]
let ltr_o_ps (x, y) = [
  (x+2, y-0);
  (x+1, y-1);

  (x+3, y-0);
  (x+4, y-0);
  (x+5, y-0);
  (x+6, y-0);
  (x+7, y-1);

  (x+1, y-2);
  (x+1, y-3);
  (x+1, y-4);
  (x+2, y-5);
  (x+3, y-5);
  (x+4, y-5);
  (x+5, y-5);
  (x+6, y-5);
  (x+7, y-4);

  (x+7, y-2);
  (x+7, y-3);
]
let ltr_n_ps (x, y) = [
  (x+1, y-0);
  (x+1, y-1);
  (x+1, y-2);
  (x+1, y-3);
  (x+1, y-4);
  (x+1, y-5);
  (x+2, y-5);
  (x+3, y-5);
  (x+4, y-5);
  (x+5, y-5);
  (x+6, y-4);

  (x+6, y-3);
  (x+6, y-2);
  (x+6, y-1);
  (x+6, y-0);
]
let ltr_m_ps (x, y) = [
  (x+1, y-0);
  (x+1, y-1);
  (x+1, y-2);
  (x+1, y-3);
  (x+1, y-4);
  (x+1, y-5);
  (x+2, y-5);
  (x+3, y-5);
  (x+4, y-4);
  (x+5, y-5);
  (x+6, y-5);
  (x+7, y-4);

  (x+4, y-3);

  (x+7, y-3);
  (x+7, y-2);
  (x+7, y-1);
  (x+7, y-0);
]
let ltr_l_ps (x, y) = [
  (x+2, y-0);
  (x+1, y-1);
  (x+1, y-2);
  (x+1, y-3);
  (x+1, y-4);
  (x+1, y-5);
  (x+1, y-6);
  (x+1, y-7);
]
let ltr_k_ps (x, y) = [
  (x+1, y-0);
  (x+1, y-1);
  (x+1, y-2);
  (x+1, y-3);
  (x+1, y-4);
  (x+1, y-5);
  (x+1, y-6);
  (x+1, y-7);

  (x+2, y-2);
  (x+3, y-2);

  (x+4, y-3);
  (x+4, y-1);

  (x+5, y-4);
  (x+5, y-0);
]
let ltr_j_ps (x, y) = [
  (x+4, y+1);
  (x+4, y+2);
  (x+3, y+3);
  (x+2, y+3);

  (x+4, y-0);
  (x+4, y-1);
  (x+4, y-2);
  (x+4, y-3);
  (x+4, y-4);

  (x+3, y-4);
  (x+5, y-4);

  (x+4, y-6);
]
let ltr_i_ps (x, y) = [
  (x+3, y-0);
  (x+5, y-0);

  (x+4, y-0);
  (x+4, y-1);
  (x+4, y-2);
  (x+4, y-3);
  (x+4, y-4);

  (x+3, y-4);
  (x+5, y-4);

  (x+4, y-6);
]
let ltr_h_ps (x, y) = [
  (x+1, y-0);
  (x+1, y-1);
  (x+1, y-2);
  (x+1, y-3);
  (x+1, y-4);
  (x+1, y-5);
  (x+1, y-6);
  (x+1, y-7);

  (x+7, y-0);
  (x+7, y-1);
  (x+7, y-2);
  (x+7, y-3);

  (x+2, y-4);
  (x+3, y-4);
  (x+4, y-4);
  (x+5, y-4);
  (x+6, y-4);
]
let ltr_g_ps (x, y) = [
  (x+2, y-0);
  (x+1, y-1);

  (x+3, y-0);
  (x+4, y-0);
  (x+5, y-0);
  (x+6, y-0);
  (x+7, y-0);
  (x+7, y-1);
  (x+7, y-2);
  (x+7, y-3);

  (x+1, y-2);
  (x+1, y-3);
  (x+2, y-4);
  (x+3, y-4);
  (x+4, y-4);
  (x+5, y-4);
  (x+6, y-4);

  (x+7, y+1);
  (x+7, y+2);
  (x+6, y+3);
  (x+5, y+3);
  (x+4, y+3);
  (x+3, y+3);
]
let ltr_f_ps (x, y) = [
  (x+1, y-0);
  (x+1, y-1);
  (x+1, y-2);
  (x+1, y-3);
  (x+1, y-4);
  (x+1, y-5);
  (x+1, y-6);
  (x+2, y-7);
  (x+3, y-7);
  (x+4, y-7);

  (x+2, y-4);
  (x+3, y-4);
]
let ltr_e_ps (x, y) = [
  (x+2, y-0);
  (x+1, y-1);

  (x+3, y-0);
  (x+4, y-0);
  (x+5, y-0);
  (x+6, y-0);
  (x+7, y-1);

  (x+1, y-2);
  (x+1, y-3);
  (x+1, y-4);
  (x+2, y-5);
  (x+3, y-5);
  (x+4, y-5);
  (x+5, y-5);
  (x+6, y-5);
  (x+7, y-4);

  (x+7, y-3);

  (x+6, y-3);
  (x+5, y-3);
  (x+4, y-3);
  (x+3, y-3);
  (x+2, y-3);
]
let ltr_d_ps (x, y) = [
  (x+2, y-0);
  (x+1, y-1);

  (x+3, y-0);
  (x+4, y-0);
  (x+5, y-0);
  (x+6, y-0);
  (x+7, y-1);
  (x+7, y-2);
  (x+7, y-3);

  (x+1, y-2);
  (x+1, y-3);
  (x+2, y-4);
  (x+3, y-4);
  (x+4, y-4);
  (x+5, y-4);
  (x+6, y-4);

  (x+7, y-4);
  (x+7, y-5);
  (x+7, y-6);
  (x+7, y-7);
]
let ltr_c_ps (x, y) = [
  (x+2, y-0);
  (x+1, y-1);

  (x+3, y-0);
  (x+4, y-0);
  (x+5, y-0);
  (x+6, y-0);
  (x+7, y-1);

  (x+1, y-2);
  (x+1, y-3);
  (x+1, y-4);
  (x+2, y-5);
  (x+3, y-5);
  (x+4, y-5);
  (x+5, y-5);
  (x+6, y-5);
  (x+7, y-4);
]
let ltr_b_ps (x, y) = [
  (x+2, y-0);
  (x+1, y-1);
  (x+1, y-0);
  (x+1, y-4);
  (x+1, y-5);
  (x+1, y-6);
  (x+1, y-7);

  (x+3, y-0);
  (x+4, y-0);
  (x+5, y-0);
  (x+6, y-0);
  (x+7, y-1);
  (x+7, y-2);
  (x+7, y-3);

  (x+1, y-2);
  (x+1, y-3);
  (x+2, y-4);
  (x+3, y-4);
  (x+4, y-4);
  (x+5, y-4);
  (x+6, y-4);
]
let ltr_a_ps (x, y) = [
  (x+2, y-0);
  (x+1, y-1);

  (x+3, y-0);
  (x+4, y-0);
  (x+5, y-0);
  (x+6, y-0);
  (x+7, y-1);
  (x+7, y-2);
  (x+7, y-3);

  (*
  (x+1, y-2);
  (x+1, y-3);
  (x+2, y-4);
  (x+3, y-4);
  (x+4, y-4);
  (x+5, y-4);
  (x+6, y-4);
  *)
  (x+1, y-2);
  (x+2, y-3);
  (x+3, y-3);
  (x+4, y-3);
  (x+5, y-3);
  (x+6, y-3);

  (*
  (x+7, y-4);
  (x+7, y-5);
  (x+7, y-6);
  (x+6, y-7);
  (x+5, y-7);
  (x+4, y-7);
  (x+3, y-7);
  *)
  (x+7, y-4);
  (x+7, y-5);
  (x+6, y-6);
  (x+5, y-6);
  (x+4, y-6);
  (x+3, y-6);
]

let ltr_Z_ps (x, y) = [
  (x+1, y-0);
  (x+2, y-0);
  (x+3, y-0);
  (x+4, y-0);
  (x+5, y-0);
  (x+6, y-0);
  (x+7, y-0);

  (x+1, y-1);
  (x+7, y-7);

  (x+2, y-2);
  (x+6, y-6);

  (x+3, y-3);
  (x+5, y-5);

  (x+4, y-4);

  (x+1, y-8);
  (x+2, y-8);
  (x+3, y-8);
  (x+4, y-8);
  (x+5, y-8);
  (x+6, y-8);
  (x+7, y-8);
]
let ltr_Y_ps (x, y) = [
  (x+1, y-8);
  (x+1, y-7);
  (x+2, y-6);
  (x+3, y-5);

  (x+4, y-4);

  (x+5, y-5);
  (x+4, y-3);

  (x+6, y-6);
  (x+4, y-2);
  (x+4, y-1);
  (x+4, y-0);

  (x+7, y-7);
  (x+7, y-8);
]
let ltr_X_ps (x, y) = [
  (x+1, y-0);
  (x+1, y-1);
  (x+2, y-2);
  (x+3, y-3);

  (x+1, y-8);
  (x+1, y-7);
  (x+2, y-6);
  (x+3, y-5);

  (x+4, y-4);

  (x+5, y-5);
  (x+5, y-3);

  (x+6, y-6);
  (x+6, y-2);

  (x+7, y-7);
  (x+7, y-1);
  (x+7, y-8);
  (x+7, y-0);
]
let ltr_W_ps (x, y) = [
  (x+1, y-8);
  (x+1, y-7);
  (x+1, y-6);
  (x+1, y-5);
  (x+1, y-4);
  (x+1, y-3);
  (x+1, y-2);
  (x+1, y-1);

  (x+2, y-0);
  (x+3, y-1);
  (x+4, y-2);
  (x+4, y-3);
  (x+5, y-1);
  (x+6, y-0);

  (x+7, y-8);
  (x+7, y-7);
  (x+7, y-6);
  (x+7, y-5);
  (x+7, y-4);
  (x+7, y-3);
  (x+7, y-2);
  (x+7, y-1);
]
let ltr_V_ps (x, y) = [
  (x+1, y-8);
  (x+1, y-7);
  (x+1, y-6);
  (x+1, y-5);
  (x+1, y-4);
  (x+1, y-3);

  (x+2, y-2);
  (x+3, y-1);
  (x+4, y-0);
  (x+5, y-1);
  (x+6, y-2);

  (x+7, y-8);
  (x+7, y-7);
  (x+7, y-6);
  (x+7, y-5);
  (x+7, y-4);
  (x+7, y-3);
]
let ltr_U_ps (x, y) = [
  (x+1, y-8);
  (x+1, y-7);
  (x+1, y-6);
  (x+1, y-5);
  (x+1, y-4);
  (x+1, y-3);
  (x+1, y-2);
  (x+1, y-1);
  (x+2, y-0);

  (x+3, y-0);
  (x+4, y-0);
  (x+5, y-0);
  (x+6, y-0);

  (x+7, y-8);
  (x+7, y-7);
  (x+7, y-6);
  (x+7, y-5);
  (x+7, y-4);
  (x+7, y-3);
  (x+7, y-2);
  (x+7, y-1);
]
let ltr_T_ps (x, y) = [
  (x+1, y-8);
  (x+2, y-8);
  (x+3, y-8);
  (x+4, y-8);
  (x+5, y-8);
  (x+6, y-8);
  (x+7, y-8);

  (x+4, y-7);
  (x+4, y-6);
  (x+4, y-5);
  (x+4, y-4);
  (x+4, y-3);
  (x+4, y-2);
  (x+4, y-1);
  (x+4, y-0);
]
let ltr_S_ps (x, y) = [
  (x+3, y-8);
  (x+2, y-7);
  (x+1, y-6);

  (x+2, y-5);
  (x+3, y-4);
  (x+4, y-4);
  (x+5, y-4);
  (x+6, y-4);
  (x+7, y-3);
  (x+8, y-2);

  (x+2, y-1);
  (x+3, y-0);

  (x+4, y-8);
  (x+4, y-0);

  (x+5, y-8);
  (x+5, y-0);

  (x+6, y-8);
  (x+6, y-0);

  (x+7, y-7);
  (x+7, y-1);
]

let ltr_R_ps (x, y) = [
  (x+1, y-8);
  (x+1, y-7);
  (x+1, y-6);
  (x+1, y-5);
  (x+1, y-4);
  (x+1, y-3);
  (x+1, y-2);
  (x+1, y-1);
  (x+1, y-0);

  (x+2, y-8);
  (x+2, y-4);

  (x+3, y-8);
  (x+3, y-4);

  (x+4, y-8);
  (x+4, y-4);

  (x+5, y-8);
  (x+5, y-4);

  (x+6, y-7);
  (x+7, y-6);
  (x+6, y-5);

  (x+7, y-0);
  (x+6, y-1);
  (x+5, y-2);
  (x+4, y-3);
]

let ltr_Q_ps (x, y) = [
  (x+3, y-8);
  (x+2, y-7);
  (x+1, y-6);
  (x+1, y-5);
  (x+1, y-4);
  (x+1, y-3);
  (x+1, y-2);
  (x+2, y-1);
  (x+3, y-0);

  (x+4, y-8);
  (x+4, y-0);

  (x+5, y-8);
  (x+5, y-0);

  (x+6, y-8);
  (x+6, y-0);

  (x+7, y-7);
  (x+7, y-1);

  (x+8, y-6);
  (x+8, y-5);
  (x+8, y-4);
  (x+8, y-3);
  (x+8, y-2);

  (x+8, y-0);
  (x+6, y-2);
]

let ltr_P_ps (x, y) = [
  (x+1, y-8);
  (x+1, y-7);
  (x+1, y-6);
  (x+1, y-5);
  (x+1, y-4);
  (x+1, y-3);
  (x+1, y-2);
  (x+1, y-1);
  (x+1, y-0);

  (x+2, y-8);
  (x+2, y-4);

  (x+3, y-8);
  (x+3, y-4);

  (x+4, y-8);
  (x+4, y-4);

  (x+5, y-8);
  (x+5, y-4);

  (x+6, y-7);
  (x+7, y-6);
  (x+6, y-5);
]

let ltr_O_ps (x, y) = [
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

  (x+7, y-7);
  (x+7, y-6);
  (x+7, y-5);
  (x+7, y-4);
  (x+7, y-3);
  (x+7, y-2);
  (x+7, y-1);
]

let ltr_N_ps (x, y) = [
  (x+1, y-8);
  (x+1, y-7);
  (x+1, y-6);
  (x+1, y-5);
  (x+1, y-4);
  (x+1, y-3);
  (x+1, y-2);
  (x+1, y-1);
  (x+1, y-0);

  (x+2, y-7);
  (x+3, y-6);
  (x+4, y-5);
  (x+5, y-4);
  (x+6, y-3);

  (x+7, y-8);
  (x+7, y-7);
  (x+7, y-6);
  (x+7, y-5);
  (x+7, y-4);
  (x+7, y-3);
  (x+7, y-2);
  (x+7, y-1);
  (x+7, y-0);
]

let ltr_M_ps (x, y) = [
  (x+1, y-8);
  (x+1, y-7);
  (x+1, y-6);
  (x+1, y-5);
  (x+1, y-4);
  (x+1, y-3);
  (x+1, y-2);
  (x+1, y-1);
  (x+1, y-0);

  (x+2, y-7);
  (x+3, y-6);
  (x+4, y-5);
  (x+5, y-6);
  (x+6, y-7);

  (x+7, y-8);
  (x+7, y-7);
  (x+7, y-6);
  (x+7, y-5);
  (x+7, y-4);
  (x+7, y-3);
  (x+7, y-2);
  (x+7, y-1);
  (x+7, y-0);
]

let ltr_L_ps (x, y) = [
  (x+1, y-8);
  (x+1, y-7);
  (x+1, y-6);
  (x+1, y-5);
  (x+1, y-4);
  (x+1, y-3);
  (x+1, y-2);
  (x+1, y-1);
  (x+1, y-0);

  (x+2, y-0);
  (x+3, y-0);
  (x+4, y-0);
  (x+5, y-0);
  (x+6, y-0);
  (x+7, y-0);
]

let ltr_K_ps (x, y) = [
  (x+1, y-8);
  (x+1, y-7);
  (x+1, y-6);
  (x+1, y-5);
  (x+1, y-4);
  (x+1, y-3);
  (x+1, y-2);
  (x+1, y-1);
  (x+1, y-0);

  (x+2, y-4);
  (x+3, y-4);

  (x+4, y-3);
  (x+4, y-5);

  (x+5, y-2);
  (x+5, y-6);

  (x+6, y-1);
  (x+6, y-7);

  (x+7, y-0);
  (x+7, y-8);
]
let ltr_J_ps (x, y) = [
  (x+4, y-8);
  (x+5, y-8);
  (x+6, y-8);

  (x+1, y-1);
  (x+2, y-0);
  (x+3, y-0);
  (x+4, y-0);

  (x+5, y-7);
  (x+5, y-6);
  (x+5, y-5);
  (x+5, y-4);
  (x+5, y-3);
  (x+5, y-2);
  (x+5, y-1);
]
let ltr_I_ps (x, y) = [
  (x+3, y-8);
  (x+4, y-8);
  (x+5, y-8);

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
]
let ltr_H_ps (x, y) = [
  (x+1, y-8);
  (x+1, y-7);
  (x+1, y-6);
  (x+1, y-5);
  (x+1, y-4);
  (x+1, y-3);
  (x+1, y-2);
  (x+1, y-1);
  (x+1, y-0);

  (x+2, y-4);
  (x+3, y-4);
  (x+4, y-4);
  (x+5, y-4);
  (x+6, y-4);
  (x+7, y-4);

  (x+8, y-8);
  (x+8, y-7);
  (x+8, y-6);
  (x+8, y-5);
  (x+8, y-4);
  (x+8, y-3);
  (x+8, y-2);
  (x+8, y-1);
  (x+8, y-0);
]
let ltr_G_ps (x, y) = [
  (x+3, y-8);
  (x+2, y-7);
  (x+1, y-6);
  (x+1, y-5);
  (x+1, y-4);
  (x+1, y-3);
  (x+1, y-2);
  (x+2, y-1);
  (x+3, y-0);

  (x+4, y-8);
  (x+4, y-0);

  (x+5, y-8);
  (x+5, y-0);

  (x+6, y-8);
  (x+6, y-0);

  (x+7, y-7);
  (x+7, y-1);

  (x+6, y-2);
  (x+7, y-2);
  (x+8, y-2);
  (x+8, y-1);
  (x+8, y-0);
]
let ltr_F_ps (x, y) = [
  (x+1, y-8);
  (x+1, y-7);
  (x+1, y-6);
  (x+1, y-5);
  (x+1, y-4);
  (x+1, y-3);
  (x+1, y-2);
  (x+1, y-1);
  (x+1, y-0);

  (x+2, y-8);
  (x+2, y-4);

  (x+3, y-8);
  (x+3, y-4);

  (x+4, y-8);
  (x+4, y-4);

  (x+5, y-8);
  (x+6, y-8);
  (x+7, y-8);
]
let ltr_E_ps (x, y) = [
  (x+1, y-8);
  (x+1, y-7);
  (x+1, y-6);
  (x+1, y-5);
  (x+1, y-4);
  (x+1, y-3);
  (x+1, y-2);
  (x+1, y-1);
  (x+1, y-0);

  (x+2, y-8);
  (x+2, y-0);
  (x+2, y-4);

  (x+3, y-8);
  (x+3, y-0);
  (x+3, y-4);

  (x+4, y-8);
  (x+4, y-0);
  (x+4, y-4);

  (x+5, y-8);
  (x+5, y-0);

  (x+6, y-8);
  (x+6, y-0);

  (x+7, y-8);
  (x+7, y-0);
]
let ltr_D_ps (x, y) = [
  (x+1, y-8);
  (x+1, y-7);
  (x+1, y-6);
  (x+1, y-5);
  (x+1, y-4);
  (x+1, y-3);
  (x+1, y-2);
  (x+1, y-1);
  (x+1, y-0);

  (x+2, y-8);
  (x+2, y-0);

  (x+3, y-8);
  (x+3, y-0);

  (x+4, y-8);
  (x+4, y-0);

  (x+5, y-8);
  (x+5, y-0);

  (x+6, y-7);
  (x+7, y-6);
  (x+7, y-5);
  (x+7, y-4);
  (x+7, y-3);
  (x+7, y-2);
  (x+6, y-1);
]
let ltr_C_ps (x, y) = [
  (x+3, y-8);
  (x+2, y-7);
  (x+1, y-6);
  (x+1, y-5);
  (x+1, y-4);
  (x+1, y-3);
  (x+1, y-2);
  (x+2, y-1);
  (x+3, y-0);

  (x+4, y-8);
  (x+4, y-0);

  (x+5, y-8);
  (x+5, y-0);

  (x+6, y-8);
  (x+6, y-0);

  (x+7, y-7);
  (x+7, y-1);
]
let ltr_B_ps (x, y) = [
  (x+1, y-8);
  (x+1, y-7);
  (x+1, y-6);
  (x+1, y-5);
  (x+1, y-4);
  (x+1, y-3);
  (x+1, y-2);
  (x+1, y-1);
  (x+1, y-0);

  (x+2, y-8);
  (x+2, y-0);
  (x+2, y-4);

  (x+3, y-8);
  (x+3, y-0);
  (x+3, y-4);

  (x+4, y-8);
  (x+4, y-0);
  (x+4, y-4);

  (x+5, y-8);
  (x+5, y-0);
  (x+5, y-4);

  (x+6, y-7);
  (x+7, y-6);
  (x+6, y-5);
  (x+6, y-3);
  (x+7, y-2);
  (x+6, y-1);
]

let ltr_A_ps (x, y) = [
  (x+3, y-7);
  (x+2, y-6);
  (x+1, y-5);
  (x+1, y-4);
  (x+1, y-3);
  (x+1, y-2);
  (x+1, y-1);
  (x+1, y-0);

  (x+4, y-8);
  (x+5, y-7);
  (x+6, y-6);
  (x+7, y-5);
  (x+7, y-4);
  (x+7, y-3);
  (x+7, y-2);
  (x+7, y-1);
  (x+7, y-0);

  (x+2, y-3);
  (x+3, y-3);
  (x+4, y-3);
  (x+5, y-3);
  (x+6, y-3);
]

let add_ltr ltr d mg (x, y) =

  let ass_ltr = [
    ('9', ltr_9_ps);
    ('8', ltr_8_ps);
    ('7', ltr_7_ps);
    ('6', ltr_6_ps);
    ('5', ltr_5_ps);
    ('4', ltr_4_ps);
    ('3', ltr_3_ps);
    ('2', ltr_2_ps);
    ('1', ltr_1_ps);
    ('0', ltr_0_ps);

    ('z', ltr_z_ps);
    ('y', ltr_y_ps);
    ('x', ltr_x_ps);
    ('w', ltr_w_ps);
    ('v', ltr_v_ps);
    ('u', ltr_u_ps);
    ('t', ltr_t_ps);
    ('s', ltr_s_ps);
    ('r', ltr_r_ps);
    ('q', ltr_q_ps);
    ('p', ltr_p_ps);
    ('o', ltr_o_ps);
    ('n', ltr_n_ps);
    ('m', ltr_m_ps);
    ('l', ltr_l_ps);
    ('k', ltr_k_ps);
    ('j', ltr_j_ps);
    ('i', ltr_i_ps);
    ('h', ltr_h_ps);
    ('g', ltr_g_ps);
    ('f', ltr_f_ps);
    ('e', ltr_e_ps);
    ('d', ltr_d_ps);
    ('c', ltr_c_ps);
    ('b', ltr_b_ps);
    ('a', ltr_a_ps);
  ] in

  (*
  let ass_find ltr ass_ltr =

    let rec aux ass =
      match ass with
      | (_ltr, ltr_ps)::ass_ltr -> if _ltr = ltr then ltr_ps else aux ass_ltr
      | [] -> []
    in
    aux ass_ltr
  in
  *)

  match ltr with
  (*
  | 'a'..'z' ->
      let ltr_ps = ass_find ltr ass_ltr in
      let ps = ltr_ps (x, y) in
      let mg = Fld.fld_init (fun mg p -> add_pnt p d mg) mg ps in
      (mg)
  *)

  | '0'..'9'
  | 'a'..'z' ->
      let ltr_ps = try List.assoc ltr ass_ltr with Not_found -> (fun (_, _) -> []) in
      let ps = ltr_ps (x, y) in
      let mg = Fld.fld_init (fun mg p -> add_pnt p d mg) mg ps in
      (mg)

  | 'Z' ->
      let ps = ltr_Z_ps (x, y) in
      let mg = Fld.fld_init (fun mg p -> add_pnt p d mg) mg ps in
      (mg)
  | 'Y' ->
      let ps = ltr_Y_ps (x, y) in
      let mg = Fld.fld_init (fun mg p -> add_pnt p d mg) mg ps in
      (mg)
  | 'X' ->
      let ps = ltr_X_ps (x, y) in
      let mg = Fld.fld_init (fun mg p -> add_pnt p d mg) mg ps in
      (mg)
  | 'W' ->
      let ps = ltr_W_ps (x, y) in
      let mg = Fld.fld_init (fun mg p -> add_pnt p d mg) mg ps in
      (mg)
  | 'V' ->
      let ps = ltr_V_ps (x, y) in
      let mg = Fld.fld_init (fun mg p -> add_pnt p d mg) mg ps in
      (mg)
  | 'U' ->
      let ps = ltr_U_ps (x, y) in
      let mg = Fld.fld_init (fun mg p -> add_pnt p d mg) mg ps in
      (mg)
  | 'T' ->
      let ps = ltr_T_ps (x, y) in
      let mg = Fld.fld_init (fun mg p -> add_pnt p d mg) mg ps in
      (mg)
  | 'S' ->
      let ps = ltr_S_ps (x, y) in
      let mg = Fld.fld_init (fun mg p -> add_pnt p d mg) mg ps in
      (mg)
  | 'R' ->
      let ps = ltr_R_ps (x, y) in
      let mg = Fld.fld_init (fun mg p -> add_pnt p d mg) mg ps in
      (mg)
  | 'Q' ->
      let ps = ltr_Q_ps (x, y) in
      let mg = Fld.fld_init (fun mg p -> add_pnt p d mg) mg ps in
      (mg)
  | 'P' ->
      let ps = ltr_P_ps (x, y) in
      let mg = Fld.fld_init (fun mg p -> add_pnt p d mg) mg ps in
      (mg)
  | 'O' ->
      let ps = ltr_O_ps (x, y) in
      let mg = Fld.fld_init (fun mg p -> add_pnt p d mg) mg ps in
      (mg)
  | 'N' ->
      let ps = ltr_N_ps (x, y) in
      let mg = Fld.fld_init (fun mg p -> add_pnt p d mg) mg ps in
      (mg)
  | 'M' ->
      let ps = ltr_M_ps (x, y) in
      let mg = Fld.fld_init (fun mg p -> add_pnt p d mg) mg ps in
      (mg)
  | 'L' ->
      let ps = ltr_L_ps (x, y) in
      let mg = Fld.fld_init (fun mg p -> add_pnt p d mg) mg ps in
      (mg)
  | 'K' ->
      let ps = ltr_K_ps (x, y) in
      let mg = Fld.fld_init (fun mg p -> add_pnt p d mg) mg ps in
      (mg)
  | 'J' ->
      let ps = ltr_J_ps (x, y) in
      let mg = Fld.fld_init (fun mg p -> add_pnt p d mg) mg ps in
      (mg)
  | 'I' ->
      let ps = ltr_I_ps (x, y) in
      let mg = Fld.fld_init (fun mg p -> add_pnt p d mg) mg ps in
      (mg)
  | 'H' ->
      let ps = ltr_H_ps (x, y) in
      let mg = Fld.fld_init (fun mg p -> add_pnt p d mg) mg ps in
      (mg)
  | 'G' ->
      let ps = ltr_G_ps (x, y) in
      let mg = Fld.fld_init (fun mg p -> add_pnt p d mg) mg ps in
      (mg)
  | 'F' ->
      let ps = ltr_F_ps (x, y) in
      let mg = Fld.fld_init (fun mg p -> add_pnt p d mg) mg ps in
      (mg)
  | 'E' ->
      let ps = ltr_E_ps (x, y) in
      let mg = Fld.fld_init (fun mg p -> add_pnt p d mg) mg ps in
      (mg)
  | 'D' ->
      let ps = ltr_D_ps (x, y) in
      let mg = Fld.fld_init (fun mg p -> add_pnt p d mg) mg ps in
      (mg)
  | 'C' ->
      let ps = ltr_C_ps (x, y) in
      let mg = Fld.fld_init (fun mg p -> add_pnt p d mg) mg ps in
      (mg)
  | 'B' ->
      let ps = ltr_B_ps (x, y) in
      let mg = Fld.fld_init (fun mg p -> add_pnt p d mg) mg ps in
      (mg)
  | 'A' ->
      let ps = ltr_A_ps (x, y) in
      let mg = Fld.fld_init (fun mg p -> add_pnt p d mg) mg ps in
      (mg)
  | _ ->
      (mg)

