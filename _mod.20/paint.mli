type mg
val new_img : unit -> mg
val add_pnt : (int * int) -> int -> mg -> mg
val add_clr : int -> int * int * int -> mg -> mg
val print_img : int * int * int * int -> mg -> unit

(*
type pnt = (int * int)
type ndx = int
type clr = (int * int * int)
type mg = (pnt * ndx) list * (ndx * clr) list
*)
(**  *)

val add_rgb : int -> int * int * int -> mg -> mg
val print_rgb : int * int * int * int -> mg -> unit

(*
val test0 : unit -> unit
(** [test-0] *)
*)

module Fld : sig
val fld_init : ('a -> 'b -> 'a) -> 'a -> 'b list -> 'a
val fld : (int -> 'a -> 'a) -> 'a -> int -> 'a
end
module Lst : sig
val iter_appnd : ((int * int) -> int -> mg -> mg) -> int -> (int * int) list -> mg -> mg
val diff : 'a list -> 'a list -> 'a list
val ass_find : 'a -> ('a * 'b) list -> 'b
end

val add_ln : int * int -> int * int -> int -> mg -> mg

val new_ln : int * int -> int * int ->
  (int * int) list

val new_rct :
  int * int * int * int ->
  (int * int) list

val new_crl :
  int * int -> int -> 
  (int * int) list

val add_crl :
  int * int -> int -> 
  int -> mg -> mg

(*
 add_crl (xc, yc) r d mg

*)

val add_rct :
  int * int * int * int ->
  int -> mg -> mg

(*
let add_rct (x, y, w, h) d mg =

type rct (* x, y, w, h *) = 
  int * int * int * int
*)

val new_ln_h : int * int -> int -> (int * int) list
val new_ln_v : int -> int * int -> (int * int) list

val new_crl : int * int -> int -> (int * int) list
val new_rct : int * int * int * int -> (int * int) list

(*
  new_ln_h (x0, x1) y
  new_ln_v x (y0, y1)

  new_crl (xc, yc) r
  new_rct (x, y, w, h)

*)

val add_ln_bk : int * int -> int * int ->
  int -> mg -> mg

val strk_rct :
  int * int * int * int ->
  int -> mg -> mg

module Vec2d : sig
  type vec2d = int * int
  val add : int * int -> int * int -> int * int
  val sub : int * int -> int * int -> int * int
  val mul : int * int -> int -> int * int
  val div : int * int -> int -> int * int
  val ( +. ) : int * int -> int * int -> int * int
  val ( -. ) : int * int -> int * int -> int * int
  val ( *. ) : int * int -> int -> int * int
  val ( /. ) : int * int -> int -> int * int
end

module Cubic : sig
module Cub_curv : sig
  val interval : int * int
  val pnt : (int * int) * (int * int) * (int * int) * (int * int) -> int -> int * int
end
end

module Quad : sig
module Quad_curv : sig
  val interval : int * int
  val pnt : (int * int) * (int * int) * (int * int) -> int -> int * int
end
end

val new_cb :
  (int * int) * (int * int) * (int * int) * (int * int) ->
  (int * int) list

val new_qd :
  (int * int) * (int * int) * (int * int) ->
  (int * int) list

val add_cb : (int * int) * (int * int) * (int * int) * (int * int) -> int -> mg -> mg
val add_qd : (int * int) * (int * int) * (int * int) -> int -> mg -> mg

val add_ltr : char -> int -> mg -> int * int -> mg

