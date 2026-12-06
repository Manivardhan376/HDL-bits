module top_module(
    input [31:0] a,
    input [31:0] b,
    output [31:0] sum
);
    wire [15:0] sum1, sum2, sum3;
    wire cout1, cout2, cout3;
    wire [15:0] mux_o;

    // Lower 16 bits (carry-in = 0)
    add16 fa1 ( a[15:0],  b[15:0],  1'b0, sum1, cout1 );

    // Upper 16 bits, two versions: cin = 0 and cin = 1
    add16 fa2 ( a[31:16], b[31:16], 1'b0, sum2, cout2 );
    add16 fa3 ( a[31:16], b[31:16], 1'b1, sum3, cout3 );

    // 2-to-1 mux selected by carry-out of the first adder
    assign mux_o = (cout1 == 1'b0) ? sum2 : sum3;

    assign sum = {mux_o, sum1};
endmodule
