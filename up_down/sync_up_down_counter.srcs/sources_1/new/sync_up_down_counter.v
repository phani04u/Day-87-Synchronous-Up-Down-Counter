`timescale 1ns / 1ps
module sync_up_down_counter(
    input clk,
    input rst,
    input up_down,
    output reg [2:0] q
    );
  
    always @(posedge clk) begin 
        if   (rst)         q <= 3'b000;
        else if (up_down == 1)  q <= q + 3'd1;
        else               q <= q - 3'd1;
     end       
endmodule
