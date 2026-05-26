interface spi_if;
  logic clk;
  logic newd;
  logic rst;
  logic [11:0] din;
  logic sclk;
  logic cs;
  logic mosi;
  
  // Modports
  modport drv_mp (output rst, newd, din, input clk, sclk, cs, mosi);
  modport mon_mp (input clk, sclk, cs, mosi, newd, din, rst);
endinterface