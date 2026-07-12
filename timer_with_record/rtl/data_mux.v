module data_mux (
    // 系统时钟与控制信号
    input wire sys_clk,         // 系统时钟（未在代码中实际使用）
    input wire sys_rst_n,       // 系统复位信号，低电平有效
    input wire choose,       // 数据组切换标志，上升沿触发模式切换

    // A组数据输入（6个8位通道）
    input wire [7:0] A_data0,
    input wire [7:0] A_data1,
    input wire [7:0] A_data2,
    input wire [7:0] A_data3,
    input wire [7:0] A_data4,
    input wire [7:0] A_data5,

    // B组数据输入（6个8位通道）
    input wire [7:0] B_data0,
    input wire [7:0] B_data1,
    input wire [7:0] B_data2,
    input wire [7:0] B_data3,
    input wire [7:0] B_data4,
    input wire [7:0] B_data5,

    // 输出数据（6个8位通道，BCD格式）
    output wire [7:0] O_data0,
    output wire [7:0] O_data1,
    output wire [7:0] O_data2,
    output wire [7:0] O_data3,
    output wire [7:0] O_data4,
    output wire [7:0] O_data5
);

// 模式控制寄存器
// -----------------------------------
// - 复位后默认选择A组数据（mode=0）
// - choose上升沿触发切换至B组数据
reg mode;

// 模式切换逻辑
always @(negedge sys_rst_n or posedge choose) begin
    if (!sys_rst_n) 
        mode <= 1'b0;  // 复位时选择A组数据
    else if (choose) 
        mode <= 1'b1;  // 切换至B组数据
end

// 数据选择逻辑
// -----------------------------------
// 使用三元运算符实现数据源选择：
// - mode=0: 输出A组数据
// - mode=1: 输出B组数据
assign O_data0 = mode ? B_data0 : A_data0;
assign O_data1 = mode ? B_data1 : A_data1;
assign O_data2 = mode ? B_data2 : A_data2;
assign O_data3 = mode ? B_data3 : A_data3;
assign O_data4 = mode ? B_data4 : A_data4;
assign O_data5 = mode ? B_data5 : A_data5;

endmodule
