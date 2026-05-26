# SPI – Master, Slave & Complete Verification

A complete SystemVerilog repository for **SPI protocol** with separate verification environments for Master, Slave, and Full System.

```
spi/
├── spi-master-verification/   # Master only (12-bit, LSB-first)
├── spi-slave-verification/    # Slave only
└── spi-complete/              # Master + Slave integrated (top)
```

## Features
- **spi_master**: Generates sclk (clk/20), sends 12-bit data LSB-first, active-low CS
- **spi_slave**: Detects CS, captures 12 bits, asserts done
- **top**: Integrated master-slave loopback
- Two testbenches:
  1. **Verilog TB** – simple directed test (`tb_verilog.sv`)
  2. **SystemVerilog Class TB** – Generator → Driver → Monitor → Scoreboard

## Quick Start

### 1. Complete System (Recommended)
```bash
cd spi-complete/sim
# Verilog
iverilog -g2012 ../src/*.sv ../tb/tb_verilog.sv -o sim && vvp sim

# SystemVerilog (Questa/VCS)
vlog ../src/*.sv ../tb/*.sv && vsim -c tb_top_sv -do "run -all"
```

### 2. Master Only
```bash
cd spi-master-verification/sim
vlog ../src/spi_master.sv ../tb/tb_master.sv
vsim work.tb_master -do "run -all"
```

### 3. Slave Only
```bash
cd spi-slave-verification/sim
vlog ../src/spi_slave.sv ../tb/tb_slave.sv
```

## Repository Structure
Created for GitHub publication on **May 26, 2026**.

## License
MIT
