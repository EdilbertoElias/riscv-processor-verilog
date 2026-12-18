module Contador0_9(clk, reset, out);
	input clk;
	input reset;
	output reg [3:0] out;
	
	always @ (posedge clk, negedge reset) begin
		if(!reset) begin
			out = 4'b0000;
		end
		else begin
			case (out)
				4'b1001: out = 4'b0000;
				default: out = out + 4'b0001;
			endcase
		end
	end
endmodule
