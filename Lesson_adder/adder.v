module adder(a,b,cin,sum,cout);
	input	a,b,cin;		//输入端声明
	output	sum,cout;		//输出端声明	
	//电路功能描述
	assign {cout,sum}=a+b+cin;	//+表示算术加	
endmodule