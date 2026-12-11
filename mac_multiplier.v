`timescale 1ns / 1ps

module mac_multiplier(
  input signed [15:0] data_a,data_b,
  output signed[31:0] product
    );
    assign product=data_a*data_b;
    
endmodule
