module top_module ( input clk, input d, output q );

	wire d12,d23;
    	my_dff dff1(clk,d,d12);
    	my_dff dff2(clk,d12,d23);
    	my_dff dff3(clk,d23,q);
endmodule
