module top_module (
    input [3:0] x,
    input [3:0] y, 
    output [4:0] sum);
    
    //assign sum = x+y;
    wire [3:0]cin;
    full_adder inst1(x[0],y[0],1'b0,  sum[0],cin[0]);
    full_adder inst2(x[1],y[1],cin[0],sum[1],cin[1]);
    full_adder inst3(x[2],y[2],cin[1],sum[2],cin[2]);
    full_adder inst4(x[3],y[3],cin[2],sum[3],sum[4]);
   

endmodule
module full_adder (input a,input b,input cin,output sum,output cout);
    assign sum = a^b^cin;
    assign cout = (a&b)|(b&cin)|(cin&a);
endmodule