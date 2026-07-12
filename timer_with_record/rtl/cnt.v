module cnt (
    input wire clk_01MHz,      // 输入时钟信号 0.1MHz (100kHz)
    input wire sys_rst_n,      // 系统复位信号，低电平有效
    input wire cnt_rst,        // 计数器复位信号，高电平有效
    input wire cnt_stop,       // 计数器启停控制信号，上升沿触发模式切换
    output wire [7:0] ten_min, // 十分钟位显示
    output wire [7:0] one_min, // 分钟位显示
    output wire [7:0] ten_sec, // 十秒位显示
    output wire [7:0] one_sec, // 秒位显示
    output wire [7:0] ms_100   // 百毫秒位显示（100ms分辨率）
);

// 内部寄存器定义
reg  clk_10hz;                 // 分频后10Hz时钟信号
reg  [15:0] div_cnt;          // 分频计数器（用于100kHz→10Hz）
reg  [15:0] cnt;              // 主计数器（0-35999对应0-1小时）
reg  mode = 1'b1;             // 计数模式控制位（1:运行 0:暂停）

// 中间计算信号
wire [5:0] min;               // 合成分钟值（0-59）
wire [5:0] sec;               // 合成秒值（0-59）

// 模式切换逻辑
// -----------------------------------
// 在cnt_stop上升沿或系统复位时切换mode状态
// 复位时强制进入运行模式（mode=1）
always @(posedge cnt_stop or negedge sys_rst_n) begin
    if(!sys_rst_n) mode <= 1;
    else mode <= !mode;
end

// 10Hz分频器
// -----------------------------------
// 将100kHz输入时钟分频至10Hz（周期100ms）
// 使用5000次计数实现精确分频（5000*2=10000周期）
always @(posedge clk_01MHz ) begin
	if(div_cnt == 16'd5000 - 1) begin
        div_cnt <= 16'd0;
        clk_10hz <= ~clk_10hz; // 翻转生成方波
    end
    else begin
        div_cnt <= div_cnt + 16'd1;
    end
end

// 主计数器逻辑
// -----------------------------------
// 在10Hz时钟驱动下进行计时：
// - 系统复位、cnt_rst或计数到36000时清零
// - mode=1时递增计数（36000对应1小时）
always @(posedge clk_10hz or negedge sys_rst_n or posedge cnt_rst) begin
    if(!sys_rst_n) cnt <= 16'd0;
    else if(cnt_rst) cnt <= 16'd0;
    else if(cnt == 16'd36000 - 1) cnt <= 16'd0;
    else if(mode) cnt <= cnt + 16'd1;
end

// 时间值分解
// -----------------------------------
// 将主计数器分解为：
// - 分钟：cnt / 600 (600个100ms=60s)
// - 秒：(cnt % 600) / 10 (10个100ms=1s)
// - 百毫秒：cnt % 10 (每个单位100ms)
assign min = (cnt % 36000) / 600; 
assign sec = (cnt % 600) / 10;

// 数码管输出分解
assign one_min = min % 10;      // 个位分钟
assign ten_min = min / 10;      // 十位分钟
assign one_sec = sec % 10;      // 个位秒
assign ten_sec = sec / 10;      // 十位秒
assign ms_100  = cnt % 10;      // 100ms单位

endmodule