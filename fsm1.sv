`timescale 1ns / 1ps

module fsm1(
    input logic clock,
    input logic reset,
    output logic [3:0] out
);

localparam DIGIT0 = 0;
localparam DIGIT1 = 1;
localparam DIGIT2 = 2;

logic [1:0] state, state_next; // 2^n >=3 stari -> minim n=2

always_ff @(posedge clock,posedge reset) begin
    if(reset == 1)
        state <= DIGIT0;
    else
        state <= state_next;
end

always_comb begin
    state_next = state;
    case(state)
        DIGIT0: begin
                state_next = DIGIT1;
            end
        DIGIT1: begin
                state_next = DIGIT2;
            end
        DIGIT2: begin
                state_next = DIGIT0;
            end
        default: state_next = DIGIT0;
	endcase
end

   always_comb begin
      if(state==DIGIT0) out=4'b1110;
      if(state==DIGIT1) out=4'b1101;
      if(state==DIGIT2) out=4'b1011;
   end

endmodule