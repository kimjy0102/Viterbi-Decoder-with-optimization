module BMU(
    input clk, rstn,
    input en_i,
    input [3-1:0] c0, c1,
    output reg en_o_bm,
    output reg [3-1:0] BM00, BM01, BM10, BM11
);
    reg [3-1:0] c0_q, c1_q;
    wire [3-1:0] c0_c1_p, c0_c1_m;
    wire [3-1:0] BM00_d, BM01_d, BM10_d, BM11_d;
    butterfly BUF0(.a(c0_q), .b(c1_q), .c(c0_c1_p), .d(c0_c1_m));
    butterfly BUF1(.a(3'b100), .b(c0_c1_p), .c(BM00_d), .d(BM11_d));
    butterfly BUF2(.a(3'b100), .b(c0_c1_m), .c(BM01_d), .d(BM10_d));
    always @(posedge clk) begin
        if (!rstn) begin
            BM00 <= 0;
            BM01 <= 0;
            BM10 <= 0;
            BM11 <= 0;
            c0_q <= 0;
            c1_q <= 0;
            en_o_bm <= 0;
        end
        else begin
            en_o_bm <= en_i;
            if (en_o_bm) begin
                BM00 <= BM00_d;
                BM01 <= BM01_d;
                BM10 <= BM10_d;
                BM11 <= BM11_d;
            end
            if (en_i) begin
                c0_q <= c0;
                c1_q <= c1;
            end
        end
    end
endmodule 

module butterfly(
    input [3-1:0] a, b,
    output [3-1:0] c, d
);
    wire [4-1:0] temp_c, temp_d;
    assign temp_c = a + b;
    assign temp_d = a - b;
    assign c = temp_c[3:1];
    assign d = temp_d[3:1];
endmodule
