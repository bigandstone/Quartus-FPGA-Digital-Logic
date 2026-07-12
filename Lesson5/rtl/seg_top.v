module seg_top(
	input sys_clk,
	input sys_rst_n,
	output led,
	output [5:0] seg_sel,
	output [7:0] seg_led
);

parameter CLK_FREQ = 500;

wire rst_n;
wire [3:0] seg_data;

debounce debounce_u1(
	.button_out(rst_n),
	.button_in(sys_rst_n),
	.sys_clk(sys_clk)
);

seg_scan#(
	.CLK_FREQ(CLK_FREQ)
)
seg_scan_u(
	.sys_clk(sys_clk),
	.rst_n(rst_n),
	.seg_sel(seg_sel),
	.seg_data(seg_data)
);
seg_decoder seg_decoder_u1(
	.bin_data(seg_data),
	.seg_data(seg_led)
);
led_ctr#(
	.clk_FREQ(clk_FREQ)
)
led_ctr_u(
	.sys_clk(sys_clk),
	.rst_n(rst_n),
	.led(led)
);
endmodule
