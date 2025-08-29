function [PM, PM_index] = PM_UNIT(bm1, bm2, pm1, pm2)
    temp_sum_0 = bm1 + pm1;
    temp_sum_1 = bm2 + pm2;
    
    if(temp_sum_0 >= 128)
        temp_sum_0 = temp_sum_0 - 128; % overflow case -> make it same as verilog
    end
    if(temp_sum_1 >= 128)
        temp_sum_1 = temp_sum_1 - 128; % overflow case -> make it same as verilog
    end
    
     compare_PM = temp_sum_0 - temp_sum_1;       % compare : signed value 
    if( (compare_PM > 64) || ( (-64 < compare_PM) && (compare_PM <= 0) ) )
        PM = temp_sum_0;
        PM_index = 0;
    else
        PM = temp_sum_1;
        PM_index = 1;
    end
end