all: test
byte: test9.byte
paint.cmo:
	$(MAKE) -f paint.mk $@
test9.byte: test9.ml paint.cmo
	ocamlc -o $@ -I . paint.cmo $<
VIZ=feh
test: test9.byte
	ocamlrun test9.byte | $(VIZ) -
clean:
	$(RM) test9.byte
	$(MAKE) -f paint.mk clean
	$(RM) test9.cmi
	$(RM) test9.cmo
	$(RM) test9.p3
	$(RM) test9.png
