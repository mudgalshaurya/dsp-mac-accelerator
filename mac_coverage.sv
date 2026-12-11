`timescale 1ns / 1ps

class mac_coverage;

    logic signed [39:0] previous_acc;

    // Functional coverage group
    covergroup mac_cg with function sample(

        input bit rst,
        input bit clear,
        input bit en,

        input logic signed [15:0] data_a,
        input logic signed [15:0] data_b,

        input int unsigned action,
        input int unsigned product_class,
        input int unsigned acc_class,

        input bit overflow

    );

        option.per_instance = 1;

        // 1. Reset coverage
        cp_rst: coverpoint rst {
            bins asserted = {1};
            bins deasserted = {0};
        }

        // 2. Clear coverage
        cp_clear: coverpoint clear {
            bins asserted = {1};
            bins deasserted = {0};
        }

        // 3. Enable coverage
        cp_en: coverpoint en {
            bins enabled  = {1};
            bins disabled = {0};
        }

        // 4. Operand A coverage
        cp_a: coverpoint data_a {
            bins zero     = {16'h0000};
            bins minimum  = {16'h8000};
            bins maximum  = {16'h7FFF};
            bins negative = {[-32767:-1]};
            bins positive = {[1:32766]};
        }

        // 5. Operand B coverage
        cp_b: coverpoint data_b {
            bins zero     = {16'h0000};
            bins minimum  = {16'h8000};
            bins maximum  = {16'h7FFF};
            bins negative = {[-32767:-1]};
            bins positive = {[1:32766]};
        }

        // 6. MAC operation coverage
        // 0 = Reset
        // 1 = Clear
        // 2 = Accumulate
        // 3 = Hold

        cp_action: coverpoint action {
            bins reset      = {0};
            bins clear      = {1};
            bins accumulate = {2};
            bins hold       = {3};
        }

        // 7. Product sign coverage
        // 0 = Zero product
        // 1 = Positive product
        // 2 = Negative product

        cp_product: coverpoint product_class {
            bins zero_product     = {0};
            bins positive_product = {1};
            bins negative_product = {2};
        }

        // 8. Accumulator output coverage
        // 0 = Zero
        // 1 = Positive
        // 2 = Negative
        // 3 = Maximum
        // 4 = Minimum

        cp_acc: coverpoint acc_class {
            bins zero    = {0};
            bins positive = {1};
            bins negative = {2};
            bins maximum = {3};
            bins minimum = {4};
        }

        // 9. Overflow coverage
        cp_overflow: coverpoint overflow {
            bins no_overflow = {0};
            bins overflow_detected = {1};
        }

        // 10. Cross coverage

        // Operand A and B sign combinations
        cross cp_a, cp_b;

        // Enable versus product sign
        cross cp_en, cp_product;

        // Reset, clear and enable combinations
        cross cp_rst, cp_clear, cp_en;

        // Operation versus accumulator result
        cross cp_action, cp_acc;

    endgroup


    // Constructor
    function new();

        previous_acc = 0;

        mac_cg = new();

    endfunction


    // Sample observed transaction
    function void sample(mac_transaction trans);

        logic signed [31:0] product;

        logic signed [40:0] previous_ext;
        logic signed [40:0] product_ext;
        logic signed [40:0] full_sum;

        int unsigned action;
        int unsigned product_class;
        int unsigned acc_class;

        bit overflow;

        // Calculate product
        product = trans.data_a * trans.data_b;

        // Determine control priority
        if (trans.rst)
            action = 0;

        else if (trans.clear)
            action = 1;

        else if (trans.en)
            action = 2;

        else
            action = 3;


        // Determine product sign
        if (product == 0)
            product_class = 0;

        else if (product > 0)
            product_class = 1;

        else
            product_class = 2;


        // Determine accumulator output category
        if (trans.acc_out == 0)
            acc_class = 0;

        else if (trans.acc_out == 40'sh7FFFFFFFFF)
            acc_class = 3;

        else if (trans.acc_out == 40'sh8000000000)
            acc_class = 4;

        else if (trans.acc_out > 0)
            acc_class = 1;

        else
            acc_class = 2;
// DEBUG: Check exact accumulator boundary values

if (trans.acc_out == 40'sh7FFFFFFFFF)
    $display("COVERAGE DEBUG: ACCUMULATOR MAXIMUM HIT = %0d",
             trans.acc_out);

if (trans.acc_out == 40'sh8000000000)
    $display("COVERAGE DEBUG: ACCUMULATOR MINIMUM HIT = %0d",
             trans.acc_out);

        // Calculate mathematical sum using 41-bit arithmetic
        previous_ext = {previous_acc[39], previous_acc};

        product_ext = {{9{product[31]}}, product};

        full_sum = previous_ext + product_ext;

        overflow = 0;

        if (!trans.rst && !trans.clear && trans.en) begin

            if (full_sum > 41'sd549755813887 ||
                full_sum < -41'sd549755813888)

                overflow = 1;

        end


        // Sample coverage
        mac_cg.sample(
            trans.rst,
            trans.clear,
            trans.en,
            trans.data_a,
            trans.data_b,
            action,
            product_class,
            acc_class,
            overflow
        );

        // Update previous accumulator
        previous_acc = trans.acc_out;

    endfunction


    // Coverage report
    function void report();

    $display("\n");
    $display("================================================");
    $display("          MAC FUNCTIONAL COVERAGE REPORT");
    $display("================================================");

    $display("Overall Coverage       : %0.2f%%",
             mac_cg.get_coverage());

    $display("------------------------------------------------");

    $display("RESET Coverage         : %0.2f%%",
             mac_cg.cp_rst.get_coverage());

    $display("CLEAR Coverage         : %0.2f%%",
             mac_cg.cp_clear.get_coverage());

    $display("ENABLE Coverage        : %0.2f%%",
             mac_cg.cp_en.get_coverage());

    $display("OPERAND A Coverage     : %0.2f%%",
             mac_cg.cp_a.get_coverage());

    $display("OPERAND B Coverage     : %0.2f%%",
             mac_cg.cp_b.get_coverage());

    $display("ACTION Coverage        : %0.2f%%",
             mac_cg.cp_action.get_coverage());

    $display("PRODUCT Coverage       : %0.2f%%",
             mac_cg.cp_product.get_coverage());

    $display("ACCUMULATOR Coverage   : %0.2f%%",
             mac_cg.cp_acc.get_coverage());

    $display("OVERFLOW Coverage      : %0.2f%%",
             mac_cg.cp_overflow.get_coverage());

    $display("================================================");

endfunction

endclass

