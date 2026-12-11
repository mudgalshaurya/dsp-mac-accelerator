`timescale 1ns / 1ps
module mac_top(
input clk,rst,clear,en,
input signed [15:0] data_a,data_b,
output signed[39:0] acc_out
    );
    wire signed [31:0] product;
    
    mac_multiplier uut1(.data_a(data_a),.data_b(data_b),.product(product));
    
    mac_accumulator uut2(.clk(clk),.rst(rst),.en(en),.clear(clear),.product(product),.acc_out(acc_out));
endmodule
