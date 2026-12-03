module CLA(
    input clk,
    input Cin,
    input [3:0] A,
    input [3:0] B,
    output reg [3:0] Sum,
    output reg Cout,
    output wire Cout_comb
);

    wire [3:0] P;
    wire [3:0] G;
    wire [4:0] C;
    wire [3:0] Sum_wire;

    assign P = A ^ B;
    assign G = A & B;

    assign C[0] = Cin;

    assign C[1] = G[0] | (P[0] & Cin);

    assign C[2] = G[1] |
                  (P[1] & G[0]) |
                  (P[1] & P[0] & Cin);

    assign C[3] = G[2] |
                  (P[2] & G[1]) |
                  (P[2] & P[1] & G[0]) |
                  (P[2] & P[1] & P[0] & Cin);

    assign C[4] = G[3] |
                       (P[3] & G[2]) |
                       (P[3] & P[2] & G[1]) |
                       (P[3] & P[2] & P[1] & G[0]) |
                       (P[3] & P[2] & P[1] & P[0] & Cin);

    assign Cout_comb = C[4];
    assign Sum_wire = P ^ C[3:0];

    always @(posedge clk) begin
        Sum  <= Sum_wire;
        Cout <= Cout_comb;
    end

endmodule
