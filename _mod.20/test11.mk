all: test
byte: test11.byte
paint.cmo:
	$(MAKE) -f paint.mk $@
test11.byte: test11.ml paint.cmo
	ocamlc -o $@ -I . paint.cmo $<
VIZ=feh
test: test11.byte
	ocamlrun test11.byte | $(VIZ) -
clean:
	$(RM) test11.byte
	$(MAKE) -f paint.mk clean
	$(RM) test11.cmi
	$(RM) test11.cmo
	$(RM) test11.p3
	$(RM) test11.png
