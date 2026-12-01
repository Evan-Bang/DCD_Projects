`timescale 1ns/1ps

module tb_alu;

    // Inputs
    logic [9:0] a;
    logic [9:0] b;
    logic [1:0] sel;

    // DUT outputs
    logic [9:0] f;
    logic overflow;

    // Test vectors (ONLY inputs: sel a b)
    parameter ROWS = 8;
    logic [23:0] test_vectors [0:ROWS-1];

    // Expected (golden model)
    logic [9:0] expected_f;
    logic expected_ov;

    integer i;
    integer mm_count;

    // DUT
    alu uut (
        .f(f),
        .overflow(overflow),
        .sel(sel),
        .a(a),
        .b(b)
    );

    // Clock (not required but kept for style consistency)
    logic clk;
    always begin
        clk = 1; #5;
        clk = 0; #5;
    end

    // Timeout
    initial begin
        #100000;
        $display("TIMEOUT - Simulation stopped");
        $finish;
    end

    // -------------------------------------------------
    // MAIN TEST
    // -------------------------------------------------
    initial begin
        $dumpfile("tb_alu.vcd");
        $dumpvars();
        $timeformat(-9, 0, " ns", 4);

        mm_count = 0;

        // Load input vectors ONLY
        $readmemb("tb_alu.txt", test_vectors);

        for (i = 0; i < ROWS; i = i + 1) begin

            // -----------------------------------------
            // Unpack inputs only
            // -----------------------------------------
            {sel, a, b} = test_vectors[i];

            #10;

            // -----------------------------------------
            // GOLDEN MODEL (expected result)
            // -----------------------------------------
            case (sel)

                2'b00: begin
                    logic [10:0] s;
                    s = a + b;
                    expected_f  = s[9:0];
                    expected_ov = s[10];
                end

                2'b01: begin
                    expected_f  = a - b;
                    expected_ov = (a < b);
                end

                2'b10: begin
                    logic [19:0] p;
                    p = a * b;
                    expected_f  = p[9:0];
                    expected_ov = |p[19:10];
                end

                2'b11: begin
                    if (b != 0) begin
                        expected_f  = a / b;
                        expected_ov = 0;
                    end else begin
                        expected_f  = 0;
                        expected_ov = 1;
                    end
                end

            endcase

            // -----------------------------------------
            // Display results
            // -----------------------------------------
            $display("i=%0d sel=%b a=%0d b=%0d | DUT f=%0d ov=%b | EXP f=%0d ov=%b",
                     i, sel, a, b, f, overflow,
                     expected_f, expected_ov);

            // -----------------------------------------
            // Compare
            // -----------------------------------------
            if ((f !== expected_f) || (overflow !== expected_ov)) begin
                $display("MISMATCH at i=%0d", i);
                mm_count = mm_count + 1;
            end

            #10;
        end

        // Summary
        if (mm_count == 0)
            $display("TEST PASSED - NO MISMATCHES");
        else
            $display("TEST FAILED - %0d mismatches", mm_count);

        $finish;
    end

endmodule