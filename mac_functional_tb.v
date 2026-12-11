`timescale 1ns / 1ps
module mac_functional_tb( ); 
reg clk,en,clear,rst;
reg signed [15:0] data_a,data_b;
wire signed[39:0]acc_out;

mac_top uut(.clk(clk),.rst(rst),.en(en),.clear(clear),.data_a(data_a),.data_b(data_b),.acc_out(acc_out));

always#5 clk=~clk;
initial begin 
clk=0;en=0;rst=1;clear=0;data_a=0;data_b=0;
#10 
rst=0;data_a=2;data_b=5;en=1;
#10 
data_a=3; data_b=10;
#10 
data_a=-25;data_b=15 ;
#10 
data_a=-12;data_b=10;
#10 
en=0; data_a=5;data_b=10;
#10 
clear=1;
#10 
clear=0;en=1;data_a=2;data_b=45;
#10 
$finish;

end 

endmodule
