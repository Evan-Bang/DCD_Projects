module calculator_wrapper (
    output logic [9:0] result_out,
    output logic overflow,
    output logic div_0,
    output logic neg,
    output logic [1:0] executed_op,
    output logic display,
    output state_type state,
    input  logic [9:0] sw,
    input  logic rst,
    input  logic next,
    input  logic clk
);

  logic [9:0] input_1, input_2;
  logic [9:0] alu_out;
  logic [1:0] operation;
  logic [9:0] a_reg, b_reg;
  logic ofl;
  logic n;
  logic d0;

  fsm u_fsm (.state(state), .rst(rst), .clk(clk), .next(next));

  alu u_alu (
      .f(alu_out),
      .overflow(ofl),
      .div_0(d0),
      .neg(n),
      .sel(operation),
      .a(input_1),
      .b(input_2)
  );

  always_ff @(posedge clk or posedge rst) begin
    if (rst) begin
        input_1 <= 0;
        input_2 <= 0;
        operation <= 0;
        result_out <= 0;
        overflow <= 0;
        executed_op <= 0;
        display <= 0;
        neg <= 0;
        div_0 <= 0;
    end else begin
        case (state)

            IDLE: begin
                display <= 0;
            end

            LOAD_A: begin
                input_1 <= sw;
            end

            LOAD_B: begin
                input_2 <= sw;
            end

            SELECT_OP: begin
                a_reg <= input_1;
                b_reg <= input_2;
                operation <= sw[1:0];
            end

            EXECUTE: begin
                result_out <= alu_out;
                overflow <= ofl;
                executed_op <= operation;
                div_0 <= d0;
                neg <= n;
            end

            DISPLAY: begin
                display <= 1;
            end

        endcase
    end
  end

endmodule