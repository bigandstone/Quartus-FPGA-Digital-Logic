//testbench
`timescale 1ns/1ns			//时间单位为1ns，精确度为1ns
module adder_test;			//激励模块（顶层模块）没有端口列表
	reg		pa,pb,pcin;		//声明输入变量
	wire	psum,pcout;		//声明输出变量
	//调用设计模块
	adder u1(pa,pb,pcin,psum,pcout);//按端口位置进行连接
	
	initial					//顺序语句块begin...end之间的语句仅执行一次
	begin
			pa=1'b0;pb=1'b0;pcin=1'b0;
		#5	pcin=1'b1;		//这里pa、pb的值没有发生改变，只改变pcin的值
		#5	pb=1'b1;pcin=1'b0;
		#5	pb=1'b1;pcin=1'b1;
		#5	pa=1'b1;pb=1'b0;pcin=1'b0;
		#5	pb=1'b0;pcin=1'b1;
		#5	pb=1'b1;pcin=1'b0;
		#5	pb=1'b1;pcin=1'b1;
		#5;
	end
	//设置要持续监视的信号值
	initial
	begin
		$monitor($time,"::pa,pb,pcin=%b%b%b",pa,pb,pcin,
						":::pcout,psum=%b%b",pcout,psum);
	end
endmodule