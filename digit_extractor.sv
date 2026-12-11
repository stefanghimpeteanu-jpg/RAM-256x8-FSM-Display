`timescale 1ns / 1ps

module digit_extractor( //sel=4 biti dupa nr din DIGIT
       input logic [7:0] in,
       input logic [3:0] sel,
       output logic [3:0] out
    );
    
    always_comb begin
    if(sel==4'b1110) out=in%10;
    if(sel==4'b1101) out=(in/10)%10;
    if(sel==4'b1011) out=in/100;
    
    end
    
endmodule
