module Adder_Imm (Imm, PCadd,
						ImmPC);
						
	input [12:0] Imm;
	input [7:0] PCadd;
	output [7:0] ImmPC;

	assign ImmPC = Imm + PCadd;

endmodule
