module top_module(
    input [31:0] a,
    input [31:0] b,
    input sub,
    output [31:0] sum
);
    wire clo_hi;
    wire [15:0] s1, s2;
    wire [31:0] x_out;
    
    assign x_out = b ^ {32{sub}};
    
    // Lower 16 bits
    add16 lo (
        .a(a[15:0]),
        .b(x_out[15:0]),
        .cin(sub),
        .sum(s1),
        .cout(clo_hi) 
    );
    
    // Upper 16 bits
    add16 hi (
        .a(a[31:16]), 
        .b(x_out[31:16]),
        .cin(clo_hi),
        .sum(s2)      
    );
    
    // Connect high bits (s2) and low bits (s1)
    assign sum = {s2, s1};

endmodule