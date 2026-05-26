module spi_master(
input clk, newd, rst,
input [11:0] din, 
output reg sclk, cs, mosi
    );
    
  typedef enum bit [1:0] {idle = 2'b00, enable = 2'b01, send = 2'b10, comp = 2'b11 } state_type;
  state_type state = idle;
  int countc = 0;
  int count = 0;
  reg [11:0] temp;
  
 always@(posedge clk) begin
    if(rst) begin countc <= 0; sclk <= 0; end
    else if(countc < 10) countc <= countc + 1;
    else begin countc <= 0; sclk <= ~sclk; end
  end
    
  always@(posedge sclk or posedge rst) begin
    if(rst) begin cs <= 1; mosi <= 0; state <= idle; count <= 0; end
    else case(state)
      idle: if(newd) begin state <= send; temp <= din; cs <= 0; end
      send: if(count <= 11) begin mosi <= temp[count]; count <= count+1; end
            else begin count <= 0; state <= idle; cs <= 1; mosi <= 0; end
      default: state <= idle;
    endcase
  end
endmodule