VIZ=feh
viz:
	ocaml -I ../_mod.19 paint.cmo prev.ml | $(VIZ) -
prev.p3: prev.ml
	ocaml -I ../_mod.19 paint.cmo $< > $@
prev.png: prev.p3
	convert $< $@
prev2.png: prev.png
	convert $< -magnify $@
prev3.png: prev2.png
	convert $< -transparent '#fff' $@
clean:
	$(RM) prev.p3
	$(RM) prev.png
	$(RM) prev2.png
	$(RM) prev3.png
