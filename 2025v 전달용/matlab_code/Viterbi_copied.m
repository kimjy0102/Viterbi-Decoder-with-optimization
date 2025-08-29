clear all;
% VITERBI code for test with verilog -> delete randomness
global acs_violation_count;
global findmin_violation_count;
acs_violation_count = 0;
findmin_violation_count = 0;

Max_SNR = 2;
for SNR = 2:Max_SNR
SNR
N=1024*10^(SNR-1); % for fast result, 10^(SNR-1)

tblen = N;
rng();
msg(1:N-6) = randi([0,1],N-6,1); % original massage
msg(N-5:N) = 0; %tail bits

stream_msg = fopen(sprintf('stream_msg.txt',SNR), 'w'); % original msg
for j = 1:N
    temp_msg =msg(j);
    fprintf(stream_msg, '%2x\n', temp_msg);
end

trell = poly2trellis(7, [171, 133]); % generator
% 트렐리스 제네레이터의 state는 역순이다. (1-> 01 => 10)
% 따라서 trell.outputs의 순서를 그대로 복사하면 에러가 많이 생긴다. 10과 01(2, 1)을 바꿔야 된다.
% 해당 파일의 PM은 순서가 제대로 쓰여 있으므로 이를 복사하여 verilog에 붙여쓰면 된다.
enc_msg = convenc(msg, trell);
enc_msg = enc_msg *2 -1; % if 0 -> -1 , 1 -> 1

tx = awgn(enc_msg, SNR, 'measured'); % add white gaussian noise 
% tx's are all real numbers by AWGN

for j =1:1:2*N
    if(tx(j) > 1)
        tx(j) = 1;
    elseif(tx(j) < -1)
        tx(j) = -1;
    end
end
    

%==============make a test vector file==============%

stream_input = fopen(sprintf('stream_input.txt',SNR), 'w');
quant_tx = round(tx*power(2,1))/power(2,1);     % quant_tx = -1 : 0.5 : 1 -> make real number as 0.0 one digit under fixed point 
int_quant_tx = quant_tx*power(2,1); % 3bit -> make real number as integer 
for j = 1:2*N
    temp_tx = int_quant_tx(j);
     if(temp_tx < 0)
         temp_tx = temp_tx + power(2,3);
     end
    fprintf(stream_input, '%2x\n', temp_tx);
end
%==============make a test vector file as binary with 2 input at same time
% 목표: c0와 c1에 해당하는 3비트 바이너리 값을 한 줄에 이어붙인 형식의
%      'verilog_input.txt' 파일을 생성합니다. (예: 001110)
verilog_input_file = fopen(sprintf('verilog_input.txt', SNR), 'w');
quant_tx2 = round(tx*power(2,1))/power(2,1);
int_quant_tx2 = quant_tx2*power(2,1);
for j = 1:2:2*N
    % 4. 현재 쌍의 c0와 c1 정수 값을 가져옵니다.
    c0_int = int_quant_tx2(j);
    c1_int = int_quant_tx2(j+1);

    % 5. 음수 값을 3비트 2의 보수(Two's complement) 형식의 양수로 변환합니다.
    %    (예: -1 -> 7, -2 -> 6)
    if (c0_int < 0)
        c0_int = c0_int + 8; % 2^3
    end
    if (c1_int < 0)
        c1_int = c1_int + 8; % 2^3
    end

    % 6. MATLAB의 내장 함수 dec2bin을 사용하여 각 정수 값을
    %    3비트 길이의 이진수 문자열로 변환합니다. (예: 2 -> "010")
    c0_bin_str = dec2bin(c0_int, 3);
    c1_bin_str = dec2bin(c1_int, 3);

    % 7. 두 개의 3비트 문자열을 이어붙여 6비트 문자열로 만든 후,
    %    파일에 한 줄씩 씁니다.
    fprintf(verilog_input_file, '%s%s\n', c0_bin_str, c1_bin_str);
end
fclose(verilog_input_file);
% 000 -> 0 -> 0
% 001 -> 1 -> 0.5
% 010 -> 2 -> 1
% 011 -> 3(x)
% 100 -> -4 (x)
% 101 -> -3 (x)
% 110 -> -2 -> -1
% 111 -> -1 -> -0.5 
%====================================================

fprintf('1st\n');

%================BM UNIT=============================
BM = zeros(4,N);

n = 1;
for j = 1:2:2*N   % BM 계산, in verilog, (3,2) fixed point
    BM(1,floor(j/2)+1) =(quant_tx(j) + quant_tx(j+1) + 2)* 2; % distance to -1 -1 : 00
    BM(2,floor(j/2)+1) =(quant_tx(j) - quant_tx(j+1) + 2) * 2; % distance to -1 1  : 01
    BM(3,floor(j/2)+1) =(-quant_tx(j) + quant_tx(j+1) + 2) * 2;% distance to  1-1  : 10
    BM(4,floor(j/2)+1) =(-quant_tx(j) - quant_tx(j+1) + 2) * 2;% distance to  1 1  : 11
end

%====================================================

%====================ACS UNIT========================
PM = zeros(64,N+1);
PM_index = zeros(64,N+1);

for j = 2:1:N+1
    [PM(1, j),  PM_index(1, j)]  = PM_UNIT(BM(1, j-1), BM(4, j-1), PM(1, j-1), PM(33, j-1)); 
    [PM(2, j),  PM_index(2, j)]  = PM_UNIT(BM(4, j-1), BM(1, j-1), PM(1, j-1), PM(33, j-1));
    [PM(3, j),  PM_index(3, j)]  = PM_UNIT(BM(3, j-1), BM(2, j-1), PM(2, j-1), PM(34, j-1));
    [PM(4, j),  PM_index(4, j)]  = PM_UNIT(BM(2, j-1), BM(3, j-1), PM(2, j-1), PM(34, j-1));
    [PM(5, j),  PM_index(5, j)]  = PM_UNIT(BM(4, j-1), BM(1, j-1), PM(3, j-1), PM(35, j-1));
    [PM(6, j),  PM_index(6, j)]  = PM_UNIT(BM(1, j-1), BM(4, j-1), PM(3, j-1), PM(35, j-1));
    [PM(7, j),  PM_index(7, j)]  = PM_UNIT(BM(2, j-1), BM(3, j-1), PM(4, j-1), PM(36, j-1));
    [PM(8, j),  PM_index(8, j)]  = PM_UNIT(BM(3, j-1), BM(2, j-1), PM(4, j-1), PM(36, j-1));
    [PM(9, j),  PM_index(9, j)]  = PM_UNIT(BM(4, j-1), BM(1, j-1), PM(5, j-1), PM(37, j-1));
    [PM(10, j), PM_index(10, j)] = PM_UNIT(BM(1, j-1), BM(4, j-1), PM(5, j-1), PM(37, j-1));
    [PM(11, j), PM_index(11, j)] = PM_UNIT(BM(2, j-1), BM(3, j-1), PM(6, j-1), PM(38, j-1));
    [PM(12, j), PM_index(12, j)] = PM_UNIT(BM(3, j-1), BM(2, j-1), PM(6, j-1), PM(38, j-1));
    [PM(13, j), PM_index(13, j)] = PM_UNIT(BM(1, j-1), BM(4, j-1), PM(7, j-1), PM(39, j-1));
    [PM(14, j), PM_index(14, j)] = PM_UNIT(BM(4, j-1), BM(1, j-1), PM(7, j-1), PM(39, j-1));
    [PM(15, j), PM_index(15, j)] = PM_UNIT(BM(3, j-1), BM(2, j-1), PM(8, j-1), PM(40, j-1));
    [PM(16, j), PM_index(16, j)] = PM_UNIT(BM(2, j-1), BM(3, j-1), PM(8, j-1), PM(40, j-1));
    [PM(17, j), PM_index(17, j)] = PM_UNIT(BM(1, j-1), BM(4, j-1), PM(9, j-1), PM(41, j-1));
    [PM(18, j), PM_index(18, j)] = PM_UNIT(BM(4, j-1), BM(1, j-1), PM(9, j-1), PM(41, j-1));
    [PM(19, j), PM_index(19, j)] = PM_UNIT(BM(3, j-1), BM(2, j-1), PM(10, j-1), PM(42, j-1));
    [PM(20, j), PM_index(20, j)] = PM_UNIT(BM(2, j-1), BM(3, j-1), PM(10, j-1), PM(42, j-1));
    [PM(21, j), PM_index(21, j)] = PM_UNIT(BM(4, j-1), BM(1, j-1), PM(11, j-1), PM(43, j-1));
    [PM(22, j), PM_index(22, j)] = PM_UNIT(BM(1, j-1), BM(4, j-1), PM(11, j-1), PM(43, j-1));
    [PM(23, j), PM_index(23, j)] = PM_UNIT(BM(2, j-1), BM(3, j-1), PM(12, j-1), PM(44, j-1));
    [PM(24, j), PM_index(24, j)] = PM_UNIT(BM(3, j-1), BM(2, j-1), PM(12, j-1), PM(44, j-1));
    [PM(25, j), PM_index(25, j)] = PM_UNIT(BM(4, j-1), BM(1, j-1), PM(13, j-1), PM(45, j-1));
    [PM(26, j), PM_index(26, j)] = PM_UNIT(BM(1, j-1), BM(4, j-1), PM(13, j-1), PM(45, j-1));
    [PM(27, j), PM_index(27, j)] = PM_UNIT(BM(2, j-1), BM(3, j-1), PM(14, j-1), PM(46, j-1));
    [PM(28, j), PM_index(28, j)] = PM_UNIT(BM(3, j-1), BM(2, j-1), PM(14, j-1), PM(46, j-1));
    [PM(29, j), PM_index(29, j)] = PM_UNIT(BM(1, j-1), BM(4, j-1), PM(15, j-1), PM(47, j-1));
    [PM(30, j), PM_index(30, j)] = PM_UNIT(BM(4, j-1), BM(1, j-1), PM(15, j-1), PM(47, j-1));
    [PM(31, j), PM_index(31, j)] = PM_UNIT(BM(3, j-1), BM(2, j-1), PM(16, j-1), PM(48, j-1));
    [PM(32, j), PM_index(32, j)] = PM_UNIT(BM(2, j-1), BM(3, j-1), PM(16, j-1), PM(48, j-1));
    [PM(33, j), PM_index(33, j)] = PM_UNIT(BM(2, j-1), BM(3, j-1), PM(17, j-1), PM(49, j-1));
    [PM(34, j), PM_index(34, j)] = PM_UNIT(BM(3, j-1), BM(2, j-1), PM(17, j-1), PM(49, j-1));
    [PM(35, j), PM_index(35, j)] = PM_UNIT(BM(4, j-1), BM(1, j-1), PM(18, j-1), PM(50, j-1));
    [PM(36, j), PM_index(36, j)] = PM_UNIT(BM(1, j-1), BM(4, j-1), PM(18, j-1), PM(50, j-1));
    [PM(37, j), PM_index(37, j)] = PM_UNIT(BM(3, j-1), BM(2, j-1), PM(19, j-1), PM(51, j-1));
    [PM(38, j), PM_index(38, j)] = PM_UNIT(BM(2, j-1), BM(3, j-1), PM(19, j-1), PM(51, j-1));
    [PM(39, j), PM_index(39, j)] = PM_UNIT(BM(1, j-1), BM(4, j-1), PM(20, j-1), PM(52, j-1));
    [PM(40, j), PM_index(40, j)] = PM_UNIT(BM(4, j-1), BM(1, j-1), PM(20, j-1), PM(52, j-1));
    [PM(41, j), PM_index(41, j)] = PM_UNIT(BM(3, j-1), BM(2, j-1), PM(21, j-1), PM(53, j-1));
    [PM(42, j), PM_index(42, j)] = PM_UNIT(BM(2, j-1), BM(3, j-1), PM(21, j-1), PM(53, j-1));
    [PM(43, j), PM_index(43, j)] = PM_UNIT(BM(1, j-1), BM(4, j-1), PM(22, j-1), PM(54, j-1));
    [PM(44, j), PM_index(44, j)] = PM_UNIT(BM(4, j-1), BM(1, j-1), PM(22, j-1), PM(54, j-1));
    [PM(45, j), PM_index(45, j)] = PM_UNIT(BM(2, j-1), BM(3, j-1), PM(23, j-1), PM(55, j-1));
    [PM(46, j), PM_index(46, j)] = PM_UNIT(BM(3, j-1), BM(2, j-1), PM(23, j-1), PM(55, j-1));
    [PM(47, j), PM_index(47, j)] = PM_UNIT(BM(4, j-1), BM(1, j-1), PM(24, j-1), PM(56, j-1));
    [PM(48, j), PM_index(48, j)] = PM_UNIT(BM(1, j-1), BM(4, j-1), PM(24, j-1), PM(56, j-1));
    [PM(49, j), PM_index(49, j)] = PM_UNIT(BM(2, j-1), BM(3, j-1), PM(25, j-1), PM(57, j-1));
    [PM(50, j), PM_index(50, j)] = PM_UNIT(BM(3, j-1), BM(2, j-1), PM(25, j-1), PM(57, j-1));
    [PM(51, j), PM_index(51, j)] = PM_UNIT(BM(4, j-1), BM(1, j-1), PM(26, j-1), PM(58, j-1));
    [PM(52, j), PM_index(52, j)] = PM_UNIT(BM(1, j-1), BM(4, j-1), PM(26, j-1), PM(58, j-1));
    [PM(53, j), PM_index(53, j)] = PM_UNIT(BM(3, j-1), BM(2, j-1), PM(27, j-1), PM(59, j-1));
    [PM(54, j), PM_index(54, j)] = PM_UNIT(BM(2, j-1), BM(3, j-1), PM(27, j-1), PM(59, j-1));
    [PM(55, j), PM_index(55, j)] = PM_UNIT(BM(1, j-1), BM(4, j-1), PM(28, j-1), PM(60, j-1));
    [PM(56, j), PM_index(56, j)] = PM_UNIT(BM(4, j-1), BM(1, j-1), PM(28, j-1), PM(60, j-1));
    [PM(57, j), PM_index(57, j)] = PM_UNIT(BM(3, j-1), BM(2, j-1), PM(29, j-1), PM(61, j-1));
    [PM(58, j), PM_index(58, j)] = PM_UNIT(BM(2, j-1), BM(3, j-1), PM(29, j-1), PM(61, j-1));
    [PM(59, j), PM_index(59, j)] = PM_UNIT(BM(1, j-1), BM(4, j-1), PM(30, j-1), PM(62, j-1));
    [PM(60, j), PM_index(60, j)] = PM_UNIT(BM(4, j-1), BM(1, j-1), PM(30, j-1), PM(62, j-1));
    [PM(61, j), PM_index(61, j)] = PM_UNIT(BM(2, j-1), BM(3, j-1), PM(31, j-1), PM(63, j-1));
    [PM(62, j), PM_index(62, j)] = PM_UNIT(BM(3, j-1), BM(2, j-1), PM(31, j-1), PM(63, j-1));
    [PM(63, j), PM_index(63, j)] = PM_UNIT(BM(4, j-1), BM(1, j-1), PM(32, j-1), PM(64, j-1));
    [PM(64, j), PM_index(64, j)] = PM_UNIT(BM(1, j-1), BM(4, j-1), PM(32, j-1), PM(64, j-1));
    % Find Minimum 단계 검증: 현재 시간(j)의 모든 PM 값들의 최대-최소 차이 검사
    %current_pms = PM(:,j); % 현재 시간 단계의 모든 PM 값 (j+1이 아님)
    %max_pm = max(current_pms);
    %min_pm = min(current_pms);

    % 두 값의 실제 차이를 계산 (모듈러 연산 고려)
    %diff = mod(max_pm - min_pm + 128, 128); % +256을 추가하여 음수 방지
    %if diff > 32
    %    diff = 128 - diff;
    %end

    %if diff >= 32
    %    findmin_violation_count = findmin_violation_count + 1;
    %end
    % --- [수정된 코드 끝] ---
end

%====================================================

%=====================FIND MIN=======================
min = zeros(1,2);
min(1) = 1;
min(2) = PM(1,N+1);


for k = 1:64

if(PM(k,N+1) < min(2))
    min(1) = k;
    min(2) = PM(k,N+1);
end

end 
%min

%====================================================

%====================Trace Back======================
% matlab에서의 trace back은 모든 PM을 다 연산한 다음에 특정 위치에서의 minimum을 찾음으로써 구현한다. 
% 하지만 이게 verilog 상의 회로랑 차이점은 없다는 것을 이해해야 한다. 각 루트는 독립적이기 때문이다.
path = zeros(1,N);
state = min(1)-1;
state_save = zeros(1,N);

for j = 1:N
    path(N+1-j) = bitget(state,1); % LIFO
    temp_state = 0;
    
    if(PM_index(state+1,N+2-j) == 1)
        for n = 1:5
            temp_state = temp_state + power(2,n-1)*(bitget(state,n+1));
        end
        state = temp_state + 32;
    else
        for n = 1:5
            temp_state = temp_state + power(2,n-1)*(bitget(state,n+1));
        end
        state = temp_state;
    end
    
    state_save(j) = state; 
end

count = 0;
for j = 1:N
    if(path(j) ~= msg(j))
        count = count + 1; % hardware style result vs original msg
    end
end
 stream_result = fopen(sprintf('stream_result.txt', SNR), 'w');
 for j = 1:N
     temp_tx = path(j);
     fprintf(stream_result, '%2x\n', temp_tx);
 end
%====================================================

num_er1(SNR) = count
er1(SNR) = count/N
% --- [추가 시작] ---
fprintf('==============================================\n');
fprintf('Verification for Path Metric Difference Bound:\n');
fprintf('ACS Violation Count: %d\n', acs_violation_count);
fprintf('Find Minimum Violation Count: %d\n', findmin_violation_count);
fprintf('==============================================\n');
% --- [추가 끝] ---

fprintf('2th\n');

count2 = 0;
rx = vitdec(tx, trell,tblen, 'trunc', 'unquant'); %decode using-> matlab library
for j = 1 :N
    if(rx(j) == 1)
        rx(j) = 0;
    else
        rx(j) = 1;
    end
    
    if(rx(j) ~= msg(j))
        count2 = count2 + 1;
    end
end

num_er2(SNR) = count2 % compare rx & msg(original sending msg)
er2(SNR) = count2/N
count3 = 596
er3(SNR) = count3/N
end

figure(1);

axes('XGrid', 'on', 'YGrid', 'on', 'yscale', 'log', 'fontsize', 12);
semilogy(1:1:Max_SNR, er1, '-or', 1:1:Max_SNR, er2,'-ob','MarkerSize', 4);
legend('design', 'function');
title('Viterbi', 'fontsize', 15);

box on;
grid on;
xlabel('SNR (dB)');
ylabel('BER');
axis([1 4 10^-5 1]);
fclose('all');

