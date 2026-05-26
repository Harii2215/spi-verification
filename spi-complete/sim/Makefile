TOP=tb
SRC=../src/spi_master.sv ../src/spi_slave.sv ../src/top.sv
TB=../tb/tb.sv

all: questa

questa:
	vlib work
	vlog -sv $(SRC) $(TB)
	vsim -c work.$(TOP) -do "run -all; quit"

verilog:
	iverilog -g2012 $(SRC) ../tb/tb_verilog.sv -o simv
	vvp simv

waves:
	gtkwave dump.vcd

clean:
	rm -rf work *.vcd simv transcript vsim.wlf modelsim.ini