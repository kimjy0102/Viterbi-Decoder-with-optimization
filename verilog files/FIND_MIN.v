module Find_min(
    input clk, rstn, en_i_min,
    input [64*6-1:0] in,
    output reg en_o_min,
    output [6-1:0] min_index
);
    reg en_i_min_1, en_i_min_2, en_i_min_3, en_i_min_4;
    //
    wire [6-1:0] stage_1_value [16-1:0];
    wire [2-1:0] stage_1_index [16-1:0];
    wire [6-1:0] stage_2_value [4-1:0];
    wire [2-1:0] stage_2_index [4-1:0];
    wire [2-1:0] stage_3_index;
    reg [6-1:0] stage_1_value_q [16-1:0];
    reg [2-1:0] stage_1_index_q_0 [16-1:0];
    reg [2-1:0] stage_1_index_q_1 [16-1:0];
    reg [2-1:0] stage_1_index_q_2 [16-1:0];
    reg [6-1:0] stage_2_value_q [4-1:0];
    reg [2-1:0] stage_2_index_q_0 [4-1:0];
    reg [2-1:0] stage_2_index_q_1 [4-1:0];
    reg [2-1:0] stage_3_index_q;
    //
    // stage 1
    MIN_UNIT_4 S0(.in_0(in[6*1-1:6*0]), .in_1(in[6*2-1:6*1]), .in_2(in[6*3-1:6*2]), .in_3(in[6*4-1:6*3]), .output_value(stage_1_value[0]), .min_index(stage_1_index[0]));
    MIN_UNIT_4 S1(.in_0(in[6*5-1:6*4]), .in_1(in[6*6-1:6*5]), .in_2(in[6*7-1:6*6]), .in_3(in[6*8-1:6*7]), .output_value(stage_1_value[1]), .min_index(stage_1_index[1]));
    MIN_UNIT_4 S2(.in_0(in[6*9-1:6*8]), .in_1(in[6*10-1:6*9]), .in_2(in[6*11-1:6*10]), .in_3(in[6*12-1:6*11]), .output_value(stage_1_value[2]), .min_index(stage_1_index[2]));
    MIN_UNIT_4 S3(.in_0(in[6*13-1:6*12]), .in_1(in[6*14-1:6*13]), .in_2(in[6*15-1:6*14]), .in_3(in[6*16-1:6*15]), .output_value(stage_1_value[3]), .min_index(stage_1_index[3]));
    MIN_UNIT_4 S4(.in_0(in[6*17-1:6*16]), .in_1(in[6*18-1:6*17]), .in_2(in[6*19-1:6*18]), .in_3(in[6*20-1:6*19]), .output_value(stage_1_value[4]), .min_index(stage_1_index[4]));
    MIN_UNIT_4 S5(.in_0(in[6*21-1:6*20]), .in_1(in[6*22-1:6*21]), .in_2(in[6*23-1:6*22]), .in_3(in[6*24-1:6*23]), .output_value(stage_1_value[5]), .min_index(stage_1_index[5]));
    MIN_UNIT_4 S6(.in_0(in[6*25-1:6*24]), .in_1(in[6*26-1:6*25]), .in_2(in[6*27-1:6*26]), .in_3(in[6*28-1:6*27]), .output_value(stage_1_value[6]), .min_index(stage_1_index[6]));
    MIN_UNIT_4 S7(.in_0(in[6*29-1:6*28]), .in_1(in[6*30-1:6*29]), .in_2(in[6*31-1:6*30]), .in_3(in[6*32-1:6*31]), .output_value(stage_1_value[7]), .min_index(stage_1_index[7]));
    MIN_UNIT_4 S8(.in_0(in[6*33-1:6*32]), .in_1(in[6*34-1:6*33]), .in_2(in[6*35-1:6*34]), .in_3(in[6*36-1:6*35]), .output_value(stage_1_value[8]), .min_index(stage_1_index[8]));
    MIN_UNIT_4 S9(.in_0(in[6*37-1:6*36]), .in_1(in[6*38-1:6*37]), .in_2(in[6*39-1:6*38]), .in_3(in[6*40-1:6*39]), .output_value(stage_1_value[9]), .min_index(stage_1_index[9]));
    MIN_UNIT_4 S10(.in_0(in[6*41-1:6*40]), .in_1(in[6*42-1:6*41]), .in_2(in[6*43-1:6*42]), .in_3(in[6*44-1:6*43]), .output_value(stage_1_value[10]), .min_index(stage_1_index[10]));
    MIN_UNIT_4 S11(.in_0(in[6*45-1:6*44]), .in_1(in[6*46-1:6*45]), .in_2(in[6*47-1:6*46]), .in_3(in[6*48-1:6*47]), .output_value(stage_1_value[11]), .min_index(stage_1_index[11]));
    MIN_UNIT_4 S12(.in_0(in[6*49-1:6*48]), .in_1(in[6*50-1:6*49]), .in_2(in[6*51-1:6*50]), .in_3(in[6*52-1:6*51]), .output_value(stage_1_value[12]), .min_index(stage_1_index[12]));
    MIN_UNIT_4 S13(.in_0(in[6*53-1:6*52]), .in_1(in[6*54-1:6*53]), .in_2(in[6*55-1:6*54]), .in_3(in[6*56-1:6*55]), .output_value(stage_1_value[13]), .min_index(stage_1_index[13]));
    MIN_UNIT_4 S14(.in_0(in[6*57-1:6*56]), .in_1(in[6*58-1:6*57]), .in_2(in[6*59-1:6*58]), .in_3(in[6*60-1:6*59]), .output_value(stage_1_value[14]), .min_index(stage_1_index[14]));
    MIN_UNIT_4 S15(.in_0(in[6*61-1:6*60]), .in_1(in[6*62-1:6*61]), .in_2(in[6*63-1:6*62]), .in_3(in[6*64-1:6*63]), .output_value(stage_1_value[15]), .min_index(stage_1_index[15]));
    // stage 2
    MIN_UNIT_4 T0(.in_0(stage_1_value_q[0]), .in_1(stage_1_value_q[1]), .in_2(stage_1_value_q[2]), .in_3(stage_1_value_q[3]), .output_value(stage_2_value[0]), .min_index(stage_2_index[0]));
    MIN_UNIT_4 T1(.in_0(stage_1_value_q[4]), .in_1(stage_1_value_q[5]), .in_2(stage_1_value_q[6]), .in_3(stage_1_value_q[7]), .output_value(stage_2_value[1]), .min_index(stage_2_index[1]));
    MIN_UNIT_4 T2(.in_0(stage_1_value_q[8]), .in_1(stage_1_value_q[9]), .in_2(stage_1_value_q[10]), .in_3(stage_1_value_q[11]), .output_value(stage_2_value[2]), .min_index(stage_2_index[2]));
    MIN_UNIT_4 T3(.in_0(stage_1_value_q[12]), .in_1(stage_1_value_q[13]), .in_2(stage_1_value_q[14]), .in_3(stage_1_value_q[15]), .output_value(stage_2_value[3]), .min_index(stage_2_index[3]));
    // stage 3
    MIN_UNIT_4 U0(.in_0(stage_2_value_q[0]), .in_1(stage_2_value_q[1]), .in_2(stage_2_value_q[2]), .in_3(stage_2_value_q[3]), .output_value(), .min_index(stage_3_index));
    // min index
    assign min_index[5:4] = stage_3_index_q;
    assign min_index[3:2] = stage_2_index_q_1[min_index[5:4]];
    assign min_index[1:0] = stage_1_index_q_2[min_index[5:2]];
    // dffs
    always @(posedge clk) begin
        if (!rstn) begin
            stage_1_value_q[0] <= 0;
            stage_1_value_q[1] <= 0;
            stage_1_value_q[2] <= 0;
            stage_1_value_q[3] <= 0;
            stage_1_value_q[4] <= 0;
            stage_1_value_q[5] <= 0;
            stage_1_value_q[6] <= 0;
            stage_1_value_q[7] <= 0;
            stage_1_value_q[8] <= 0;
            stage_1_value_q[9] <= 0;
            stage_1_value_q[10] <= 0;
            stage_1_value_q[11] <= 0;
            stage_1_value_q[12] <= 0;
            stage_1_value_q[13] <= 0;
            stage_1_value_q[14] <= 0;
            stage_1_value_q[15] <= 0;
            stage_2_value_q[0] <= 0;
            stage_2_value_q[1] <= 0;
            stage_2_value_q[2] <= 0;
            stage_2_value_q[3] <= 0;
            stage_1_index_q_0[0] <= 0;
            stage_1_index_q_0[1] <= 0;
            stage_1_index_q_0[2] <= 0;
            stage_1_index_q_0[3] <= 0;
            stage_1_index_q_0[4] <= 0;
            stage_1_index_q_0[5] <= 0;
            stage_1_index_q_0[6] <= 0;
            stage_1_index_q_0[7] <= 0;
            stage_1_index_q_0[8] <= 0;
            stage_1_index_q_0[9] <= 0;
            stage_1_index_q_0[10] <= 0;
            stage_1_index_q_0[11] <= 0;
            stage_1_index_q_0[12] <= 0;
            stage_1_index_q_0[13] <= 0;
            stage_1_index_q_0[14] <= 0;
            stage_1_index_q_0[15] <= 0;
            stage_1_index_q_1[0] <= 0;
            stage_1_index_q_1[1] <= 0;
            stage_1_index_q_1[2] <= 0;
            stage_1_index_q_1[3] <= 0;
            stage_1_index_q_1[4] <= 0;
            stage_1_index_q_1[5] <= 0;
            stage_1_index_q_1[6] <= 0;
            stage_1_index_q_1[7] <= 0;
            stage_1_index_q_1[8] <= 0;
            stage_1_index_q_1[9] <= 0;
            stage_1_index_q_1[10] <= 0;
            stage_1_index_q_1[11] <= 0;
            stage_1_index_q_1[12] <= 0;
            stage_1_index_q_1[13] <= 0;
            stage_1_index_q_1[14] <= 0;
            stage_1_index_q_1[15] <= 0;
            stage_1_index_q_2[0] <= 0;
            stage_1_index_q_2[1] <= 0;
            stage_1_index_q_2[2] <= 0;
            stage_1_index_q_2[3] <= 0;
            stage_1_index_q_2[4] <= 0;
            stage_1_index_q_2[5] <= 0;
            stage_1_index_q_2[6] <= 0;
            stage_1_index_q_2[7] <= 0;
            stage_1_index_q_2[8] <= 0;
            stage_1_index_q_2[9] <= 0;
            stage_1_index_q_2[10] <= 0;
            stage_1_index_q_2[11] <= 0;
            stage_1_index_q_2[12] <= 0;
            stage_1_index_q_2[13] <= 0;
            stage_1_index_q_2[14] <= 0;
            stage_1_index_q_2[15] <= 0;
            stage_2_index_q_0[0] <= 0;
            stage_2_index_q_0[1] <= 0;
            stage_2_index_q_0[2] <= 0;
            stage_2_index_q_0[3] <= 0;
            stage_2_index_q_1[0] <= 0;
            stage_2_index_q_1[1] <= 0;
            stage_2_index_q_1[2] <= 0;
            stage_2_index_q_1[3] <= 0;    
            stage_3_index_q <= 0;        
            //min_index <= 0;
        end
        else begin
            if (en_i_min) begin
                stage_1_value_q[0] <= stage_1_value[0];
                stage_1_value_q[1] <= stage_1_value[1];
                stage_1_value_q[2] <= stage_1_value[2];
                stage_1_value_q[3] <= stage_1_value[3];
                stage_1_value_q[4] <= stage_1_value[4];
                stage_1_value_q[5] <= stage_1_value[5];
                stage_1_value_q[6] <= stage_1_value[6];
                stage_1_value_q[7] <= stage_1_value[7];
                stage_1_value_q[8] <= stage_1_value[8];
                stage_1_value_q[9] <= stage_1_value[9];
                stage_1_value_q[10] <= stage_1_value[10];
                stage_1_value_q[11] <= stage_1_value[11];
                stage_1_value_q[12] <= stage_1_value[12];
                stage_1_value_q[13] <= stage_1_value[13];
                stage_1_value_q[14] <= stage_1_value[14];
                stage_1_value_q[15] <= stage_1_value[15];
                stage_1_index_q_0[0] <= stage_1_index[0];
                stage_1_index_q_0[1] <= stage_1_index[1];
                stage_1_index_q_0[2] <= stage_1_index[2];
                stage_1_index_q_0[3] <= stage_1_index[3];
                stage_1_index_q_0[4] <= stage_1_index[4];
                stage_1_index_q_0[5] <= stage_1_index[5];
                stage_1_index_q_0[6] <= stage_1_index[6];
                stage_1_index_q_0[7] <= stage_1_index[7];
                stage_1_index_q_0[8] <= stage_1_index[8];
                stage_1_index_q_0[9] <= stage_1_index[9];
                stage_1_index_q_0[10] <= stage_1_index[10];
                stage_1_index_q_0[11] <= stage_1_index[11];
                stage_1_index_q_0[12] <= stage_1_index[12];
                stage_1_index_q_0[13] <= stage_1_index[13];
                stage_1_index_q_0[14] <= stage_1_index[14];
                stage_1_index_q_0[15] <= stage_1_index[15];
            end else begin
                stage_1_value_q[0] <= stage_1_value_q[0];
                stage_1_value_q[1] <= stage_1_value_q[1];
                stage_1_value_q[2] <= stage_1_value_q[2];
                stage_1_value_q[3] <= stage_1_value_q[3];
                stage_1_value_q[4] <= stage_1_value_q[4];
                stage_1_value_q[5] <= stage_1_value_q[5];
                stage_1_value_q[6] <= stage_1_value_q[6];
                stage_1_value_q[7] <= stage_1_value_q[7];
                stage_1_value_q[8] <= stage_1_value_q[8];
                stage_1_value_q[9] <= stage_1_value_q[9];
                stage_1_value_q[10] <= stage_1_value_q[10];
                stage_1_value_q[11] <= stage_1_value_q[11];
                stage_1_value_q[12] <= stage_1_value_q[12];
                stage_1_value_q[13] <= stage_1_value_q[13];
                stage_1_value_q[14] <= stage_1_value_q[14];
                stage_1_value_q[15] <= stage_1_value_q[15];
                stage_1_index_q_0[0] <= stage_1_index_q_0[0];
                stage_1_index_q_0[1] <= stage_1_index_q_0[1];
                stage_1_index_q_0[2] <= stage_1_index_q_0[2];
                stage_1_index_q_0[3] <= stage_1_index_q_0[3];
                stage_1_index_q_0[4] <= stage_1_index_q_0[4];
                stage_1_index_q_0[5] <= stage_1_index_q_0[5];
                stage_1_index_q_0[6] <= stage_1_index_q_0[6];
                stage_1_index_q_0[7] <= stage_1_index_q_0[7];
                stage_1_index_q_0[8] <= stage_1_index_q_0[8];
                stage_1_index_q_0[9] <= stage_1_index_q_0[9];
                stage_1_index_q_0[10] <= stage_1_index_q_0[10];
                stage_1_index_q_0[11] <= stage_1_index_q_0[11];
                stage_1_index_q_0[12] <= stage_1_index_q_0[12];
                stage_1_index_q_0[13] <= stage_1_index_q_0[13];
                stage_1_index_q_0[14] <= stage_1_index_q_0[14];
                stage_1_index_q_0[15] <= stage_1_index_q_0[15];
            end
            //if (en_i_min_2) begin
            stage_2_value_q[0] <= stage_2_value[0];
            stage_2_value_q[1] <= stage_2_value[1];
            stage_2_value_q[2] <= stage_2_value[2];
            stage_2_value_q[3] <= stage_2_value[3];
            stage_2_index_q_0[0] <= stage_2_index[0];
            stage_2_index_q_0[1] <= stage_2_index[1];
            stage_2_index_q_0[2] <= stage_2_index[2];
            stage_2_index_q_0[3] <= stage_2_index[3];
            stage_1_index_q_1[0] <= stage_1_index_q_0[0];
            stage_1_index_q_1[1] <= stage_1_index_q_0[1];
            stage_1_index_q_1[2] <= stage_1_index_q_0[2];
            stage_1_index_q_1[3] <= stage_1_index_q_0[3];
            stage_1_index_q_1[4] <= stage_1_index_q_0[4];
            stage_1_index_q_1[5] <= stage_1_index_q_0[5];
            stage_1_index_q_1[6] <= stage_1_index_q_0[6];
            stage_1_index_q_1[7] <= stage_1_index_q_0[7];
            stage_1_index_q_1[8] <= stage_1_index_q_0[8];
            stage_1_index_q_1[9] <= stage_1_index_q_0[9];
            stage_1_index_q_1[10] <= stage_1_index_q_0[10];
            stage_1_index_q_1[11] <= stage_1_index_q_0[11];
            stage_1_index_q_1[12] <= stage_1_index_q_0[12];
            stage_1_index_q_1[13] <= stage_1_index_q_0[13];
            stage_1_index_q_1[14] <= stage_1_index_q_0[14];
            stage_1_index_q_1[15] <= stage_1_index_q_0[15];
            //end
            //if (en_i_min_3) begin
            stage_3_index_q <= stage_3_index;
            stage_2_index_q_1[0] <= stage_2_index_q_0[0];
            stage_2_index_q_1[1] <= stage_2_index_q_0[1];
            stage_2_index_q_1[2] <= stage_2_index_q_0[2];
            stage_2_index_q_1[3] <= stage_2_index_q_0[3];
            stage_1_index_q_2[0] <= stage_1_index_q_1[0];
            stage_1_index_q_2[1] <= stage_1_index_q_1[1];
            stage_1_index_q_2[2] <= stage_1_index_q_1[2];
            stage_1_index_q_2[3] <= stage_1_index_q_1[3];
            stage_1_index_q_2[4] <= stage_1_index_q_1[4];
            stage_1_index_q_2[5] <= stage_1_index_q_1[5];
            stage_1_index_q_2[6] <= stage_1_index_q_1[6];
            stage_1_index_q_2[7] <= stage_1_index_q_1[7];
            stage_1_index_q_2[8] <= stage_1_index_q_1[8];
            stage_1_index_q_2[9] <= stage_1_index_q_1[9];
            stage_1_index_q_2[10] <= stage_1_index_q_1[10];
            stage_1_index_q_2[11] <= stage_1_index_q_1[11];
            stage_1_index_q_2[12] <= stage_1_index_q_1[12];
            stage_1_index_q_2[13] <= stage_1_index_q_1[13];
            stage_1_index_q_2[14] <= stage_1_index_q_1[14];
            stage_1_index_q_2[15] <= stage_1_index_q_1[15];                
            //ed
            //i (en_i_min_4) begin
            //min_index <= min_index_d;
            //end
        end
    end
    always @(posedge clk) begin
        if (!rstn) begin
            en_i_min_1 <= 0;
            en_i_min_2 <= 0;
            en_i_min_3 <= 0;
            en_i_min_4 <= 0;
            en_o_min <= 0;
        end
        else begin
            en_i_min_1 <= en_i_min;
            en_i_min_2 <= en_i_min_1;
            en_i_min_3 <= en_i_min_2;
            en_i_min_4 <= en_i_min_3;
            en_o_min <= en_i_min_4;
        end
    end
endmodule

module MIN_UNIT_4_p(
    input clk, rstn,
    input [6-1:0] in_0, in_1, in_2, in_3,
    output [6-1:0] output_value,
    output [2-1:0] min_index
);
    wire [6-1:0] output_up, output_down;
    wire in_up, in_down, in_second;
    reg [6-1:0] output_up_q, output_down_q;
    reg in_up_q, in_down_q;
    always @(posedge clk) begin
        if (!rstn) begin
            output_up_q <= 0;
            output_down_q <= 0;
            in_up_q <= 0;
            in_down_q <= 0;
        end
        else begin
            output_up_q <= output_up;
            output_down_q <= output_down;
            in_up_q <= in_up;
            in_down_q <= in_down;
        end
    end
    MIN_UNIT M0(.in_0(in_0), .in_1(in_1), .min_index(in_up), .output_value(output_up));
    MIN_UNIT M1(.in_0(in_2), .in_1(in_3), .min_index(in_down), .output_value(output_down));
    MIN_UNIT M2(.in_0(output_up_q), .in_1(output_down_q), .min_index(in_second), .output_value(output_value));
    MIN_INDEX M3(.in_up(in_up_q), .in_down(in_down_q), .in_second(in_second), .min_index(min_index));
endmodule
module MIN_UNIT_4(
    input [6-1:0] in_0, in_1, in_2, in_3,
    output [6-1:0] output_value,
    output [2-1:0] min_index
);
    wire [6-1:0] output_up, output_down;
    wire in_up, in_down, in_second;
    MIN_UNIT M0(.in_0(in_0), .in_1(in_1), .min_index(in_up), .output_value(output_up));
    MIN_UNIT M1(.in_0(in_2), .in_1(in_3), .min_index(in_down), .output_value(output_down));
    MIN_UNIT M2(.in_0(output_up), .in_1(output_down), .min_index(in_second), .output_value(output_value));
    MIN_INDEX M3(.in_up(in_up), .in_down(in_down), .in_second(in_second), .min_index(min_index));
endmodule
module MIN_UNIT(
    input [6-1:0] in_0, in_1,
    output min_index, 
    output [6-1:0] output_value
);
    assign min_index = (in_0[5] ^ in_1[5]) ^ (in_0[4:0] > in_1[4:0]);
    assign output_value = min_index ? in_1 : in_0;
endmodule

module MIN_INDEX(
    input in_up, in_down, in_second,
    output [2-1:0] min_index
);
    assign min_index = {in_second, (in_second ? in_down : in_up)};
endmodule