module mul
  (A, B, C, TC, MAC);

  parameter A_width=8;
  parameter B_width=8;

  // port list declaration in order
  input [ A_width- 1: 0] A;
  input [ B_width- 1: 0] B;
  input [ A_width+B_width- 1: 0] C;
  input TC;
   
  output [ A_width+B_width- 1: 0] MAC;

  `include "DW02_mac_function.inc"

  // synopsys translate_off 
  //-------------------------------------------------------------------------
  // Parameter legality check
  //-------------------------------------------------------------------------

  
  initial begin : parameter_check
    integer param_err_flg;

    param_err_flg = 0;
    
    
    if (A_width < 1) begin
      param_err_flg = 1;
      $display(
	"ERROR: %m :\n  Invalid value (%d) for parameter A_width (lower bound: 1)",
	A_width );
    end
    
    if (B_width < 1) begin
      param_err_flg = 1;
      $display(
	"ERROR: %m :\n  Invalid value (%d) for parameter B_width (lower bound: 1)",
	B_width );
    end 
  
    if ( param_err_flg == 1) begin
      $display(
        "%m :\n  Simulation aborted due to invalid parameter value(s)");
      $finish;
    end

  end // parameter_check

   assign MAC = ((^(A ^ A) !== 1'b0) || (^(B ^ B) !== 1'b0) || (^(C ^ C) !== 1'b0) || (^(TC ^ TC) !== 1'b0)) ? {A_width+B_width{1'bx}} :
		( TC === 1'b0 ) ? DWF_mac_uns(A, B, C) :
		DWF_mac_tc(A, B, C);

   // synopsys translate_on
endmodule // DW02_mac;