module CLA_FPGA_TOP (
    input wire clk,
    input wire [8:0] sw,
    output wire [4:0] led
);
    CLA uut (
        .clk(clk),
        .Cin(sw[8]),
        .A(sw[3:0]),
        .B(sw[7:4]),
        .Sum(led[3:0]),
        .Cout(led[4]),
        .Cout_comb()
    );
endmodule
