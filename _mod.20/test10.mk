all: test
byte: test10.byte
paint.cmo:
	$(MAKE) -f paint.mk $@
test10.byte: test10.ml paint.cmo
	ocamlc -o $@ -I . paint.cmo $<
VIZ=feh
test: test10.byte
	ocamlrun test10.byte | $(VIZ) -
clean:
	$(RM) test10.byte
	$(MAKE) -f paint.mk clean
	$(RM) test10.cmi
	$(RM) test10.cmo
	$(RM) test10.p3
	$(RM) test10.png
