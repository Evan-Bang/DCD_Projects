typedef enum logic [2:0] {C, D, E, F, G, A, B} notetype;
module note_decoder (output notetype note, input logic [2:0] note_bin);

always_comb begin
    case (note_bin)
        3'b000: note = C;
        3'b001: note = D;
        3'b010: note = E;
        3'b011: note = F;
        3'b100: note = G;
        3'b101: note = A;
        3'b110: note = B;
        default: note = C;
    endcase
end

endmodule