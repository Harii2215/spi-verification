`timescale 1ns/1ps
module tb();

reg clk = 0, rst = 0, newd = 0;
reg [11:0] din = 0;
wire [11:0] dout;
wire done;

always #10 clk = ~clk; // 50MHz

top dut (clk, rst, newd, din, dout, done);

initial begin
  $dumpfile("spi_complete.vcd");
  $dumpvars(0, tb);
  rst = 1;
  repeat(5) @(posedge clk);
  rst = 0;

  for(int i = 0; i < 10; i++) begin
    @(posedge clk);
    newd = 1;
    din = $urandom_range(0,4095);
    @(posedge dut.s1.sclk);
    newd = 0;
    @(posedge done);
    $display("[%0t] SENT=%0d RECEIVED=%0d %s", $time, din, dout, (din==dout)?"PASS":"FAIL");
    #100;
  end
  #1000 $finish;
end

endmodule