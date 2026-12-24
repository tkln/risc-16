%.v: %.spade
	spade $< -o $@

.PHONY: verilate
verilate: cpu.v top.v
	verilator --binary --trace -j top.v cpu.v --top-module top
	./obj_dir/Vtop

.PHONY: verilate
gtkwave: verilate
	gtkwave tb.vcd 2> /dev/null &
