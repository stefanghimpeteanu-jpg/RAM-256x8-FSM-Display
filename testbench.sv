`timescale 1ns / 1ps

module testbench();
       logic we;
	   logic [7:0] data_in; //data_in=data_write
	   logic clk_100MHz;
	   logic reset;
	   logic [7:0] addr;//addr_read=addr_write=addr
	   logic [3:0] en_7seg_data,en_7seg_addr;
	   logic [6:0] out_7seg_data,out_7seg_addr;

       top top_dut(.*);
       
       initial #200 $stop(); 
       
       initial begin 
         clk_100MHz=0;
         forever #5 clk_100MHz=~clk_100MHz;
       end
       
       initial begin
         reset=1;
         #5 reset=0;
       end
       
       initial begin
          we=0;
         #15 we=1;
         #30 we=0;
       end
       
       initial begin
          data_in=0;
          #15 data_in=250;
          #10 data_in=185;
          #10 data_in=131;
       end
       
       initial begin
          addr=0;
         #25 addr=25;
         #10 addr=12;
         #10 addr=0;
         #30 addr=25;
         #30 addr=12;
       end
endmodule
