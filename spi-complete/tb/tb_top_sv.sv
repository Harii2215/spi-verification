`include "spi_if.sv"
`include "tb_pkg.sv"

module tb_top_sv;
  import tb_pkg::*;
  spi_if vif();
  
  top dut(.clk(vif.clk), .rst(vif.rst), .newd(vif.newd), .din(vif.din),
          .dout(vif.dout), .done(vif.done));
  
  assign vif.sclk = dut.sclk;
  assign vif.cs = dut.cs;
  assign vif.mosi = dut.mosi;
  
  initial vif.clk = 0;
  always #10 vif.clk = ~vif.clk;
  
  environment env;
  initial begin
    env = new(vif);
    env.gen.count = 20;
    env.run();
  end
  
  initial begin $dumpfile("waves.vcd"); $dumpvars(0,tb_top_sv); end
endmodule