module seg_decoder (
    input [7:0] bin_data,
    output reg [7:0] seg_data
);

always @(bin_data) begin
    case (bin_data)
        8'd0: seg_data <= 8'b1100_0000;
        8'd1: seg_data <= 8'b1111_1001;
        8'd2: seg_data <= 8'b1010_0100;
        8'd3: seg_data <= 8'b1011_0000;
        8'd4: seg_data <= 8'b1001_1001;
        8'd5: seg_data <= 8'b1001_0010;
        8'd6: seg_data <= 8'b1000_0010;
        8'd7: seg_data <= 8'b1111_1000;
        8'd8: seg_data <= 8'b1000_0000;
        8'd9: seg_data <= 8'b1001_0000;
        8'ha: seg_data <= 8'b1000_1000;
        8'hb: seg_data <= 8'b1000_0011;
        8'hc: seg_data <= 8'b1100_0110;
        8'hd: seg_data <= 8'b1010_0001;
        8'he: seg_data <= 8'b1000_0110;
        8'hf: seg_data <= 8'b1000_1110;
        default: seg_data <= 8'b1111_1111;
    endcase
end
endmodule
