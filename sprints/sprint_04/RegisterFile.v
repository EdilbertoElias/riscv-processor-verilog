module RegisterFile (wd3, we3, wa3, clk, rst, ra1, ra2, rd1, rd2);
	input [7:0] wd3;
	input [2:0] wa3, ra1, ra2;
	input we3, clk, rst;
	reg [7:0] registro [0:7];
	output reg [7:0] rd1, rd2;
	
	integer i;
	
	always @(posedge clk, negedge rst) begin
		if(!rst) begin
			for (i = 0; i < 8; i = i + 1)
				registro[i] <= 8'b00000000;
		end
		
		else if (we3) begin
			registro[wa3] <= wd3;
			registro[0] <= 8'b00000000;
		end
	end
	
	always @(*) begin
		rd1 = registro[ra1];
		rd2 = registro[ra2];
	end
endmodule
