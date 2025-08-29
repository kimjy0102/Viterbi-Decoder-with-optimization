module PM_unit(
    input [6-1:0] PM1, PM2,
    input [3-1:0] BM1, BM2,
    output [6-1:0] PM_out_0, PM_out_1,
    output TM_out_0, TM_out_1
);
    wire [6-1:0] temp0;
    wire [6-1:0] temp1;
    wire [6-1:0] temp2;
    wire [6-1:0] temp3;
    assign temp0 = PM1 + BM1;  
    assign temp1 = PM2 + BM2;
    assign temp2 = PM1 + BM2;
    assign temp3 = PM2 + BM1;
    assign TM_out_0 = (temp0[5] ^ temp1[5]) ^ (temp0[4:0] > temp1[4:0]);//compare0;
    assign TM_out_1 = (temp2[5] ^ temp3[5]) ^ (temp2[4:0] > temp3[4:0]);//compare1;
    assign PM_out_0 = TM_out_0 ? temp1 : temp0;
    assign PM_out_1 = TM_out_1 ? temp3 : temp2;
endmodule