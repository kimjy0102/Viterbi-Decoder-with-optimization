module TBU_unit(
    input clk, rstn, en_o_min,
    input [128-1:0] sram_out,
    input [6-1:0] min_index,
    output d_od, d_ev
);
    wire [64-1:0] tm_od, tm_ev;
    assign tm_ev = sram_out[127:64];
    assign tm_od = sram_out[63:0];
    reg [6-1:0] ps;
    wire [6-1:0] ps_d, ns ,ns2;
    assign ps_d = en_o_min ? min_index : ns2;
    always @(posedge clk) begin
        if (!rstn) begin
            ps <= 0;
        end else begin
            ps <= ps_d;
        end
    end
    assign ns = {tm_od[ps], ps[5:1]};
    assign ns2 = {tm_ev[ns], ns[5:1]};
    assign d_od = ps[0];
    assign d_ev = ns[0];

endmodule
