module calculator_top (output logic [6:0] disp0, output logic [6:0] disp1, output logic [6:0] disp2, output logic [6:0] disp3, output logic [6:0] disp4, output logic [6:0] disp5, output state_type state, input logic [9:0] sw, input logic clk, input logic rst, input logic next);
    logic [3:0] thousands, hundreds, tens, ones, thousands_input, hundreds_input, tens_input, ones_input;
    logic overflow, display, neg, div_0;
    logic [6:0] val0, val1, val2, val3, val0_input, val1_input, val2_input, val3_input;
    logic [1:0] executed_op;
    logic [9:0] bin;
    calculator_wrapper u_wrap (.result_out(bin), .state(state), .display(display), .overflow(overflow), .div_0(div_0), .neg(neg), .executed_op(executed_op), .sw(sw), .rst(rst), .next(next), .clk(clk));
    bin_to_bcd u_bcd0 (.thousands(thousands), .hundreds(hundreds), .tens(tens), .ones(ones), .bin(bin));
    bin_to_bcd u_bcd1 (.thousands(thousands_input), .hundreds(hundreds_input), .tens(tens_input), .ones(ones_input), .bin(sw));
    svn_seg_decoder u_seg0 (.seg_out(val0), .bcd_in(ones), .display_on(1));
    svn_seg_decoder u_seg1 (.seg_out(val1), .bcd_in(tens), .display_on(1));
    svn_seg_decoder u_seg2 (.seg_out(val2), .bcd_in(hundreds), .display_on(1));
    svn_seg_decoder u_seg3 (.seg_out(val3), .bcd_in(thousands), .display_on(1));
    svn_seg_decoder u_seg0_in (.seg_out(val0_input), .bcd_in(ones_input), .display_on(1));
    svn_seg_decoder u_seg1_in (.seg_out(val1_input), .bcd_in(tens_input), .display_on(1));
    svn_seg_decoder u_seg2_in (.seg_out(val2_input), .bcd_in(hundreds_input), .display_on(1));
    svn_seg_decoder u_seg3_in (.seg_out(val3_input), .bcd_in(thousands_input), .display_on(1));
    always_comb begin
        disp0 = 7'b1111111;
        disp1 = 7'b1111111;
        disp2 = 7'b1111111;
        disp3 = 7'b1111111;
        disp4 = 7'b1111111;
        disp5 = 7'b1111111;
        if (state == DISPLAY) begin
            if (overflow) begin
            disp3 = 7'b1000000;
            disp2 = 7'b1000001;
            disp1 = 7'b0001110;
            disp0 = 7'b1000111;
            end else if (div_0) begin
            disp3 = 7'b0100001;
            disp2 = 7'b1111001;
            disp1 = 7'b1000001;
            disp0 = 7'b1000000;
            end else begin
            disp3 = val3;
            disp2 = val2;
            disp1 = val1;
            disp0 = val0;
            if (neg) begin
            disp4 = 7'b0111111;
            end
            case (executed_op)
            2'b00: begin
            disp5 = 7'b0001000;
            end
            2'b01: begin
            disp5 = 7'b0010010;
            end
            2'b10: begin
            disp5 = 7'b0001001;
            end
            2'b11: begin
            disp5 = 7'b0000011;
            end
            endcase
            end
        end else if (state == LOAD_A) begin
            disp0 = val0_input;
            disp1 = val1_input;
            disp2 = val2_input;
            disp3 = val3_input;
        end else if (state == LOAD_B) begin
            disp0 = val0_input;
            disp1 = val1_input;
            disp2 = val2_input;
            disp3 = val3_input;
        end
    end
endmodule