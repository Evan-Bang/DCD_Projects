`timescale 1ns / 1ps

module bin_to_bcd (
    output logic [3:0] thousands,
    output logic [3:0] hundreds,
    output logic [3:0] tens,
    output logic [3:0] ones,
    input  logic [9:0] bin
);

    integer i;
    logic [25:0] shift;

    always_comb begin
        // clear everything
        shift = 0;

        // load binary input into LSBs
        shift[9:0] = bin;

        // double dabble (shift-add-3)
        for (i = 0; i < 10; i = i + 1) begin

            if (shift[13:10] > 4) shift[13:10] = shift[13:10] + 3;
            if (shift[17:14] > 4) shift[17:14] = shift[17:14] + 3;
            if (shift[21:18] > 4) shift[21:18] = shift[21:18] + 3;
            if (shift[25:22] > 4) shift[25:22] = shift[25:22] + 3;

            shift = shift << 1;
        end

        // extract digits
        ones      = shift[13:10];
        tens      = shift[17:14];
        hundreds  = shift[21:18];
        thousands = shift[25:22];
    end

endmodule