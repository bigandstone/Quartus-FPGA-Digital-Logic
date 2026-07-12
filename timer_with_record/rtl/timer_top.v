module timer_top (
    // 系统接口
    input wire sys_clk,         // 系统时钟
    input wire sys_rst_n,       // 系统复位(低有效)
    
    // 按键输入
    input wire key_1,           // 复位按键
    input wire key_2,           // 启停按键
    input wire key_3,           // 存储按键
    input wire key_4,           // 读取按键
    
    // 数码管输出
    output wire [5:0] seg_sel,  // 位选信号
    output wire [7:0] seg_data  // 段选数据
);

// 内部信号声明
reg flag;                      // 记录标志
wire clk_01MHz;                // 分频后100kHz时钟

// 控制信号
wire cnt_rst, cnt_stop, write_flag, read_flag;

// 地址总线
wire [4:0] read_addr, write_addr, addr;

// RAM接口
wire read_en, write_en;
wire [7:0] data_out, q_data;

// 显示数据总线
wire [7:0] seg_data0,seg_data1,seg_data2,
           seg_data3,seg_data4,seg_data5;

// 存储数据
wire [7:0] record_data0,record_data1,record_data2,
           record_data3,record_data4,record_data5;

wire [2:0] record_cnt;         // 记录计数
wire [7:0] ten_min,one_min,ten_sec,one_sec,ms_100; // 时间分解信号
wire [7:0] bin_data;           // 二进制数据

// 地址多路器
addr_mux addr_mux_inst (
    .sys_clk(sys_clk),
    .sys_rst_n(sys_rst_n),
    .read_flag(read_flag),      // 选择读模式
    .read_addr(read_addr),      // 连接读地址
    .write_addr(write_addr),    // 连接写地址
    .addr(addr)                 // 输出选择地址
);

// 时钟分频
PLL PLL_inst (
    .areset (~sys_rst_n),
    .inclk0 (sys_clk),
    .c0 (clk_01MHz)
);

// 计时模块
cnt cnt_inst (
    .clk_01MHz(clk_01MHz),
    .sys_rst_n(sys_rst_n),
    .cnt_rst(cnt_rst),
    .cnt_stop(cnt_stop),
    .ten_min(ten_min),
    .one_min(one_min),
    .ten_sec(ten_sec),
    .one_sec(one_sec),
    .ms_100(ms_100)
);

// RAM存储
RAM2 ram_inst (
    .address(addr),
    .clock(sys_clk),
    .data(data_out),
    .rden(read_en),
    .wren(write_en),
    .q(q_data)
);

// RAM写控制器
ram_write ram_write_inst (
    .clk_50MHz(sys_clk),
    .sys_rst_n(sys_rst_n),
    .write_flag(write_flag),
    .data0(ten_min),
    .data1(one_min),
    .data2(ten_sec),
    .data3(one_sec),
    .data4(ms_100),
    .write_en(write_en),
    .addr(write_addr),
    .d_data(data_out),
    .record_cnt(record_cnt)
);

// RAM读控制器
ram_read ram_read_inst (
    .sys_clk(sys_clk),
    .sys_rst_n(sys_rst_n),
    .read_flag(read_flag),
    .q_data(q_data),
    .record_cnt(record_cnt),
    .read_en(read_en),
    .addr(read_addr),
    .data0(record_data0),
    .data1(record_data1),
    .data2(record_data2),
    .data3(record_data3),
    .data4(record_data4),
    .data5(record_data5)
);

// 数据多路选择
data_mux data_mux_inst (
    .sys_clk(sys_clk),
    .sys_rst_n(sys_rst_n),
    .choose(read_flag),
    .A_data0(ten_min),
    .A_data1(one_min),
    .A_data2(ten_sec),
    .A_data3(one_sec),
    .A_data4(ms_100),
    .A_data5(record_cnt),
    .B_data0(record_data0),
    .B_data1(record_data1),
    .B_data2(record_data2),
    .B_data3(record_data3),
    .B_data4(record_data4),
    .B_data5(record_data5),
    .O_data0(seg_data0),
    .O_data1(seg_data1),
    .O_data2(seg_data2),
    .O_data3(seg_data3),
    .O_data4(seg_data4),
    .O_data5(seg_data5)
);

// 数码管扫描
seg_scan seg_scan_inst (
    .sys_clk(sys_clk),
    .rst_n(sys_rst_n),
    .seg_data_0(seg_data0),
    .seg_data_1(seg_data1),
    .seg_data_2(seg_data2),
    .seg_data_3(seg_data3),
    .seg_data_4(seg_data4),
    .seg_data_5(seg_data5),
    .seg_sel(seg_sel),
    .seg_data(bin_data)
);

// 按键消抖
key_filter key_filter_inst1 (
    .clk_01MHz(clk_01MHz),
    .sys_rst_n(sys_rst_n),
    .key(key_1),
    .key_flag(cnt_rst)
);
key_filter key_filter_inst2 (
    .clk_01MHz(clk_01MHz),
    .sys_rst_n(sys_rst_n),
    .key(key_2),
    .key_flag(cnt_stop)
);
key_filter key_filter_inst3 (
    .clk_01MHz(clk_01MHz),
    .sys_rst_n(sys_rst_n),
    .key(key_3),
    .key_flag(write_flag)
);
key_filter key_filter_inst4 (
    .clk_01MHz(clk_01MHz),
    .sys_rst_n(sys_rst_n),
    .key(key_4),
    .key_flag(read_flag)
);

// 译码模块
seg_decoder seg_decode_inst (
    .bin_data(bin_data),
    .seg_data(seg_data)
);

endmodule