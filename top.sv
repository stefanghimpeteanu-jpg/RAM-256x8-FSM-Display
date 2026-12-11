`timescale 1ns / 1ps

module top(
      input logic we,
	  input logic [7:0] data_in, //data_in=data_write
	  input logic clk_100MHz,
	  input logic reset,
	  input logic [7:0] addr, //addr_read=addr_write=addr
	  output logic [3:0] en_7seg_data,en_7seg_addr,
	  output logic [6:0] out_7seg_data,out_7seg_addr
    );
    
    logic [7:0] w0;
    logic [3:0] w2,w3;
    logic w1;
    
    ram_256x8 r1(
        .data_in(data_in),
        .addr(addr),
        .we(we),
        .clock(clk_100MHz),
        .data_out(w0)
    );
    
    freq_div f(
        .clk_100MHz(clk_100MHz),
        .reset(reset),
        .clk_50Hz(w1)
    );
    
    fsm1 f1(
       .clock(clk_100MHz),
       .reset(reset),
       .out(en_7seg_data)
    );
    
    fsm1 f2(
       .clock(clk_100MHz),
       .reset(reset),
       .out(en_7seg_addr)
    );
    
    digit_extractor brezeanu(
       .in(w0),
       .sel(en_7seg_data),
       .out(w2)
    );
    
    digit_extractor pristavudraghici(
       .in(addr),
       .sel(en_7seg_addr),
       .out(w3)
    );
    
    transcodor_7seg t1(
      .in(w2),
      .out(out_7seg_data)
    );
    
    transcodor_7seg t2(
      .in(w3),
      .out(out_7seg_addr)
    );
endmodule
