`timescale 1ns / 1ps
typedef enum logic [2:0] {
    IDLE,
    LOAD_A,
    LOAD_B,
    SELECT_OP,
    EXECUTE,
    DISPLAY
} state_type;

module fsm (output state_type state,
	input logic rst, input logic clk, input logic next);
	
	state_type next_state;
	logic next_sync0, next_sync1;
    logic next_pulse;
	// sequential logic

    always_ff @(posedge clk) begin
        next_sync0 <= next;
        next_sync1 <= next_sync0;
    end

    assign next_pulse = next_sync0 & ~next_sync1;
	always_ff @(posedge clk) begin
		if (rst) begin
		state <= IDLE;
		end else if (next_pulse) begin
		state <= next_state;
		end
	end

	// combinational logic
	always_comb begin
		// defaults
		next_state = state;
		// priority logic
		if (rst == 1'b1) begin
		next_state = IDLE;
		end else begin
		// main logic
		case (state)
		IDLE: begin
		next_state = LOAD_A;
		end
		LOAD_A: begin
		next_state = LOAD_B;
		end
		LOAD_B: begin
		next_state = SELECT_OP;
		end
		SELECT_OP: begin
		next_state = EXECUTE;
		end
		EXECUTE: begin
		next_state = DISPLAY;
		end
		DISPLAY: begin
		next_state = IDLE;
		end
		endcase
		end
		
	end

endmodule
