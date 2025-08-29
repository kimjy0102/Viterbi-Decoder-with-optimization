module LIFO_ver3(
    input en_i_lifo, r_tog, w_tog, rstn, clk,
    input d_ev, d_od,
    input [7-1:0] read_addr, 
    input [6-1:0] write_addr,
    output reg d_o
);
    reg [128-1:0] mem;
    always @(posedge clk) begin
        if (en_i_lifo && w_tog) begin
            mem[{write_addr, 1'b0}] <= d_ev;
            mem[{write_addr, 1'b1}] <= d_od;
        end 
        else if (en_i_lifo && !w_tog) begin
            mem[{write_addr, 1'b1}] <= d_ev;
            mem[{write_addr, 1'b0}] <= d_od;
        end
        else begin
            mem <= mem;
        end
        d_o <= mem[read_addr];
    end
endmodule
