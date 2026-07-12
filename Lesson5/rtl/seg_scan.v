module seg_scan(
	
	input sys_clk,
	input rst_n,
	output reg [5:0] seg_sel,
	output reg [3:0] seg_data
);
wire [3:0] seg_data_0,seg_data_1,seg_data_2,
				seg_data_3,seg_data_4,seg_data_5;
				
assign seg_data_0 = 4'd7 ;
assign seg_data_1 = 4'd1 ;
assign seg_data_2 = 4'd0 ;
assign seg_data_3 = 4'd2 ;
assign seg_data_4 = 4'd0 ;
assign seg_data_5 = 4'd9 ;//902017

parameter SCAN_FREQ = 50;
parameter CLK_FREQ = 50000000;//50M
parameter SCAN_COUNT = CLK_FREQ / (SCAN_FREQ *6) - 1;

reg [31:0] scan_timer;
reg [3:0] scan_sel;
