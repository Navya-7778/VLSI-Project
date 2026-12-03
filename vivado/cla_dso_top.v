module CLA_DSO_TOP (
    input wire clk,
    output wire [4:0] led,
    output wire [7:0] dso
);

    reg [3:0] A = 0;
    reg [3:0] B = 0;
    reg Cin = 0;

    wire [3:0] Sum;
    wire Cout;
    wire Cout_comb;

    reg [26:0] timer = 0;
    reg [2:0] test_case = 0;

    always @(posedge clk) begin
        if (timer == 27'd49_999_999) begin
            timer <= 0;

            if (test_case == 3'd7)
                test_case <= 0;
            else
                test_case <= test_case + 1'b1;

            case (test_case)
                3'd0: begin A <= 4'd3;  B <= 4'd2;  Cin <= 0; end
                3'd1: begin A <= 4'd7;  B <= 4'd8;  Cin <= 0; end
                3'd2: begin A <= 4'd15; B <= 4'd1;  Cin <= 0; end
                3'd3: begin A <= 4'd9;  B <= 4'd6;  Cin <= 1; end
                3'd4: begin A <= 4'd5;  B <= 4'd5;  Cin <= 0; end
                3'd5: begin A <= 4'd12; B <= 4'd3;  Cin <= 1; end
                3'd6: begin A <= 4'd10; B <= 4'd10; Cin <= 0; end
                3'd7: begin A <= 4'd15; B <= 4'd15; Cin <= 1; end
            endcase
        end
        else begin
            timer <= timer + 1'b1;
        end
    end

    CLA uut (
        .clk(clk),
        .A(A),
        .B(B),
        .Cin(Cin),
        .Sum(Sum),
        .Cout(Cout),
        .Cout_comb(Cout_comb)
    );

    assign led[3:0] = Sum;
    assign led[4] = Cout;

    // Pmod A outputs
    assign dso[0] = Sum[0];
    assign dso[1] = Sum[1];
    assign dso[2] = Sum[2];
    assign dso[3] = Sum[3];
    assign dso[4] = Cout;
    assign dso[5] = A[0];
    assign dso[6] = B[0];
    assign dso[7] = Cin;

endmodule
