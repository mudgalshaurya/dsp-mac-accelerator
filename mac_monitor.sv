
`timescale 1ns / 1ps

class mac_monitor;

    virtual mac_if vif;

    mailbox mon2scb;

    mac_transaction trans;

    // Coverage object
    mac_coverage cov;

    // Constructor
    function new(
        virtual mac_if vif,
        mailbox mon2scb,
        mac_coverage cov
    );

        this.vif = vif;
        this.mon2scb = mon2scb;
        this.cov = cov;

    endfunction


    // Monitor task
    task run();

        forever begin

            @(posedge vif.clk);
            #1;

            trans = new();

            // Sample DUT inputs
            trans.data_a = vif.data_a;
            trans.data_b = vif.data_b;

            trans.en = vif.en;
            trans.clear = vif.clear;
            trans.rst = vif.rst;

            // Sample actual DUT output
            trans.acc_out = vif.acc_out;

            // Send transaction to scoreboard
            mon2scb.put(trans);

            // Sample functional coverage
            cov.sample(trans);

            $display(
                "MONITOR: A=%0d B=%0d EN=%0b CLEAR=%0b RST=%0b ACC_OUT=%0d",
                trans.data_a,
                trans.data_b,
                trans.en,
                trans.clear,
                trans.rst,
                trans.acc_out
            );

        end

    endtask

endclass
