
`timescale 1ns / 1ps

class mac_generator;

    mac_transaction trans;
    mailbox gen2drv;

    function new(mailbox gen2drv);
        this.gen2drv = gen2drv;
    endfunction


    // Directed transaction
    task send(
        input logic signed [15:0] a,
        input logic signed [15:0] b,
        input logic en,
        input logic clear,
        input logic rst
    );

        trans = new();

        trans.data_a = a;
        trans.data_b = b;
        trans.en = en;
        trans.clear = clear;
        trans.rst = rst;

        gen2drv.put(trans);

        $display(
            "GEN DIRECTED: A=%0d B=%0d EN=%0b CLEAR=%0b RST=%0b",
            a, b, en, clear, rst
        );

    endtask


    task run();

        int i;

        // 12 directed tests
        $display("DIRECTED TESTS STARTED");

        send(0, 0, 0, 0, 1);
        send(5, 10, 1, 0, 0);
        send(-5, 10, 1, 0, 0);
        send(-5, -10, 1, 0, 0);
        send(0, 100, 1, 0, 0);
        send(20, 10, 0, 0, 0);
        send(5, 5, 1, 1, 0);
        send(10, 10, 1, 0, 0);
        send(20, 20, 1, 1, 1);
        send(32767, 32767, 1, 0, 0);
        send(-32768, -32768, 1, 0, 0);
        send(100, 100, 1, 1, 0);

        $display("DIRECTED TESTS COMPLETED");


        // 8 constrained-random tests
        $display("RANDOM TESTS STARTED");

        repeat(8) begin

            trans = new();

            if (!trans.randomize() with {
                rst == 0;
                clear == 0;
                en == 1;
            })
                $fatal(1, "Randomization failed");

            gen2drv.put(trans);

            $display(
                "GEN RANDOM: A=%0d B=%0d EN=%0b",
                trans.data_a, trans.data_b, trans.en
            );

        end

        $display("RANDOM TESTS COMPLETED");


        // Clear accumulator before overflow test
        $display("OVERFLOW TEST STARTED");

        send(0, 0, 0, 1, 0);


        // 513 maximum positive additions
        // 512 additions to reach exact accumulator minimum
for (i = 0; i < 512; i++) begin

    trans = new();

    trans.data_a = 16'sh8000;  // -32768
    trans.data_b = 16'sh8000;  // -32768

    trans.en = 1;
    trans.clear = 0;
    trans.rst = 0;

    gen2drv.put(trans);

    if ((i == 0) || (i == 510) || (i == 511))
        $display("BOUNDARY TEST: Operation %0d sent", i + 1);

end

// One additional operation to reach exact accumulator maximum
trans = new();

trans.data_a = 16'shFFFF;  // -1
trans.data_b = 16'sd1;     // +1

trans.en = 1;
trans.clear = 0;
trans.rst = 0;

gen2drv.put(trans);

$display("BOUNDARY TEST: Final operation sent");

        $display("OVERFLOW TEST COMPLETED");
        $display("TOTAL TRANSACTIONS = 534");

    endtask

endclass
