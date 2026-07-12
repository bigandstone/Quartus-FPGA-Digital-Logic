module debounce(
	input sys_clk,
	input button_in,
	output button_out
);

reg dly0;
reg dly1;
reg dly2;

always@(posedge sys_clk)
begin
	
	dly0 <= button_in;
	dly1 <= dly0;
	dly2 <= dly1;

end
assign button_out = dly0|dly1|dly2;

endmodule
