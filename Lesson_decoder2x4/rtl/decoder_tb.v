`timescale 1ns/1ns

module decoder_tb;

reg [1:0] A;
reg EN;
wire [3:0] Y;

// 实例化被测试模块
decoder2x4 uut (
    .A(A),
    .EN(EN),
    .Y(Y)
);

initial begin
	$monitor("EN = %b, A = %b, Y = %b", EN, A, Y);
    // 初始化输入
    EN = 1;
    A = 2'b00;
    
    // 测试使能无效的情况
    #10 EN = 1;
    A = 2'b00;
    #10 A = 2'b01;
    #10 A = 2'b10;
    #10 A = 2'b11;
    
    // 测试使能有效的情况
    #10 EN = 0;
    A = 2'b00;
    #10 A = 2'b01;
    #10 A = 2'b10;
    #10 A = 2'b11;
    
    // 结束仿真
    #10 $finish;
end

endmodule
