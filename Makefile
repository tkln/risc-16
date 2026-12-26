SRCS=util.spade bus.spade isa.spade cpu.spade top.spade
SPADE_OUT=out.v
VERILATOR_OUT_DIR=obj_dir
DEFAULT_VCD=sim_top.vcd
VERILATOR_FLAGS=-Wno-WIDTHTRUNC

default: $(DEFAULT_VCD)

$(SPADE_OUT): $(SRCS)
	spade $^ -o $@

$(VERILATOR_OUT_DIR)/V%: %.v $(SPADE_OUT)
	verilator --binary --trace -j $^ --top-module $(basename $<) $(VERILATOR_FLAGS)

%.vcd: $(VERILATOR_OUT_DIR)/V%
	./$<

.PHONY: gtkwave
gtkwave: $(DEFAULT_VCD)
	gtkwave $< 2> /dev/null &

.PHONY: clean
clean:
	rm -rf $(VERILATOR_OUT_DIR) sim_top.vcd $(SPADE_OUT)
