module tb_slave;
  reg sclk=0, cs=1, mosi=0;
  wire [11:0] dout;
  wire done;
  
  spi_slave dut(sclk, cs, mosi, dout, done);
  
  always #20 sclk = ~sclk;
  
  task send(input [11:0] data);
    integer i;
    cs=0; #5;
    for(i=0; i<12; i++) begin
      mosi = data[i]; @(posedge sclk);
    end
    cs=1; @(posedge sclk);
  endtask
  
  initial begin
    $dumpfile("slave.vcd"); $dumpvars;
    #100;
    send(12'hA5A); wait(done); $display("Sent A5A, Got %h", dout);
    #100;
    send(12'h123); wait(done); $display("Sent 123, Got %h", dout);
    #500 $finish;
  end
endmodule