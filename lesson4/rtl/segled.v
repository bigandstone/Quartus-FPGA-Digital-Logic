module segled
(
	output reg[7:0]	led,
	output wire[5:0] seg_sel,
	output wire[7:0] seg_led
);

wire [3:0] bin_data;

assign bin_data = 4'd8;//show num
assign seg_sel = 6'b00_0000;//smg choose

seg_decoder seg_decoder_u1(
	.bin_data(bin_data),
	.seg_data(seg_led)
);

always@(bin_data) begin
	case(bin_data)
		4'h0:led=8'b1111_1111;
		4'h1:led=8'b1111_1110;
		4'h2:led=8'b1111_1101;
		4'h3:led=8'b1111_1011;
		4'h4:led=8'b1111_0111;
		4'h5:led=8'b1110_1111;
		4'h6:led=8'b1101_1111;
		4'h7:led=8'b1011_1111;
		4'h8:led=8'b0111_1111;
		4'h9:led=8'b0111_1110;
		4'ha:led=8'b0111_1101;
		4'hb:led=8'b0111_1011;
		4'hc:led=8'b0111_0111;
		4'hd:led=8'b0110_1111;
		4'he:led=8'b0101_1111;
		4'hf:led=8'b0011_1111;
		default:led=8'b1111_1111;
	endcase
end
endmodule
