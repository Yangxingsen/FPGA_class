SIM_TOP = tb/blink_tb.v
SRC = src/blink.v src/top.v

.PHONY: all sim clean build-ice40

all: sim

sim:
	iverilog -g2012 -o tb.vvp $(SIM_TOP) $(SRC)
	vvp tb.vvp

waves: sim

clean:
	rm -f tb.vvp waves.vcd

# Example synthesis flow for Lattice iCE40 (requires yosys, nextpnr-ice40, icepack)
build-ice40:
	# synth
	yosys -p "synth_ice40 -top top -json build/top.json" $(SRC)
	# place & route (replace --package and --pcf with your board specifics)
	nextpnr-ice40 --hx8k --json build/top.json --pcf constraints/icebreaker.pcf --asc build/top.asc
	icepack build/top.asc build/top.bin
