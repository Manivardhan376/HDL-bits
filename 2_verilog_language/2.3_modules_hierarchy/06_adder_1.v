module top_module(
    input [31:0] a,
    input [31:0] b,
    output [31:0] sum
);
    wire c2;
    wire [15:0]s1,s2;
    add16 lo(
        	 .a(a[15:0]), 
             .b(b[15:0]),
             .cin(1'b0), 
             .sum(s1),
             .cout(c2)
            );
    add16 hi(
        .a(a[31:16]),
        .b(b[31:16]),
        .cin(c2),
        .sum(s2)
    );
    assign sum = {s2,s1};
endmodule
