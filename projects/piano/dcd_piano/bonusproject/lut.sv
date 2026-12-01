module lut (output logic [21:0] n_out, input notetype note, input logic [3:0] octave);
logic [21:0] n;
    always_comb begin
        case (note)
            C: n = 22'd382219;
            D: n = 22'd340530;
            E: n = 22'd303370;
            F: n = 22'd286344;
            G: n = 22'd255102;
            A: n = 22'd227273;
            B: n = 22'd202478;
            default: n = 22'd0;
        endcase
        case (octave)
            0: n_out = n << 2;
            1: n_out = n << 1;
            2: n_out = n;
            3: n_out = n >> 1;
            4: n_out = n >> 2;
            default: n_out = 0;
        endcase
    end
endmodule
        