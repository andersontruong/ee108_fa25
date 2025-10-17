.PHONY: clean

build/%.vvp: %.v %_tb.v ff_lib.v
	mkdir -p build/
	iverilog -o $@ $^

test-%: build/%.vvp
	vvp $^

wave-%: test-%
	gtkwave $*.vcd & disown

clean:
	rm -r build/
