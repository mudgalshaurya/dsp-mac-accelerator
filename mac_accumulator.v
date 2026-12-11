`timescale 1ns / 1ps
module mac_accumulator(
input clk,rst,clear,en,
input signed [31:0] product,
output reg signed [39:0] acc_out 
    );
    wire signed [39:0] product_ext;
    assign product_ext = {{8{product[31]}}, product};
    always@(posedge clk) begin 
    if(rst==1) acc_out<=40'd0;
    else if(clear==1) acc_out<=40'd0;
    else if(en==1) acc_out<=acc_out+product_ext;
    else acc_out<=acc_out;
    
    
    end 
    
    
    
endmodule
