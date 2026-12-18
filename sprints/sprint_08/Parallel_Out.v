module Parallel_Out (RegData, Address, EN, clk, rst,
							DataOut);
							
	input [7:0] RegData, Address;
	input EN, clk, rst;
	output reg [7:0] DataOut;
	
	always @(posedge clk, negedge rst) begin
		if (!rst) begin
			DataOut <= 0;
		end
		
		else if (EN==1 && Address==8'hFF) begin
			DataOut <= RegData;
		end
	end
endmodule
