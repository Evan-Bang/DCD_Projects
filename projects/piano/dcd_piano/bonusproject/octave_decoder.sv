module octave_decoder (output logic [3:0] octave, output logic play_enable, input logic [4:0] octave_in);
    always_comb begin
        case (octave_in)
            5'b00001: octave = 4'd0;
            5'b00010: octave = 4'd1;
            5'b00100: octave = 4'd2;
            5'b01000: octave = 4'd3;
            5'b10000: octave = 4'd4;
            default: octave = 4'd0;
        endcase
    end
endmodule