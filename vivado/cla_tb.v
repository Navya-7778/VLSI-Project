`timescale 1ns/1ps
module CLA_tb;
    reg clk;
    reg [3:0] A, B;
    reg Cin;
    wire [3:0] Sum;
    wire Cout;
    integer a, b, ci, tests;
    reg [4:0] expected;

    CLA uut (
        .clk(clk), .A(A), .B(B), .Cin(Cin), .Sum(Sum), .Cout(Cout)
    );

    initial begin
        clk = 0;
        forever #5 clk = ~clk;
    end

    initial begin
        $dumpfile("CLA.vcd");
        $dumpvars(0, CLA_tb);

        A = 0; B = 0; Cin = 0; tests = 0;

        for (a = 0; a < 16; a = a + 1)
            for (b = 0; b < 16; b = b + 1)
                for (ci = 0; ci < 2; ci = ci + 1) begin
                    @(negedge clk);
                    A = a; B = b; Cin = ci;
                    expected = a + b + ci;

                    @(posedge clk);
                    @(posedge clk);
                    #1;
                    if ({Cout, Sum} !== expected) begin
                        $display("FAIL A=%h B=%h Cin=%b: got %b_%h expected %h",
                                 A, B, Cin, Cout, Sum, expected);
                        $fatal(1);
                    end
                    tests = tests + 1;
                end

        $display("PASS: all %0d CLA combinations verified.", tests);
        $finish;
    end
endmodule
