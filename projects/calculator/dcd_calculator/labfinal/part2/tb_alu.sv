`timescale 1ns/1ps

module tb_alu;

    // -------------------------
    // DUT inputs
    // -------------------------
    logic signed [9:0] a;
    logic signed [9:0] b;
    logic [1:0] sel;

    // -------------------------
    // DUT outputs
    // -------------------------
    logic [9:0] f;
    logic overflow;
    logic div_0;
    logic neg;

    // -------------------------
    // Test vectors (input only)
    // -------------------------
    parameter ROWS = 8;
    logic [21:0] test_vectors [0:ROWS-1];

    integer i;
    integer mm_count;

    // -------------------------
    // GOLDEN MODEL signals (MUST be declared here)
    // -------------------------
    logic signed [20:0] res;
    logic [9:0] exp_f;
    logic exp_overflow;
    logic exp_div_0;
    logic exp_neg;

    // -------------------------
    // DUT
    // -------------------------
    alu uut (
        .f(f),
        .overflow(overflow),
        .div_0(div_0),
        .neg(neg),
        .sel(sel),
        .a(a),
        .b(b)
    );

    // -------------------------
    // Clock (optional)
    // -------------------------
    logic clk;
    always begin
        clk = 1; #5;
        clk = 0; #5;
    end

    // -------------------------
    // Timeout
    // -------------------------
    initial begin
        #100000;
        $display("TIMEOUT");
        $finish;
    end

    // -------------------------
    // MAIN TEST
    // -------------------------
    initial begin
        $dumpfile("tb_alu.vcd");
        $dumpvars();
        $timeformat(-9, 0, " ns", 4);

        mm_count = 0;

        // Load input vectors ONLY (sel a b)
        $readmemb("tb_alu.txt", test_vectors);

        for (i = 0; i < ROWS; i = i + 1) begin

            // -------------------------
            // unpack inputs
            // -------------------------
            {sel, a, b} = test_vectors[i];

            #10;

            // -------------------------
            // GOLDEN MODEL (no inline declarations!)
            // -------------------------
            exp_div_0 = 0;
            exp_neg   = 0;
            res       = 0;

            case (sel)

                2'b00: res = a + b;

                2'b01: begin
                    res = a - b;
                    if (a < b) exp_neg = 1;
                end

                2'b10: res = a * b;

                2'b11: begin
                    if (b == 0) begin
                        res = 0;
                        exp_div_0 = 1;
                    end else begin
                        res = a / b;
                    end
                end

            endcase

            // -------------------------
            // overflow logic (same as DUT)
            // -------------------------
            if ((res > 511) || (res < -512))
                exp_overflow = 1;
            else
                exp_overflow = 0;

            // -------------------------
            // match DUT formatting
            // -------------------------
            if (res < 0) begin
                exp_neg = 1;
                exp_f = -res[9:0];
            end else begin
                exp_neg = res[10];
                exp_f = res[9:0];
            end

            // -------------------------
            // DISPLAY
            // -------------------------
            $display("i=%0d sel=%b a=%0d b=%0d | f=%0d ov=%b div0=%b neg=%b",
                     i, sel, a, b, f, overflow, div_0, neg);

            // -------------------------
            // CHECK
            // -------------------------
            if ((f !== exp_f) ||
                (overflow !== exp_overflow) ||
                (div_0 !== exp_div_0) ||
                (neg !== exp_neg)) begin

                $display("MISMATCH i=%0d", i);
                $display("   EXP: f=%0d ov=%b div0=%b neg=%b",
                         exp_f, exp_overflow, exp_div_0, exp_neg);
                $display("   GOT: f=%0d ov=%b div0=%b neg=%b",
                         f, overflow, div_0, neg);

                mm_count = mm_count + 1;
            end

            #10;
        end

        // -------------------------
        // SUMMARY
        // -------------------------
        if (mm_count == 0)
            $display("TEST PASSED");
        else
            $display("TEST FAILED - %0d mismatches", mm_count);

        $finish;
    end

endmodule