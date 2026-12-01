
module calculator_top (output logic [6:0] disp0, output logic [6:0] disp1, output logic [6:0] disp2, output logic [6:0] disp3, output logic [6:0] disp5, output state_type state, input logic [9:0] sw, input logic clk, input logic rst, input logic next);
    logic [3:0] thousands, hundreds, tens, ones;
    logic overflow, display;
    logic [6:0] val0, val1, val2, val3;
    logic [1:0] executed_op;
    logic [9:0] bin;
    
    calculator_wrapper u_wrap (.result_out(bin), .state(state), .display(display), .overflow(overflow), .executed_op(executed_op), .sw(sw), .rst(rst), .next(next), .clk(clk));
    bin_to_bcd u_bcd (.thousands(thousands), .hundreds(hundreds), .tens(tens), .ones(ones), .bin(bin));
    svn_seg_decoder u_seg0 (.seg_out(val0), .bcd_in(ones), .display_on(1));
    svn_seg_decoder u_seg1 (.seg_out(val1), .bcd_in(tens), .display_on(1));
    svn_seg_decoder u_seg2 (.seg_out(val2), .bcd_in(hundreds), .display_on(1));
    svn_seg_decoder u_seg3 (.seg_out(val3), .bcd_in(thousands), .display_on(1));
    always_comb begin
        disp0 = 7'b1111111;
        disp1 = 7'b1111111;
        disp2 = 7'b1111111;
        disp3 = 7'b1111111;
        disp5 = 7'b1111111;
        if (display) begin
        
            disp3 = val3;
            disp2 = val2;
            disp1 = val1;
            disp0 = val0;
            case (executed_op)
            2'b00: begin
            disp5 = 7'b0001000;
            end
            2'b01: begin
            disp5 = 7'b0100100;
            end
            2'b10: begin
            disp5 = 7'b1001000;
            end
            2'b11: begin
            disp5 = 7'b1000010;
            end
            endcase
        end
    end
endmodule