`include "spi_if.sv"
`include "tb_pkg.sv"

module tb;
  import tb_pkg::*;

  spi_if vif();
  
  // DUT
  spi dut (
    .clk  (vif.clk),
    .newd (vif.newd),
    .rst  (vif.rst),
    .din  (vif.din),
    .sclk (vif.sclk),
    .cs   (vif.cs),
    .mosi (vif.mosi)
  );

  // Clock generation
  initial begin
    vif.clk <= 0;
  end
  always #10 vif.clk <= ~vif.clk; // 50MHz

  environment env;

  initial begin
    env = new(vif);
    env.gen.count = 20;
    env.run();
  end

  // Dump waves
  initial begin
    $dumpfile("dump.vcd");
    $dumpvars(0, tb);
  end

endmodule