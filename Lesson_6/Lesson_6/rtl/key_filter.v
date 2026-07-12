module key_filter
(
	input wire clk_01MHz,
	input wire sys_rst_n,
	input wire key,
	
	output reg key_flag
);

reg [11:0] key_filter_cnt;

parameter CNT_MAX = 14'd2_000;

always @(posedge clk_01MHz , negedge sys_rst_n)
if(!sys_rst_n)
	key_filter_cnt <= 'd0;
else if(key)
	key_filter_cnt <= 'd0;
else if(key_filter_cnt == CNT_MAX)
	key_filter_cnt <= key_filter_cnt;
else
	key_filter_cnt <= key_filter_cnt + 1;

always @(posedge clk_01MHz, negedge sys_rst_n)
if(!sys_rst_n)
	key_flag <= 'b0;
else if(key_filter_cnt == CNT_MAX - 1)
	key_flag <= 1;
else
	key_flag <= 0;

endmodule
