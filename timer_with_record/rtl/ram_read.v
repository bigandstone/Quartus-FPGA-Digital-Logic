// ram_read.v - RAM读取控制器模块
// 功能：实现6组数据的循环读取，每组包含6个数据单元
module ram_read (
    input wire sys_clk,      // 系统时钟
    input wire sys_rst_n,    // 复位信号(低有效)
    input wire read_flag,    // 读取触发标志
    input wire [7:0] q_data, // RAM输出数据
	input wire record_cnt,   // 当前记录编号

    output reg read_en,      // 读使能信号
    output reg [4:0] addr,   // 地址总线
    output wire [7:0] data0, // 输出数据0
    output wire [7:0] data1, // 输出数据1
    output wire [7:0] data2, // 输出数据2
    output wire [7:0] data3, // 输出数据3
    output wire [7:0] data4, // 输出数据4
    output wire [7:0] data5  // 输出数据5
);

reg [7:0] data[5:0];        // 数据缓存数组
reg [3:0] bite;             // 状态机计数器

// 读使能控制
// -----------------------------------
// 根据读标志信号使能读操作
always @(posedge sys_clk or negedge sys_rst_n) begin
    if (!sys_rst_n) read_en <= 1'b0;
    else if (read_flag) read_en <= 1'b1;
    else read_en <= 1'b0;
end

// 数据读取状态机
// -----------------------------------
// 8状态机完成数据读取和地址递增
always @(posedge sys_clk or negedge sys_rst_n) begin
    if (!sys_rst_n) begin
        bite <= 4'd0;        // 初始化状态机
        addr <= 5'd0;        // 清零地址
        // 清零所有数据缓存
        data[0] <= 8'd0;
        data[1] <= 8'd0;
        data[2] <= 8'd0;
        data[3] <= 8'd0;
        data[4] <= 8'd0;
        data[5] <= 8'd0;
    end
    else if (read_en && record_cnt) begin
        case (bite)
            // 地址递增和数据锁存
            4'd0: begin addr <= addr + 1; bite <= bite + 1; end
            4'd1: begin addr <= addr + 1; bite <= bite + 1; end
            4'd2: begin 
                addr <= addr + 1; 
                data[0] <= q_data;  // 锁存第一个数据
                bite <= bite + 1; 
            end
            4'd3: begin 
                addr <= addr + 1; 
                data[1] <= q_data;  // 锁存第二个数据
                bite <= bite + 1; 
            end
            4'd4: begin 
                addr <= addr + 1; 
                data[2] <= q_data;  // 锁存第三个数据
                bite <= bite + 1; 
            end
            4'd5: begin 
                addr <= addr + 1; 
                data[3] <= q_data;  // 锁存第四个数据
                bite <= bite + 1; 
            end
            4'd6: begin 
                data[4] <= q_data;  // 锁存第五个数据
                bite <= bite + 1; 
            end
			4'd7: begin 
                data[5] <= q_data;  // 锁存第六个数据
                bite <= bite + 1; 
            end
            default:;
        endcase
    end
	// 地址超限处理
    else if(addr == 30) begin  // 达到最大地址30时复位
		addr <= 5'd0;
		bite <= 4'd0;
	end
    else bite <= 4'd0;
end

// 数据输出连接
assign data0 = data[0];
assign data1 = data[1];
assign data2 = data[2];
assign data3 = data[3];
assign data4 = data[4];
assign data5 = data[5];

endmodule