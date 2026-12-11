`timescale 1ns / 1ps

module freq_div( //numara la fiecare front crescator de ceas de intrare, 
//iar la jumate din perioada de iesire ti-l da pe ala negat
      input logic reset,
      input logic clk_100MHz,
      output logic clk_50Hz
    );
    
    logic [31:0] counter,factor=100000000/(2*50) ;
    
    always_ff @(posedge clk_100MHz, posedge reset) begin
        if(reset==1) begin 
          clk_50Hz<=0;
          counter<=0; 
         end   
       else begin
        if(counter==factor-1) begin //la jumate
           clk_50Hz<=~clk_50Hz;
           counter<=0;
          end
       else begin
          counter<=counter+1;
         end
       end
    end
endmodule
