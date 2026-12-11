`timescale 1ns / 1ps

module ram_256x8 //m=2^8, unde addr=8 biti si iesire pe 8 
	(
	    input logic clock,
		input logic [7:0] addr, //addr_read=addr_write=addr
			output logic [7:0] data_out, //data_out=data_read
		// interfata de scriere
			input logic we,
			input logic [7:0] data_in //data_in=data_write
    );
    
logic [7:0] memorie_efectiva [0:255]; // memorie cu locatiile de la 0 la 63, fiecare avand 8 biti    

assign data_out = memorie_efectiva[addr]; // fara registru pe iesire => citire asincrona fata de clock 
    
always_ff @(posedge clock)
begin    
    if(we == 1)
    	begin
    	memorie_efectiva[addr] <= data_in; // scriu la locatia data de "addr_write" din memoria efectiva datele "data_write"
    	end 
end    
    
endmodule