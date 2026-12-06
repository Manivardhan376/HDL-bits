`default_nettype none
module top_module(
    input a,
    input b,
    input c,
    input d,
    output out,
    output out_n   ); 
	wire and_out1;
 	wire and_out2;
    	wire not_in;
   	assign and_out1 = a&b; 
    	assign and_out2 = c&d;
    	assign not_in = and_out1|and_out2;
    	assign out = not_in;
    	assign out_n = ~not_in;
endmodule
