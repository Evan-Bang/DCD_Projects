//
// lab6 : version 06/12/2020
// 
`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
//////////////////////////////////////////////////////////////////////////////////
module alu (output logic [9:0] f, output logic overflow, input logic [1:0] sel,
	input logic [9:0] a, input logic [9:0] b);
	
	always_comb begin
		overflow = 0;
		f = 0;

		case (sel)
		2'b00: begin
		logic [10:0] s;
        s = a + b;
        f = s[9:0];
        overflow = s[10];
		end
		2'b01: begin
			// subtraction
			f = a - b;
        	overflow = (a < b);
		end
		2'b10: begin
			// multiplication
			logic [19:0] prod;
            prod = a * b;
			f = prod[9:0];
			overflow = |prod[19:10];
		end
		2'b11: begin
			// division
		    if (b != 0) begin
		        f = a / b;
		        overflow = 0;
		    end else begin
		        f = 0;
		        overflow = 1;
		    end
		end
		endcase
	end
	// enter your code here

endmodule