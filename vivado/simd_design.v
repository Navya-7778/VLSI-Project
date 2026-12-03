module SIMD(
    input clk,
    input SIMD,
    input Cin,
    input [7:0] A,
    input [7:0] B,
    output [7:0] Sum,
    output Cout0,
    output Cout1
);

    wire [3:0] Sum_low;
    wire [3:0] Sum_high;

    wire Cout_low_comb;
    wire Cin_high;

    assign Cin_high = (~SIMD) & Cout_low_comb;

    CLA CLA_LOW (
        .clk(clk),
        .Cin(Cin),
        .A(A[3:0]),
        .B(B[3:0]),
        .Sum(Sum_low),
        .Cout(Cout0),
        .Cout_comb(Cout_low_comb)
    );

    CLA CLA_HIGH (
        .clk(clk),
        .Cin(Cin_high),
        .A(A[7:4]),
        .B(B[7:4]),
        .Sum(Sum_high),
        .Cout(Cout1),
        .Cout_comb()
    );

    assign Sum = {Sum_high, Sum_low};

endmodule
