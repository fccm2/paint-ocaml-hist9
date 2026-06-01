VIZ='feh'
ocaml -I . paint.cmo test11.ml > test11.p3
convert test11.p3 -scale '600%' test11b.p3 
"$VIZ" test11b.p3
