# UART TX/RX core - simulation targets
# Default simulator: Icarus Verilog.  VCS and Xcelium targets are provided too.

RTL  = rtl/uart_baud_gen.v rtl/uart_tx.v rtl/uart_rx.v rtl/uart_top.v
TB   = tb/tb_uart.sv
TOP  = tb_uart

.PHONY: sim wave vcs xcelium clean

sim:            ## Icarus Verilog (default)
	iverilog -g2012 -Wall -o sim.out $(RTL) $(TB)
	vvp sim.out

wave: sim       ## open waveform in GTKWave
	gtkwave uart_tb.vcd &

vcs:            ## Synopsys VCS
	vcs -full64 -sverilog -timescale=1ns/1ps -debug_access+all $(RTL) $(TB) -top $(TOP) -o simv
	./simv

xcelium:        ## Cadence Xcelium
	xrun -sv -access +rwc -timescale 1ns/1ps $(RTL) $(TB) -top $(TOP)

clean:
	rm -rf sim.out simv simv.daidir csrc ucli.key *.vcd *.vpd xcelium.d xrun.* waves.shm INCA_libs
