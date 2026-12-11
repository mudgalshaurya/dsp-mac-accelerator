`timescale 1ns / 1ps
import mac_pkg::*;


module mac_functional_tb;

   
    mac_if intf();

    mac_test test;

   
    mac_top uut(
        .clk     (intf.clk),
        .rst     (intf.rst),
        .en      (intf.en),
        .data_a  (intf.data_a),
        .data_b  (intf.data_b),
        .clear   (intf.clear),
        .acc_out (intf.acc_out)
    );

    
    initial begin
        intf.clk = 0;
        forever #5 intf.clk = ~intf.clk;
    end

    // Test execution
    initial begin

        // Initialize inputs
        intf.rst = 1;
        intf.clear = 0;
        intf.en = 0;
        intf.data_a = 0;
        intf.data_b = 0;

        // Apply reset
        repeat(2) @(posedge intf.clk);

        @(negedge intf.clk);
        intf.rst = 0;

        
        test = new(intf);

        
        test.run();

      
        #20;
        $finish;

    end

endmodule
