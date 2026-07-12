module addr_mux (
    // 系统信号
    input wire sys_clk,         // 系统时钟
    input wire sys_rst_n,       // 系统复位(低有效)
    
    // 模式控制
    input wire read_flag,       // 模式选择(0:写模式 1:读模式)
    
    // 地址输入
    input wire [4:0] read_addr, // RAM读地址
    input wire [4:0] write_addr,// RAM写地址
    
    // 地址输出
    output wire [4:0] addr      // 多路选择输出地址
);

// 模式状态寄存器
reg mode;

// 模式切换逻辑
// -----------------------------------
// - 复位时进入写模式(mode=0)
// - 检测到read_flag高电平时切换至读模式
always @(posedge sys_clk or negedge sys_rst_n) begin
    if (!sys_rst_n) 
        mode <= 1'b0;  // 默认写模式
    else if (read_flag) 
        mode <= 1'b1;  // 切换读模式
end

// 地址选择逻辑
// -----------------------------------
// 根据mode选择输出地址：
// - mode=0: 输出写地址
// - mode=1: 输出读地址
assign addr = mode ? read_addr : write_addr;

endmodule