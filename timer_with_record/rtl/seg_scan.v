module seg_scan (
    // 系统接口
    input wire sys_clk,         // 系统时钟
    input wire rst_n,           // 复位信号(低有效)
    
    // 数码管数据输入
    input wire [7:0] seg_data_0, // 数码管0数据
    input wire [7:0] seg_data_1, // 数码管1数据
    input wire [7:0] seg_data_2, // 数码管2数据
    input wire [7:0] seg_data_3, // 数码管3数据
    input wire [7:0] seg_data_4, // 数码管4数据
    input wire [7:0] seg_data_5, // 数码管5数据
    
    // 输出控制
    output reg [5:0] seg_sel,   // 位选信号(低有效)
    output reg [7:0] seg_data   // 段选数据
);

// 参数定义
parameter SCAN_FRED = 500;      // 扫描频率(Hz)
parameter CLK_FREQ = 50000000;  // 系统时钟频率
parameter SCAN_COUNT = CLK_FREQ / (SCAN_FRED*6) - 1; // 定时器计数值

// 内部信号
reg [31:0] scan_timer;          // 扫描定时器
reg [3:0] scan_sel;             // 当前显示数码管索引

// 扫描定时器与选择器
always @(posedge sys_clk or negedge rst_n) begin
    if (!rst_n) begin
        scan_timer <= 32'd0;    // 复位定时器
        scan_sel <= 4'd0;       // 默认选择第一个数码管
    end
    else if (scan_timer >= SCAN_COUNT) begin
        scan_timer <= 32'd0;    // 重载定时器
        scan_sel <= (scan_sel == 4'd5) ? 4'd0 : scan_sel + 1; // 循环选择
    end
    else
        scan_timer <= scan_timer + 1; // 计数递增
end

// 段选/位选控制器
always @(posedge sys_clk or negedge rst_n) begin
    if (!rst_n) begin
        seg_sel <= 6'b11_1111;  // 关闭所有数码管
        seg_data <= 8'hff;      // 关闭所有段
    end
    else begin
        case (scan_sel)
            4'd0: begin seg_sel <= 6'b11_1110; seg_data <= seg_data_0; end
            4'd1: begin seg_sel <= 6'b11_1101; seg_data <= seg_data_1; end
            4'd2: begin seg_sel <= 6'b11_1011; seg_data <= seg_data_2; end
            4'd3: begin seg_sel <= 6'b11_0111; seg_data <= seg_data_3; end
            4'd4: begin seg_sel <= 6'b10_1111; seg_data <= seg_data_4; end
            4'd5: begin seg_sel <= 6'b01_1111; seg_data <= seg_data_5; end
            default: begin seg_sel <= 6'b11_1111; seg_data <= 8'hff; end
        endcase
    end
end

endmodule