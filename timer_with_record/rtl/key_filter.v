// key_filter.v - 按键消抖模块
module key_filter (
    input wire clk_01MHz,     // 输入时钟(100kHz)
    input wire sys_rst_n,     // 系统复位(低有效)
    input wire key,           // 原始按键输入
    
    output reg key_flag       // 消抖后输出标志(高有效)
);

// 消抖计数器(12位支持最大4095个时钟周期)
reg [11:0] key_filter_cnt;

// 计数器控制逻辑
always @(posedge clk_01MHz or negedge sys_rst_n)
if(!sys_rst_n)
    key_filter_cnt <= 'd0;        // 复位清零
else if(key)
    key_filter_cnt <= 'd0;        // 按键按下重置计数
else if(key_filter_cnt < 14'd2000) 
    key_filter_cnt <= key_filter_cnt + 1;  // 计数至2000(约20ms)

// 输出标志生成
always @(posedge clk_01MHz or negedge sys_rst_n)
if(!sys_rst_n)
    key_flag <= 1'b0;              // 复位默认关闭
else
    key_flag <= (key_filter_cnt == 14'd2000-1); // 计数满触发标志

endmodule