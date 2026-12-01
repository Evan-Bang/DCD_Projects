typedef enum logic [1:0] {IDLE, PLAY, STOP} state_type;
module fsm (output state_type state, input logic clk, input logic key0, input logic key1);
state_type next_state;
    always_ff @(posedge clk) begin
        state <= next_state;
    end
    always_comb begin
        next_state = state;
        if (key1) begin
            next_state = STOP;
        end
        case (state)
            IDLE: begin
                if (key0) begin
                    next_state = PLAY;
                end
            end
            PLAY: begin
                next_state = PLAY;
                if (key1) begin
                    next_state = STOP;
                end
            end
            STOP: begin
                next_state = IDLE;
            end
        endcase
    end
endmodule