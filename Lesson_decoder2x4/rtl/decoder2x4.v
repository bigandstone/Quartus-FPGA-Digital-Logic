module decoder2x4(A,EN,Y);
    input [1:0] A;    // 2位输入
    input EN;         // 使能信号
    output reg [3:0] Y; // 4位输出（低电平有效）

always @(*) begin
    if (~EN) begin
        case (A)
            2'b00: Y = 4'b1110; // Y0低有效
            2'b01: Y = 4'b1101; // Y1低有效
            2'b10: Y = 4'b1011; // Y2低有效
            2'b11: Y = 4'b0111; // Y3低有效
            default: Y = 4'b1111;
        endcase
    end 
	 else begin
        Y = 4'b1111; // 使能无效时全高
    end
end

endmodule