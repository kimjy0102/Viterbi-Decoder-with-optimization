module top_decoder_synthesis(
    input clk, rstn, clk_en, en_i,
    input [3-1:0] c0, c1, 
    input [128-1:0] sram_out,
    output reg en_o, 
    output reg d_o
);
    //
    reg clk_en_q, en_i_q;
    reg [128-1:0] sram_out_q;
    wire d_o_d;
    //
    reg [3-1:0] c0_q, c1_q;
    reg [3-1:0] state, next;
    reg [6-1:0] cnt_up;
    reg [3-1:0] oen;
    reg en_i_lifo;
    //reg en_i_lifo_d;
    //wire en_i_lifo;
    //assign en_i_lifo = state[0];
    wire [6-1:0] cnt_dn;
    wire en_i_min;
    reg [3-1:0] wen;
    reg [6-1:0] add_0, add_1, add_2;
    //
    reg r_tog, w_tog;
    //
    wire en_o_bm, en_o_acs, en_o_min, d_od, d_ev;
    //wire [32-1:0] small_index;
    //wire [128-1:0] sram_out;
    wire [3-1:0] BM00, BM01, BM10, BM11;
    wire [6-1:0] min_index;
    wire [64*6-1:0] min_in;
    wire [128-1:0] sram_in;
    //
    assign cnt_dn = 6'b111_111 - cnt_up;
    assign en_i_min = ((state[0] == 1'b1) && (cnt_up == 6'b111_100));
    always @(posedge clk) begin
        if (!rstn) begin
            state <= 0;
        end
        else
            state <= next;
    end
    always @(*) begin
        case (state)
        3'b000 : begin
            if (clk_en_q) begin
                next = 3'b001;
            end
            else begin
                next = next;
            end
        end
        3'b001 : begin
            if (en_o_acs) begin
                next = 3'b010;
            end
            else if (!rstn) begin
                next = 3'b000;
            end
            else begin
                next = next;
            end
        end
        3'b010 : begin
            if ((state == 2) && (cnt_up == 6'b111_111)) begin
                next = 3'b011;
            end
            else if (!rstn) begin
                next = 3'b000;
            end
            else begin
                next = next;
            end
        end
        3'b011 : begin
            if ((state == 3) && (cnt_up == 6'b111_111)) begin
                next = 3'b100;
            end
            else if (!rstn) begin
                next = 3'b000;
            end
            else begin
                next = next;
            end
        end
        3'b100 : begin
            if ((state == 4) && (cnt_up == 6'b111_111)) begin
                next = 3'b101;
            end
            else if (!rstn) begin
                next = 3'b000;
            end
            else begin
                next = next;
            end
        end
        3'b101 : begin
            if ((state == 5) && (cnt_up == 6'b111_111)) begin
                next = 3'b110;
            end
            else if (!rstn) begin
                next = 3'b000;
            end
            else begin
                next = next;
            end
        end
        3'b110 : begin
            if ((state == 6) && (cnt_up == 6'b111_111)) begin
                next = 3'b111;
            end
            else if (!rstn) begin
                next = 3'b000;
            end
            else begin
                next = next;
            end
        end
        3'b111 : begin
            if ((state == 7) && (cnt_up == 6'b111_111)) begin
                next = 3'b010;
            end
            else if (!rstn) begin
                next = 3'b000;
            end
            else begin
                next = next;
            end
        end
        endcase
    end
    // wen, address
    always @(*) begin
        case (state)
        3'b010 : begin
            wen = {2'b11, ~cnt_up[0]};
            add_0 = {0, cnt_up[5:1]};
            add_1 = 0;
            add_2 = cnt_dn;
        end
        3'b011 : begin
            wen[2] = 1'b1;
            wen[1] = 1'b1;
            wen[0] = ~cnt_up[0];
            add_0 = {1, cnt_up[5:1]};
            add_1 = cnt_dn;
            add_2 = 0;
        end
        3'b100 : begin
            wen[2] = 1;
            wen[1] = ~cnt_up[0];
            wen[0] = 1;
            add_0 = cnt_dn;
            add_1 = {0, cnt_up[5:1]};
            add_2 = 0;
        end
        3'b101 : begin
            wen[2] = 1;
            wen[1] = ~cnt_up[0];
            wen[0] = 1;
            add_0 = 0;
            add_1 = {1, cnt_up[5:1]};
            add_2 = cnt_dn;
        end
        3'b110 : begin
            wen[2] = ~cnt_up[0];
            wen[1] = 1;
            wen[0] = 1;
            add_0 = 0;
            add_1 = cnt_dn;
            add_2 = {0, cnt_up[5:1]};
        end
        3'b111 : begin
            wen[2] = ~cnt_up[0];
            wen[1] = 1;
            wen[0] = 1;
            add_0 = cnt_dn;
            add_1 = 0;
            add_2 = {1, cnt_up[5:1]};
        end
        default : begin
            wen = 3'b111;
            add_0 = 0;
            add_1 = 0;
            add_2 = 0;
        end
        endcase
    end
    // oen, en_i_lifo
    always @(posedge clk) begin
        if (state == 3'b010) begin
            oen <= 3'b011;
            en_i_lifo <= 1'b0;
        end
        else if (state == 3'b011) begin
            oen <= 3'b101; 
            en_i_lifo <= 1'b1;
        end
        else if (state == 3'b100) begin
            oen <= 3'b110;
            en_i_lifo <= 1'b0;
        end
        else if (state == 3'b101) begin
            oen <= 3'b011;
            en_i_lifo <= 1'b1;
        end
        else if (state == 3'b110) begin
            oen <= 3'b101;
            en_i_lifo <= 1'b0;
        end
        else if (state == 3'b111) begin
            oen <= 3'b110; 
            en_i_lifo <= 1'b1;
        end
        else begin
            oen <= 111;
            en_i_lifo <= en_i_lifo;
        end
    end
    // en_o
    always @(posedge clk) begin
        if (!rstn) begin
            en_o <= 0;
        end
        else begin
            if ((en_o_min == 1) && (state == 3'b010)) begin
                en_o <= 1;
            end
            else  begin
                en_o <= en_o;
            end
        end
    end
    // counter
    always @(posedge clk) begin
        if (!rstn) begin
            cnt_up <= 0;
        end 
        else begin
            if ((state != 3'b001) && (en_o_acs)) begin
                cnt_up <= cnt_up + 1;
            end
            else
                cnt_up <= cnt_up;
        end
    end
    // r_tog, w_tog
    always @(posedge clk) begin
        if (!rstn) begin
            r_tog <= 1;
        end else begin
            if (state[0] == 1'b0 && cnt_up == 6'b000_000) begin
                r_tog <= ~r_tog;
            end
            else begin
                r_tog <= r_tog;
            end
        end
    end
    always @(posedge clk) begin
        if (!rstn) begin
            w_tog <= 0;
        end else begin
            if (state[0] == 1'b1 && cnt_up == 6'b000_000) begin
                w_tog <= ~w_tog;
            end else begin
                w_tog <= w_tog;
            end
        end
    end
    wire [7-1:0] read_addr;
    wire [6-1:0] write_addr;
    wire [6-1:0] cnt_up_temp, cnt_dn_temp;
    assign cnt_up_temp = cnt_up - 1;
    assign cnt_dn_temp = cnt_dn + 1;
    assign read_addr = r_tog ? {~en_i_lifo, cnt_dn_temp} : {en_i_lifo, cnt_up_temp};
    assign write_addr = w_tog ? cnt_dn_temp : cnt_up_temp;
    BMU BMU(.clk(clk), .rstn(rstn), .en_i(en_i_q), .c0(c0_q), .c1(c1_q), .en_o_bm(en_o_bm), .BM00(BM00), .BM01(BM01), .BM10(BM10), .BM11(BM11));
    ACS_unit ACS(.clk(clk), .rstn(rstn), .en_o_bm(en_o_bm), .BM00(BM00), .BM01(BM01), .BM10(BM10), .BM11(BM11), .en_o_acs(en_o_acs), .min_in(min_in), .sram_in(sram_in));
    //ACS_unit_ver2 ACS(.clk(clk), .rstn(rstn), .en_o_bm(en_o_bm), .BM00(BM00), .BM01(BM01), .BM10(BM10), .BM11(BM11), .en_o_acs(en_o_acs), .min_in(min_in), .small_index(small_index), .sram_in(sram_in));
    Find_min MIN(.clk(clk), .rstn(rstn), .en_i_min(en_i_min), .in(min_in), .en_o_min(en_o_min), .min_index(min_index));
    //FIND_min_ver2 MIN(.clk(clk), .rstn(rstn), .en_i_min(en_i_min), .in(min_in), .en_o_min(en_o_min), .min_index(min_index));
    TBU_unit TBU(.clk(clk), .rstn(rstn), .en_o_min(en_o_min), .sram_out(sram_out_q), .min_index(min_index), .d_od(d_od), .d_ev(d_ev));
    //LIFO LIFO(.en_i_lifo(en_i_lifo), .state(state[0]), .rstn(rstn), .clk(clk), .cnt_up(cnt_up), .d_ev(d_ev), .d_od(d_od), .d_o(d_o_d));
    //LIFO_ver2 LIFO(.en_i_lifo(en_i_lifo), .r_tog(r_tog), .w_tog(w_tog), .rstn(rstn), .clk(clk), .d_ev(d_ev), .d_od(d_od), .cnt_up(cnt_up), .cnt_dn(cnt_dn), .d_o(d_o));
    LIFO_ver3 LIFO(.en_i_lifo(en_i_lifo), .r_tog(r_tog), .w_tog(w_tog), .rstn(rstn), .clk(clk), .d_ev(d_ev), .d_od(d_od), .read_addr(read_addr), .write_addr(write_addr), .d_o(d_o));
    always @(posedge clk) begin
        if (!rstn) begin
            clk_en_q <= 0;
            en_i_q <= 0;
            sram_out_q <= 0;
            c0_q <= 0;
            c1_q <= 0;
            d_o <= 0;
        end else begin
            clk_en_q <= clk_en;
            en_i_q <= en_i;
            sram_out_q <= sram_out;
            c0_q <= c0;
            c1_q <= c1;
            d_o <= d_o_d;
        end
    end
    //spsram_lp_64x128m4 UUT0 (
    //    .CK(clk), .A(add_0), .DI(sram_in), .DOUT(sram_out),
    //    .CSN(1'b0), .WEN(wen[0]), .OEN(oen[0])
    //);
    //spsram_lp_64x128m4 UUT1 (
    //    .CK(clk), .A(add_1), .DI(sram_in), .DOUT(sram_out),
    //    .CSN(1'b0), .WEN(wen[1]), .OEN(oen[1])
    //);
    //spsram_lp_64x128m4 UUT2 (
    //    .CK(clk), .A(add_2), .DI(sram_in), .DOUT(sram_out),
    //    .CSN(1'b0), .WEN(wen[2]), .OEN(oen[2])
    //);
endmodule
