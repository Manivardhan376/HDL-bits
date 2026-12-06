module top_module( 
    input a, b, sel,
    output out ); 
    always @ (sel) begin
       out = sel?b:a; 
    end
endmodule
