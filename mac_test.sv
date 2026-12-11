
`timescale 1ns / 1ps

class mac_test;

    mac_environment env;

    // Constructor
    function new(virtual mac_if vif);

        env = new(vif);

    endfunction

    // Start the test
    task run();

        $display("--------------------------------");
        $display("MAC VERIFICATION TEST STARTED");
        $display("--------------------------------");

        env.run();

        $display("--------------------------------");
        $display("MAC VERIFICATION TEST COMPLETED");
        $display("--------------------------------");

    endtask

endclass
