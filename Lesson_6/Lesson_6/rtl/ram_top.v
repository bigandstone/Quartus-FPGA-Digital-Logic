module ram_top 
(
    input wire sys_clk,
    input wire sys_rst_n,
    input wire key,
	 
    output wire [5:0] seg_sel,
    output wire [7:0] seg_data
);

wire clk_01MHz;
wire read_flag;
wire [4:0] addr;
wire read_en;
wire [7:0] q_data;
wire [7:0] data0;
wire [7:0] data1;
wire [7:0] data2;
wire [7:0] data3;
wire [7:0] data4;
wire [7:0] data5;
wire [7:0] bin_data;

PLL PLL_inst (
    .areset (~sys_rst_n),
    .inclk0 (sys_clk),
    .c0 (clk_01MHz)
);

RAM2 ram_inst (
    .address (addr),
    .clock (sys_clk),
    .data (8'd0),
    .rden (read_en),
    .wren (1'b0),
    .q (q_data)
);

ram_read ram_read_inst (
    .sys_clk (sys_clk),
    .sys_rst_n (sys_rst_n),
    .read_flag (read_flag),
    .q_data (q_data),
    .read_en (read_en),
    .addr (addr),
    .data0 (data0),
    .data1 (data1),
    .data2 (data2),
    .data3 (data3),
    .data4 (data4),
    .data5 (data5)
);

seg_scan seg_scan_inst (
    .sys_clk (sys_clk),
    .rst_n (sys_rst_n),
    .seg_data_0 (data0),
    .seg_data_1 (data1),
    .seg_data_2 (data2),
    .seg_data_3 (data3),
    .seg_data_4 (data4),
    .seg_data_5 (data5),
    .seg_sel (seg_sel),
    .seg_data (bin_data)
);

key_filter key_filter_inst (
    .clk_01MHz (clk_01MHz),
    .sys_rst_n (sys_rst_n),
    .key (key),
    .key_flag (read_flag)
);

seg_decoder seg_decode_inst (
    .bin_data (bin_data),
    .seg_data (seg_data)
);

endmodule
//
//module tb_ram_top();
//
//reg sys_clk;
//reg sys_rst_n;
//reg key;
//wire [5:0] seg_sel;
//wire [7:0] seg_data;
//
//initial begin
//    sys_clk = 1'b1;
//    sys_rst_n = 1'b1;
//    key = 1'b1;
//end
//
//always #10 sys_clk = ~sys_clk;
//
//initial begin
//    #10 sys_rst_n = 1'b0;
//    #10 sys_rst_n = 1'b1;
//    key = 1'b0;
//    #21000 key = 1'b1;
//    #10000;
//    #21000 key = 1'b0;
//    #21000 key = 1'b1;
//    #10000;
//    #21000 key = 1'b0;
//    #21000 key = 1'b1;
//    #10000;
//    #21000 key = 1'b0;
//    #21000 key = 1'b1;
//end
//
//ram_top ram_top_inst (
//    .sys_clk (sys_clk),
//    .sys_rst_n (sys_rst_n),
//    .key (key),
//    .seg_sel (seg_sel),
//    .seg_data (seg_data)
//);
//
//defparam ram_top_inst.key_filter_inst.CNT_MAX = 2;
//
//endmodule