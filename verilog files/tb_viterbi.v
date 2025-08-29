`timescale 1ns / 1ps
module sti_vitdec;
    reg clk, rst_n, clk_en;
    reg en_i;

    reg [2:0] c [0:20480-1];
    reg [2:0] c0, c1;
    reg r0;
    reg r [0:10240-1];

    integer err;
    wire d_o;
    wire en_o;

    initial begin
        clk <= 1;
        rst_n <= 0;
        clk_en <= 1;
        en_i <= 0;
        #5
        rst_n <= 1;
        #10;
        en_i <= 1;
    end

    always #5 clk <= ~clk;

    top_decoder TEST(.clk(clk), .rstn(rst_n), .clk_en(clk_en), .en_i(en_i), .c0(c0), .c1(c1), .en_o(en_o), .d_o(d_o));

    initial begin
        $readmemh("stream_input.txt", c);
        $readmemb("stream_result.txt", r);
    end
    
    integer i, j;

    initial begin
        #20;
        for(i = 0; i < 10240; i = i + 1) begin
            c0 <= c[i*2];
            c1 <= c[i*2+1];
            #10;
        end
    end

    initial begin
        err = 0;
        #3900;
        for(j = 0; j < 10240; j = j + 1) begin
            r0 <= r[j];
            if (d_o != r0) begin
                err = err + 1;
            end 
            #10;
        end
        #100;
        $finish;
    end

endmodule
