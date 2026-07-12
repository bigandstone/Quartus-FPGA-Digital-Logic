`timescale 1ns/1ns

module tb_mul();

reg[7:0]   A   ;
reg[7:0]   B   ;
reg[15:0]  C   ;
reg 		  TC  ;

wire[15:0] MAC ;

mul mul_inst(
	.A		(A),
	.B		(B),
	.C		(C),
	.TC	(TC),
	
	.MAC	(MAC)
);

initial begin
	$monitor("A = %d, B = %d, MAC = %d", A,B,MAC);

	TC = 8'd0   ;
	A = 8'd200  ;
	B = 8'd200  ;
	C = 8'd0    ;
	#20
	
	TC =8'd1  ;
	A = 8'd200;
	B = 8'd200;
	C = 8'd0  ;
	
	#20
	$finnish;
end

endmodule
