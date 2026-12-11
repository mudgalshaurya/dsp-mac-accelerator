`timescale 1ns / 1ps
class mac_reference_model;

    logic signed [39:0] expected_acc;

    function new();
        expected_acc = 0;
    endfunction

    function logic signed [39:0] calculate(mac_transaction trans);

        logic signed [31:0] product;
        logic signed [39:0] extended_product;

        product = trans.data_a * trans.data_b;

        extended_product = {{8{product[31]}}, product};

        if (trans.rst)
            expected_acc = 0;

        else if (trans.clear)
            expected_acc = 0;

        else if (trans.en)
            expected_acc = expected_acc + extended_product;

        else
            expected_acc = expected_acc;

        return expected_acc;

    endfunction

endclass
