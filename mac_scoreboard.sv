`timescale 1ns / 1ps
class mac_scoreboard;
mailbox mon2scb;
mac_reference_model ref_model;
mac_transaction trans;

logic signed [39:0] expected_acc, actual_acc;

int pass_count,fail_count;

function new(mailbox mon2scb);
this.mon2scb=mon2scb;
ref_model=new();
pass_count=0;
fail_count=0;
endfunction 

task run();
forever begin 

mon2scb.get(trans);
expected_acc=ref_model.calculate(trans);
actual_acc=trans.acc_out;

if(actual_acc===expected_acc) begin 
pass_count++;
$display("SCOREBOARD: PASS | Expected=%0d Actual=%0d",expected_acc, actual_acc);
end

else begin 
fail_count++;
$display("SCOREBOARD: FAIL | Expected=%0d Actual=%0d",expected_acc, actual_acc);

end 


end 


endtask

endclass 