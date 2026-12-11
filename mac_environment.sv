
`timescale 1ns / 1ps

class mac_environment;

    // Verification components
    mac_generator gen;
    mac_driver drv;
    mac_monitor mon;
    mac_scoreboard scb;
    mac_coverage cov;

    // Mailboxes
    mailbox gen2drv;
    mailbox mon2scb;

    // Virtual interface
    virtual mac_if vif;


    // Constructor
    function new(virtual mac_if vif);

        this.vif = vif;

        // Create mailboxes
        gen2drv = new();
        mon2scb = new();

        // Create coverage object
        cov = new();

        // Create verification components
        gen = new(gen2drv);
        drv = new(vif, gen2drv);
        mon = new(vif, mon2scb, cov);
        scb = new(mon2scb);

    endfunction


    // Run environment
    task run();

        // Start monitor and scoreboard
        fork : MONITOR_SCOREBOARD

            mon.run();
            scb.run();

        join_none


        // Run generator and driver together
        fork

            gen.run();
            drv.run();

        join


        // Allow final transaction to be monitored
        @(posedge vif.clk);
        #2;


        // Stop monitor and scoreboard
        disable MONITOR_SCOREBOARD;


        // Display scoreboard summary
        $display("--------------------------------");
        $display("MAC VERIFICATION SUMMARY");
        $display("PASS COUNT = %0d", scb.pass_count);
        $display("FAIL COUNT = %0d", scb.fail_count);
        $display("--------------------------------");


        // Display functional coverage
        cov.report();

    endtask

endclass
