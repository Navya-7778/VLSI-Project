`timescale 1ns/1ps
module SIMD_tb;
    reg clk, SIMD, Cin;
    reg [7:0] A, B;
    wire [7:0] Sum;
    wire Cout0, Cout1;
    integer tests;

    SIMD uut (
        .clk(clk), .SIMD(SIMD), .Cin(Cin), .A(A), .B(B),
        .Sum(Sum), .Cout0(Cout0), .Cout1(Cout1)
    );

    initial begin
        clk = 0;
        forever #5 clk = ~clk;
    end

    task run_test;
        input mode;
        input [7:0] a_in, b_in;
        input cin_in;
        reg [8:0] exp_sum;
        reg [4:0] exp_lo, exp_hi;
        begin
            @(negedge clk);
            SIMD = mode; A = a_in; B = b_in; Cin = cin_in;

            exp_lo = {1'b0, a_in[3:0]} + {1'b0, b_in[3:0]} + cin_in;
            if (mode == 1'b0) begin
                exp_sum = {1'b0, a_in} + {1'b0, b_in} + cin_in;
                exp_hi = {1'b0, a_in[7:4]} + {1'b0, b_in[7:4]} + exp_lo[4];
            end else begin
                exp_hi = {1'b0, a_in[7:4]} + {1'b0, b_in[7:4]};
                exp_sum = {exp_hi[3:0], exp_lo[3:0]};
            end

            repeat (5) @(posedge clk);
            #1;
            if (Sum !== exp_sum[7:0] ||
                Cout0 !== exp_lo[4] ||
                Cout1 !== ((mode == 1'b0) ? exp_sum[8] : exp_hi[4])) begin
                $display("FAIL SIMD=%b A=%h B=%h Cin=%b", mode, a_in, b_in, cin_in);
                $display("Got Sum=%h Cout0=%b Cout1=%b", Sum, Cout0, Cout1);
                $display("Expected Sum=%h Cout0=%b Cout1=%b",
                         exp_sum[7:0], exp_lo[4],
                         (mode == 1'b0) ? exp_sum[8] : exp_hi[4]);
                $fatal(1);
            end
            tests = tests + 1;
            $display("PASS SIMD=%b A=%h B=%h Cin=%b -> Sum=%h Cout0=%b Cout1=%b",
                     mode, a_in, b_in, cin_in, Sum, Cout0, Cout1);
        end
    endtask

    initial begin
        $dumpfile("SIMD.vcd");
        $dumpvars(0, SIMD_tb);

        SIMD = 0; Cin = 0; A = 0; B = 0; tests = 0;

        run_test(1'b0, 8'h00, 8'h00, 1'b0);
        run_test(1'b0, 8'h12, 8'h23, 1'b0);
        run_test(1'b0, 8'hFF, 8'h00, 1'b1);
        run_test(1'b0, 8'hFF, 8'h01, 1'b0);
        run_test(1'b0, 8'h0F, 8'h01, 1'b0);
        run_test(1'b0, 8'h7F, 8'h01, 1'b0);
        run_test(1'b0, 8'hA5, 8'h5A, 1'b1);

        run_test(1'b1, 8'h00, 8'h00, 1'b0);
        run_test(1'b1, 8'hFF, 8'h00, 1'b1);
        run_test(1'b1, 8'hFF, 8'h11, 1'b0);
        run_test(1'b1, 8'h0F, 8'hF0, 1'b0);
        run_test(1'b1, 8'h88, 8'h88, 1'b0);
        run_test(1'b1, 8'hA5, 8'h5A, 1'b1);

        $display("PASS: all %0d selected SIMD cases verified.", tests);
        $finish;
    end
endmodule
