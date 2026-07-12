// seg_decoder.v - 数码管译码模块
module seg_decoder (
    input [7:0] bin_data,    // 输入BCD码
    output reg [7:0] seg_data // 输出段选信号(共阴极)
);

// 7段数码管译码表
// 段选定义: [dp,g,f,e,d,c,b,a]
always @(bin_data) begin
    case (bin_data)
        8'd0: seg_data <= 8'b01000000; // 0
        8'd1: seg_data <= 8'b01111001; // 1
        8'd2: seg_data <= 8'b00100100; // 2
        8'd3: seg_data <= 8'b00110000; // 3
        8'd4: seg_data <= 8'b00011001; // 4
        8'd5: seg_data <= 8'b00010010; // 5
        8'd6: seg_data <= 8'b00000010; // 6
        8'd7: seg_data <= 8'b01111000; // 7
        8'd8: seg_data <= 8'b00000000; // 8
        8'd9: seg_data <= 8'b00010000; // 9
        8'ha: seg_data <= 8'b00001000; // A
        8'hb: seg_data <= 8'b00000011; // b
        8'hc: seg_data <= 8'b01000110; // C
        8'hd: seg_data <= 8'b00100001; // d
        8'he: seg_data <= 8'b00000110; // E
        8'hf: seg_data <= 8'b00001110; // F
        default: seg_data <= 8'b11111111; // 关闭
    endcase
end

endmodule