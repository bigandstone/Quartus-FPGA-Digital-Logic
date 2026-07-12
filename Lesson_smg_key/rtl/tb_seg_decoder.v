`timescale 1ns/1ns
module tb_seg_decoder();

reg [3:0] bin_data;
wire [7:0] seg_data;

seg_decoder seg_decoder_u1(
	.bin_data (bin_data),
	.seg_data (seg_data)
);

initial begin
		bin_data =4'd0;
	#20 bin_data = 4'd1 ;
	#20 bin_data = 4'd2 ;
	#20 bin_data = 4'd3 ;
	#20 bin_data = 4'd4 ;
	#20 bin_data = 4'd5 ;
	#20 bin_data = 4'd6 ;
	#20 bin_data = 4'd7 ;
	#20 bin_data = 4'd8 ;
	#20 bin_data = 4'd9 ;
//	#20 $stop;
	#20 bin_data = 4'd10;
	#20 bin_data = 4'd11;
	#20 bin_data = 4'd12;
	#20 bin_data = 4'd13;
	#20 bin_data = 4'd14;
	#20 bin_data = 4'd15;
	#20 $finish;
end

initial begin
	$monitor($time,"::data = %b", bin_data, 
						":::seg_data = %b", seg_data);
end

endmodule
