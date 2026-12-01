// Code your design here
`timescale 1ns/1ns
module counter_divider #(parameter BIT_SIZE=4)
  (output reg tc, input wire clk, input wire rst,
   input wire [BIT_SIZE-1:0] i_count, input wire ena);
  
  reg [BIT_SIZE-1:0] count, next_count;
  
  // synchronous logic
  always @(posedge clk) begin
    count <= next_count;
  end
  
  // combinational logic
  always @* begin
    // defaults
    tc = 0;
    next_count = count;	// hold the count
    if (ena == 1) begin
      // count down
      next_count = count - 1;
      if (count == 0) begin
        tc = 1;	// set tc to 1 if count = 0
        next_count = i_count;	// and initialize to i_count
      end	// end of count = 0 if
    end	// end of enable if
    // priority logic
    if (rst == 1) begin
      next_count = i_count;	// and initialize to i_count
    end
  end
  
endmodule