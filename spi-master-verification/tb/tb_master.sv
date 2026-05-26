module tb_master;
  reg clk=0, rst=0, newd=0;
  reg [11:0] din=0;
  wire sclk, cs, mosi;
  
  always #10 clk = ~clk;
  
  spi_master dut(clk, newd, rst, din, sclk, cs, mosi);
  
  initial begin
    $dumpfile("master.vcd"); $dumpvars;
    rst=1; #100; rst=0;
    repeat(5) begin
      @(posedge clk); newd=1; din=$random;
      @(posedge sclk); newd=0; wait(cs); #200;
    end
    #1000 $finish;
  end
endmodule