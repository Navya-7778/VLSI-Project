module SIMD_FPGA_TOP(
    input wire clk,
    input wire [15:0] sw,
    input wire [1:0] btn,
    output wire [9:0] led
);

    wire [7:0] Sum;
    wire Cout0, Cout1;

    SIMD uut (
        .clk(clk),
        .SIMD(btn[0]),
        .Cin(btn[1]),
        .A(sw[7:0]),
        .B(sw[15:8]),
        .Sum(Sum),
        .Cout0(Cout0),
        .Cout1(Cout1)
    );

    assign led[7:0] = Sum;
    assign led[8] = Cout0;
    assign led[9] = Cout1;

endmodule
