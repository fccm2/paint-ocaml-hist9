VIZ=feh
viz:
	ocaml -I ../_mod.19 paint.cmo next.ml | $(VIZ) -
next.p3: next.ml
	ocaml -I ../_mod.19 paint.cmo $< > $@
next.png: next.p3
	convert $< $@
next2.png: next.png
	convert $< -magnify $@
next3.png: next2.png
	convert $< -transparent '#fff' $@
clean:
	$(RM) next.p3
	$(RM) next.png
	$(RM) next2.png
	$(RM) next3.png
