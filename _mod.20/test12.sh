VIZ='feh'
#make -f paint.mk
ocaml -I . paint.cmo test12.ml > test12.p3
convert test12.p3 -scale '600%' test12b.p3 
"$VIZ" test12b.p3 test12.p3
#make -f paint.mk clean
