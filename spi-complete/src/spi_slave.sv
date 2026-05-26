module spi_slave (
input sclk, cs, mosi,
output [11:0] dout,
output reg done
);
typedef enum bit {detect_start=0, read_data=1} state_type;
state_type state = detect_start;
reg [11:0] temp = 0;
int count = 0;

always@(posedge sclk) begin
  case(state)
    detect_start: begin done<=0; if(!cs) state<=read_data; end
    read_data: if(count<=11) begin count<=count+1; temp<={mosi,temp[11:1]}; end
               else begin count<=0; done<=1; state<=detect_start; end
  endcase
end
assign dout = temp;
endmodule