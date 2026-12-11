`timescale 1ns / 1ps

class mac_driver;

virtual mac_if vif;
mailbox gen2drv;
mac_transaction trans;

function new(virtual mac_if vif,mailbox gen2drv);
this.vif=vif;
this.gen2drv=gen2drv;
endfunction 

task run(); 
repeat(534) begin 

gen2drv.get(trans);
@(negedge vif.clk);
vif.data_a = trans.data_a;
vif.data_b = trans.data_b;
 vif.en     = trans.en;
 vif.clear  = trans.clear;
 vif.rst    = trans.rst;

$display("DRIVER: A=%0d B=%0d EN=%0b CLEAR=%0b RST=%0b",trans.data_a,trans.data_b,trans.en,trans.clear,trans.rst);

end 

endtask 

endclass 
