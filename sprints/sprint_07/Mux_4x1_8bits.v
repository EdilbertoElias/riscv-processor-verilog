module Mux_4x1_8bits (i00, i01, i10, i11, sel2b, out2b);

	input [11:0] i00, i01, i10, i11;
	input [1:0] sel2b;
	output reg [11:0] out2b;

	always @(*) begin
		case (sel2b)
			2'b00:	out2b = i00; 
			2'b01:	out2b = i01;
			2'b10:	out2b = i10;
			2'b11:	out2b = i11;
		endcase
	end
endmodule