module Parallel_In (MemData, Address, Datain,
						  RegData);

	input [7:0] MemData, Address, Datain;
	output reg [7:0] RegData;

	always @(*) begin
		if (Address==8'hff) begin
			RegData = Datain;
		end
		else begin
			RegData = MemData;
		end
	end
endmodule
