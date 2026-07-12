// ram_write.v - RAM写控制器模块
// 功能：实现6组数据的循环写入RAM，每组包含6个地址
module ram_write(
    input wire clk_50MHz,    // 系统时钟
    input wire sys_rst_n,    // 系统复位(低有效)
    input wire write_flag,   // 写入触发标志
    input wire [7:0] data0,  // 输入数据0
    input wire [7:0] data1,  // 输入数据1
    input wire [7:0] data2,  // 输入数据2
    input wire [7:0] data3,  // 输入数据3
    input wire [7:0] data4,  // 输入数据4

    output reg write_en,     // 写使能信号
    output reg [4:0] addr,   // 地址总线
    output reg [7:0] d_data, // 数据总线
    output reg [2:0] record_cnt // 记录计数器(支持0-5组记录)
);

reg [3:0] bite;             // 状态机计数器
reg [7:0] data [5:0];       // 数据缓存数组

// 主写入控制逻辑
// -----------------------------------
// 在系统复位或写标志有效时：
// - 复位时关闭写使能
// - 写标志有效时加载数据并使能写操作
always @(posedge clk_50MHz or negedge sys_rst_n) begin
    if (!sys_rst_n) write_en <= 1'b0;
    else if (write_flag && record_cnt < 5) begin 
        write_en <= 1'b1;		
        data[0] <= data0;  // 加载输入数据
        data[1] <= data1;
        data[2] <= data2;
        data[3] <= data3;
        data[4] <= data4;
        data[5] <= record_cnt + 1;  // 记录编号作为第6个数据
    end
    else write_en <= 1'b0;
end

// 记录计数器更新逻辑
// -----------------------------------
// 在写操作结束时递增记录计数器
always @(negedge write_en or negedge sys_rst_n) begin
    if (!sys_rst_n) begin
        record_cnt <= 0;
    end
    else if(!write_en)  begin 
        record_cnt <= record_cnt + 1;  // 每次写操作后递增
    end
end

// 地址/数据状态机
// -----------------------------------
// 根据bite计数器状态生成地址和数据
always @(posedge clk_50MHz or negedge sys_rst_n) begin
    if (!sys_rst_n) begin
        bite     <= 4'd0;    // 初始化状态机
        addr     <= 5'd0;    // 清零地址
        d_data   <= 8'd0;    // 清零数据
    end 
    else if (write_en) begin
		bite <= bite +4'd1;  // 状态递增
        case (bite)
            // 每个记录占用6个连续地址
            4'd0: begin addr <= record_cnt*6 + 0 ; d_data <= data[0]; end
            4'd1: begin addr <= record_cnt*6 + 1 ; d_data <= data[1]; end
            4'd2: begin addr <= record_cnt*6 + 2 ; d_data <= data[2]; end  
            4'd3: begin addr <= record_cnt*6 + 3 ; d_data <= data[3]; end 
            4'd4: begin addr <= record_cnt*6 + 4 ; d_data <= data[4]; end 
            4'd5: begin addr <= record_cnt*6 + 5 ; d_data <= data[5]; end
			default: ;
		endcase
    end 
    else begin     
        bite  <= 4'd0;  // 空闲时复位状态机
    end
end

endmodule