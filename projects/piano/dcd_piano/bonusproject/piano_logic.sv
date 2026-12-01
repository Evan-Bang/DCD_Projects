module piano_logic (output logic display_octave, output logic play_enable, output logic audio_out, input state_type state, input logic clk, input logic tc, input logic [4:0] sw);
    logic audio_in;
    always_ff @(posedge clk) begin
        audio_out <= audio_in;
    end
    always_comb begin
        audio_in = audio_out;
        display_octave = |sw;
        play_enable = 1'b0;
        if (state == PLAY) begin
            play_enable = 1'b1;
            if (tc) begin
                audio_in = ~audio_out;
            end
        end else begin
            audio_in = 1'b0;
        end
    end   
endmodule