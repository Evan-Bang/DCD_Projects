//
// lab6 : version 06/12/2020
// 
`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
//////////////////////////////////////////////////////////////////////////////////
module alu (output logic [9:0] f, output logic overflow, output logic div_0, output logic neg, input logic [1:0] sel,
	input logic signed [9:0] a, input logic signed [9:0] b);
	logic signed [20:0] result;
	always_comb begin
		overflow = 0;
		f = 0;
		div_0 = 0;
		neg = 0;
		result = 0;
		case (sel)
		2'b00: begin
        	result = a + b;
		end
		2'b01: begin
			// subtraction
			result = a - b;
			neg = a < b;
		end
		2'b10: begin
			// multiplication
            result = a * b;
		end
		2'b11: begin
			// division
		    if (b == 0) begin
		        result = 0;
		        div_0 = 1;
		    end else begin
		        result = a / b;
		    end
		end
		endcase
		overflow = (result > 511) || (result < -512);
		if (result < 0) begin
        	neg = 1;
        	f = -result;
    	end else begin
        	neg = result[10];
        	f = result[9:0];
    	end
	end
endmodule