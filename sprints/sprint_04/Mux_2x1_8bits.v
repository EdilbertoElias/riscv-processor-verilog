module Mux_2x1_8bits (i0, i1, sel, out);
	input[7:0] i0, i1;
	input sel;
	output reg[7:0] out;
	
	always @(*) begin
	
		if (sel) begin
			out = i1;
		end
		
		else begin
			out = i0;
		end
		
	end
	
endmodule
