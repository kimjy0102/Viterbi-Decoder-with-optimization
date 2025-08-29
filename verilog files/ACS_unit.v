module ACS_unit(
    input clk, rstn, en_o_bm,
    input [3-1:0] BM00, BM01, BM10, BM11,
    output reg en_o_acs,
    output [64*6-1:0] min_in,
    output [128-1:0] sram_in
);
    reg en_o_acs_d;//, en_o_acs_d_0;
    reg [64*6-1:0] pm_a;
    reg [64-1:0] tm_a, tm_r;// tm_d;
    wire [64*6-1:0] acs_out_pm;
    wire [64-1:0] acs_out_tm;
    
    PM_unit P0(.PM1(pm_a[6*1-1:6*0]), .PM2(pm_a[6*33-1:6*32]), .BM1(BM00), .BM2(BM11), .PM_out_0(acs_out_pm[6*1-1:6*0]), .PM_out_1(acs_out_pm[6*2-1:6*1]), .TM_out_0(acs_out_tm[0]), .TM_out_1(acs_out_tm[1]));
    PM_unit P1(.PM1(pm_a[6*2-1:6*1]), .PM2(pm_a[6*34-1:6*33]), .BM1(BM10), .BM2(BM01), .PM_out_0(acs_out_pm[6*3-1:6*2]), .PM_out_1(acs_out_pm[6*4-1:6*3]), .TM_out_0(acs_out_tm[2]), .TM_out_1(acs_out_tm[3]));
    PM_unit P2(.PM1(pm_a[6*3-1:6*2]), .PM2(pm_a[6*35-1:6*34]), .BM1(BM11), .BM2(BM00), .PM_out_0(acs_out_pm[6*5-1:6*4]), .PM_out_1(acs_out_pm[6*6-1:6*5]), .TM_out_0(acs_out_tm[4]), .TM_out_1(acs_out_tm[5]));
    PM_unit P3(.PM1(pm_a[6*4-1:6*3]), .PM2(pm_a[6*36-1:6*35]), .BM1(BM01), .BM2(BM10), .PM_out_0(acs_out_pm[6*7-1:6*6]), .PM_out_1(acs_out_pm[6*8-1:6*7]), .TM_out_0(acs_out_tm[6]), .TM_out_1(acs_out_tm[7]));
    PM_unit P4(.PM1(pm_a[6*5-1:6*4]), .PM2(pm_a[6*37-1:6*36]), .BM1(BM11), .BM2(BM00), .PM_out_0(acs_out_pm[6*9-1:6*8]), .PM_out_1(acs_out_pm[6*10-1:6*9]), .TM_out_0(acs_out_tm[8]), .TM_out_1(acs_out_tm[9]));
    PM_unit P5(.PM1(pm_a[6*6-1:6*5]), .PM2(pm_a[6*38-1:6*37]), .BM1(BM01), .BM2(BM10), .PM_out_0(acs_out_pm[6*11-1:6*10]), .PM_out_1(acs_out_pm[6*12-1:6*11]), .TM_out_0(acs_out_tm[10]), .TM_out_1(acs_out_tm[11]));
    PM_unit P6(.PM1(pm_a[6*7-1:6*6]), .PM2(pm_a[6*39-1:6*38]), .BM1(BM00), .BM2(BM11), .PM_out_0(acs_out_pm[6*13-1:6*12]), .PM_out_1(acs_out_pm[6*14-1:6*13]), .TM_out_0(acs_out_tm[12]), .TM_out_1(acs_out_tm[13]));
    PM_unit P7(.PM1(pm_a[6*8-1:6*7]), .PM2(pm_a[6*40-1:6*39]), .BM1(BM10), .BM2(BM01), .PM_out_0(acs_out_pm[6*15-1:6*14]), .PM_out_1(acs_out_pm[6*16-1:6*15]), .TM_out_0(acs_out_tm[14]), .TM_out_1(acs_out_tm[15]));
    PM_unit P8(.PM1(pm_a[6*9-1:6*8]), .PM2(pm_a[6*41-1:6*40]), .BM1(BM00), .BM2(BM11), .PM_out_0(acs_out_pm[6*17-1:6*16]), .PM_out_1(acs_out_pm[6*18-1:6*17]), .TM_out_0(acs_out_tm[16]), .TM_out_1(acs_out_tm[17]));
    PM_unit P9(.PM1(pm_a[6*10-1:6*9]), .PM2(pm_a[6*42-1:6*41]), .BM1(BM10), .BM2(BM01), .PM_out_0(acs_out_pm[6*19-1:6*18]), .PM_out_1(acs_out_pm[6*20-1:6*19]), .TM_out_0(acs_out_tm[18]), .TM_out_1(acs_out_tm[19]));
    PM_unit P10(.PM1(pm_a[6*11-1:6*10]), .PM2(pm_a[6*43-1:6*42]), .BM1(BM11), .BM2(BM00), .PM_out_0(acs_out_pm[6*21-1:6*20]), .PM_out_1(acs_out_pm[6*22-1:6*21]), .TM_out_0(acs_out_tm[20]), .TM_out_1(acs_out_tm[21]));
    PM_unit P11(.PM1(pm_a[6*12-1:6*11]), .PM2(pm_a[6*44-1:6*43]), .BM1(BM01), .BM2(BM10), .PM_out_0(acs_out_pm[6*23-1:6*22]), .PM_out_1(acs_out_pm[6*24-1:6*23]), .TM_out_0(acs_out_tm[22]), .TM_out_1(acs_out_tm[23]));
    PM_unit P12(.PM1(pm_a[6*13-1:6*12]), .PM2(pm_a[6*45-1:6*44]), .BM1(BM11), .BM2(BM00), .PM_out_0(acs_out_pm[6*25-1:6*24]), .PM_out_1(acs_out_pm[6*26-1:6*25]), .TM_out_0(acs_out_tm[24]), .TM_out_1(acs_out_tm[25]));
    PM_unit P13(.PM1(pm_a[6*14-1:6*13]), .PM2(pm_a[6*46-1:6*45]), .BM1(BM01), .BM2(BM10), .PM_out_0(acs_out_pm[6*27-1:6*26]), .PM_out_1(acs_out_pm[6*28-1:6*27]), .TM_out_0(acs_out_tm[26]), .TM_out_1(acs_out_tm[27]));
    PM_unit P14(.PM1(pm_a[6*15-1:6*14]), .PM2(pm_a[6*47-1:6*46]), .BM1(BM00), .BM2(BM11), .PM_out_0(acs_out_pm[6*29-1:6*28]), .PM_out_1(acs_out_pm[6*30-1:6*29]), .TM_out_0(acs_out_tm[28]), .TM_out_1(acs_out_tm[29]));
    PM_unit P15(.PM1(pm_a[6*16-1:6*15]), .PM2(pm_a[6*48-1:6*47]), .BM1(BM10), .BM2(BM01), .PM_out_0(acs_out_pm[6*31-1:6*30]), .PM_out_1(acs_out_pm[6*32-1:6*31]), .TM_out_0(acs_out_tm[30]), .TM_out_1(acs_out_tm[31]));
    PM_unit P16(.PM1(pm_a[6*17-1:6*16]), .PM2(pm_a[6*49-1:6*48]), .BM1(BM01), .BM2(BM10), .PM_out_0(acs_out_pm[6*33-1:6*32]), .PM_out_1(acs_out_pm[6*34-1:6*33]), .TM_out_0(acs_out_tm[32]), .TM_out_1(acs_out_tm[33]));
    PM_unit P17(.PM1(pm_a[6*18-1:6*17]), .PM2(pm_a[6*50-1:6*49]), .BM1(BM11), .BM2(BM00), .PM_out_0(acs_out_pm[6*35-1:6*34]), .PM_out_1(acs_out_pm[6*36-1:6*35]), .TM_out_0(acs_out_tm[34]), .TM_out_1(acs_out_tm[35]));
    PM_unit P18(.PM1(pm_a[6*19-1:6*18]), .PM2(pm_a[6*51-1:6*50]), .BM1(BM10), .BM2(BM01), .PM_out_0(acs_out_pm[6*37-1:6*36]), .PM_out_1(acs_out_pm[6*38-1:6*37]), .TM_out_0(acs_out_tm[36]), .TM_out_1(acs_out_tm[37]));
    PM_unit P19(.PM1(pm_a[6*20-1:6*19]), .PM2(pm_a[6*52-1:6*51]), .BM1(BM00), .BM2(BM11), .PM_out_0(acs_out_pm[6*39-1:6*38]), .PM_out_1(acs_out_pm[6*40-1:6*39]), .TM_out_0(acs_out_tm[38]), .TM_out_1(acs_out_tm[39]));
    PM_unit P20(.PM1(pm_a[6*21-1:6*20]), .PM2(pm_a[6*53-1:6*52]), .BM1(BM10), .BM2(BM01), .PM_out_0(acs_out_pm[6*41-1:6*40]), .PM_out_1(acs_out_pm[6*42-1:6*41]), .TM_out_0(acs_out_tm[40]), .TM_out_1(acs_out_tm[41]));
    PM_unit P21(.PM1(pm_a[6*22-1:6*21]), .PM2(pm_a[6*54-1:6*53]), .BM1(BM00), .BM2(BM11), .PM_out_0(acs_out_pm[6*43-1:6*42]), .PM_out_1(acs_out_pm[6*44-1:6*43]), .TM_out_0(acs_out_tm[42]), .TM_out_1(acs_out_tm[43]));
    PM_unit P22(.PM1(pm_a[6*23-1:6*22]), .PM2(pm_a[6*55-1:6*54]), .BM1(BM01), .BM2(BM10), .PM_out_0(acs_out_pm[6*45-1:6*44]), .PM_out_1(acs_out_pm[6*46-1:6*45]), .TM_out_0(acs_out_tm[44]), .TM_out_1(acs_out_tm[45]));
    PM_unit P23(.PM1(pm_a[6*24-1:6*23]), .PM2(pm_a[6*56-1:6*55]), .BM1(BM11), .BM2(BM00), .PM_out_0(acs_out_pm[6*47-1:6*46]), .PM_out_1(acs_out_pm[6*48-1:6*47]), .TM_out_0(acs_out_tm[46]), .TM_out_1(acs_out_tm[47]));
    PM_unit P24(.PM1(pm_a[6*25-1:6*24]), .PM2(pm_a[6*57-1:6*56]), .BM1(BM01), .BM2(BM10), .PM_out_0(acs_out_pm[6*49-1:6*48]), .PM_out_1(acs_out_pm[6*50-1:6*49]), .TM_out_0(acs_out_tm[48]), .TM_out_1(acs_out_tm[49]));
    PM_unit P25(.PM1(pm_a[6*26-1:6*25]), .PM2(pm_a[6*58-1:6*57]), .BM1(BM11), .BM2(BM00), .PM_out_0(acs_out_pm[6*51-1:6*50]), .PM_out_1(acs_out_pm[6*52-1:6*51]), .TM_out_0(acs_out_tm[50]), .TM_out_1(acs_out_tm[51]));
    PM_unit P26(.PM1(pm_a[6*27-1:6*26]), .PM2(pm_a[6*59-1:6*58]), .BM1(BM10), .BM2(BM01), .PM_out_0(acs_out_pm[6*53-1:6*52]), .PM_out_1(acs_out_pm[6*54-1:6*53]), .TM_out_0(acs_out_tm[52]), .TM_out_1(acs_out_tm[53]));
    PM_unit P27(.PM1(pm_a[6*28-1:6*27]), .PM2(pm_a[6*60-1:6*59]), .BM1(BM00), .BM2(BM11), .PM_out_0(acs_out_pm[6*55-1:6*54]), .PM_out_1(acs_out_pm[6*56-1:6*55]), .TM_out_0(acs_out_tm[54]), .TM_out_1(acs_out_tm[55]));
    PM_unit P28(.PM1(pm_a[6*29-1:6*28]), .PM2(pm_a[6*61-1:6*60]), .BM1(BM10), .BM2(BM01), .PM_out_0(acs_out_pm[6*57-1:6*56]), .PM_out_1(acs_out_pm[6*58-1:6*57]), .TM_out_0(acs_out_tm[56]), .TM_out_1(acs_out_tm[57]));
    PM_unit P29(.PM1(pm_a[6*30-1:6*29]), .PM2(pm_a[6*62-1:6*61]), .BM1(BM00), .BM2(BM11), .PM_out_0(acs_out_pm[6*59-1:6*58]), .PM_out_1(acs_out_pm[6*60-1:6*59]), .TM_out_0(acs_out_tm[58]), .TM_out_1(acs_out_tm[59]));
    PM_unit P30(.PM1(pm_a[6*31-1:6*30]), .PM2(pm_a[6*63-1:6*62]), .BM1(BM01), .BM2(BM10), .PM_out_0(acs_out_pm[6*61-1:6*60]), .PM_out_1(acs_out_pm[6*62-1:6*61]), .TM_out_0(acs_out_tm[60]), .TM_out_1(acs_out_tm[61]));
    PM_unit P31(.PM1(pm_a[6*32-1:6*31]), .PM2(pm_a[6*64-1:6*63]), .BM1(BM11), .BM2(BM00), .PM_out_0(acs_out_pm[6*63-1:6*62]), .PM_out_1(acs_out_pm[6*64-1:6*63]), .TM_out_0(acs_out_tm[62]), .TM_out_1(acs_out_tm[63]));

    always @(posedge clk) begin
        if (!rstn) begin
            pm_a <= 0;
            tm_a <= 0;
            tm_r <= 0;
            //tm_d <= 0;
            en_o_acs_d <= 0;
            //en_o_acs_d_0 <= 0;
            en_o_acs <= 0;
        end else begin
            pm_a <= acs_out_pm;
            //tm_d <= acs_out_tm;
            tm_a <= acs_out_tm;
            tm_r <= tm_a;
            //en_o_acs_d_0 <= en_o_bm;
            en_o_acs_d <= en_o_bm;
            en_o_acs <= en_o_acs_d;
        end
    end
    assign min_in = pm_a;
    assign sram_in = {tm_r, tm_a};
endmodule