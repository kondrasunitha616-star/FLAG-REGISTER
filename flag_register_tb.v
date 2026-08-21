`timescale 1ns/1ps

module flag_register_tb;

    reg        clk;
    reg        reset;
    reg        enable;

    reg [7:0]  result;
    reg        carry_in;
    reg        overflow_in;

    wire       carry_flag;
    wire       zero_flag;
    wire       sign_flag;
    wire       overflow_flag;


    // ------------------------------------------------
    // DUT
    // ------------------------------------------------

    flag_register uut (
        .clk            (clk),
        .reset          (reset),
        .enable         (enable),
        .result         (result),
        .carry_in       (carry_in),
        .overflow_in    (overflow_in),

        .carry_flag     (carry_flag),
        .zero_flag      (zero_flag),
        .sign_flag      (sign_flag),
        .overflow_flag  (overflow_flag)
    );


    // ------------------------------------------------
    // Clock generation
    // ------------------------------------------------

    initial begin
        clk = 1'b0;

        forever #5 clk = ~clk;
    end


    // ------------------------------------------------
    // Waveform generation
    // ------------------------------------------------

    initial begin
        $dumpfile("flag_register.vcd");
        $dumpvars(0, flag_register_tb);
    end


    // ------------------------------------------------
    // Test sequence
    // ------------------------------------------------

    initial begin

        $display("========================================");
        $display("       FLAG REGISTER TESTBENCH");
        $display("========================================");


        // Initial values
        reset      = 1'b1;
        enable     = 1'b0;
        result     = 8'b0;
        carry_in   = 1'b0;
        overflow_in = 1'b0;


        // --------------------------------------------
        // Reset
        // --------------------------------------------

        #10;

        reset = 1'b0;


        // --------------------------------------------
        // TEST 1
        // Normal positive result
        // --------------------------------------------

        $display("TEST 1: Normal result");

        enable      = 1'b1;
        result      = 8'b00000101;
        carry_in    = 1'b0;
        overflow_in = 1'b0;

        #10;

        $display(
            "Result=%b CF=%b ZF=%b SF=%b OF=%b",
            result,
            carry_flag,
            zero_flag,
            sign_flag,
            overflow_flag
        );


        // --------------------------------------------
        // TEST 2
        // Zero result
        // --------------------------------------------

        $display("TEST 2: Zero result");

        result      = 8'b00000000;
        carry_in    = 1'b0;
        overflow_in = 1'b0;

        #10;

        $display(
            "Result=%b CF=%b ZF=%b SF=%b OF=%b",
            result,
            carry_flag,
            zero_flag,
            sign_flag,
            overflow_flag
        );


        // --------------------------------------------
        // TEST 3
        // Negative result
        // --------------------------------------------

        $display("TEST 3: Negative result");

        result      = 8'b10000001;
        carry_in    = 1'b0;
        overflow_in = 1'b0;

        #10;

        $display(
            "Result=%b CF=%b ZF=%b SF=%b OF=%b",
            result,
            carry_flag,
            zero_flag,
            sign_flag,
            overflow_flag
        );


        // --------------------------------------------
        // TEST 4
        // Carry condition
        // --------------------------------------------

        $display("TEST 4: Carry flag");

        result      = 8'b00000000;
        carry_in    = 1'b1;
        overflow_in = 1'b0;

        #10;

        $display(
            "Result=%b CF=%b ZF=%b SF=%b OF=%b",
            result,
            carry_flag,
            zero_flag,
            sign_flag,
            overflow_flag
        );


        // --------------------------------------------
        // TEST 5
        // Overflow condition
        // --------------------------------------------

        $display("TEST 5: Overflow flag");

        result      = 8'b10000000;
        carry_in    = 1'b0;
        overflow_in = 1'b1;

        #10;

        $display(
            "Result=%b CF=%b ZF=%b SF=%b OF=%b",
            result,
            carry_flag,
            zero_flag,
            sign_flag,
            overflow_flag
        );


        // --------------------------------------------
        // TEST 6
        // Multiple flags
        // --------------------------------------------

        $display("TEST 6: Multiple flags");

        result      = 8'b00000000;
        carry_in    = 1'b1;
        overflow_in = 1'b1;

        #10;

        $display(
            "Result=%b CF=%b ZF=%b SF=%b OF=%b",
            result,
            carry_flag,
            zero_flag,
            sign_flag,
            overflow_flag
        );


        #10;

        $display("========================================");
        $display("       SIMULATION COMPLETED");
        $display("========================================");

        $finish;

    end

endmodule