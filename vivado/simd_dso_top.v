module SIMD_DSO_TOP (
    input wire clk,
    output wire [9:0] led,
    output wire [7:0] pmod
);

    reg [7:0] A = 8'd15;
    reg [7:0] B = 8'd1;
    reg Cin = 0;
    reg SIMD_mode = 0;

    wire [7:0] Sum;
    wire Cout0, Cout1;

    reg [26:0] timer = 0;
    reg [3:0] test_case = 1;

    // Change inputs once every second (100 MHz clock)
    always @(posedge clk) begin
        if (timer == 27'd99_999_999) begin
            timer <= 0;

            if (test_case == 4'd9)
                test_case <= 0;
            else
                test_case <= test_case + 1'b1;

            case (test_case)
                4'd0: begin A <= 8'd15;  B <= 8'd1;   Cin <= 0; SIMD_mode <= 0; end
                4'd1: begin A <= 8'd25;  B <= 8'd10;  Cin <= 0; SIMD_mode <= 0; end
                4'd2: begin A <= 8'd100; B <= 8'd50;  Cin <= 0; SIMD_mode <= 0; end
                4'd3: begin A <= 8'd255; B <= 8'd1;   Cin <= 0; SIMD_mode <= 0; end
                4'd4: begin A <= 8'd15;  B <= 8'd15;  Cin <= 1; SIMD_mode <= 0; end
                4'd5: begin A <= 8'h12;  B <= 8'h34;  Cin <= 0; SIMD_mode <= 1; end
                4'd6: begin A <= 8'hFF;  B <= 8'h01;  Cin <= 0; SIMD_mode <= 1; end
                4'd7: begin A <= 8'h89;  B <= 8'h76;  Cin <= 1; SIMD_mode <= 1; end
                4'd8: begin A <= 8'h55;  B <= 8'hAA;  Cin <= 0; SIMD_mode <= 1; end
                4'd9: begin A <= 8'hFF;  B <= 8'hFF;  Cin <= 1; SIMD_mode <= 1; end
                default: begin A <= 0; B <= 0; Cin <= 0; SIMD_mode <= 0; end
            endcase
        end
        else begin
            timer <= timer + 1'b1;
        end
    end

    SIMD uut (
        .clk(clk),
        .SIMD(SIMD_mode),
        .Cin(Cin),
        .A(A),
        .B(B),
        .Sum(Sum),
        .Cout0(Cout0),
        .Cout1(Cout1)
    );

    // LEDs
    assign led[7:0] = Sum;
    assign led[8]   = Cout0;
    assign led[9]   = Cout1;

    // All 8 data signal pins of one Pmod connector
    assign pmod[7:0] = Sum;

endmodule
