module RegisterFile (wd3, we3, wa3, clk, rst, ra1, ra2, rd1, rd2, x0, x1, x2, x3, x4, x5, x6, x7);
	input [7:0] wd3;
	input [2:0] wa3, ra1, ra2;
	input we3, clk, rst;
	reg [7:0] registro [0:7];
	output reg [7:0] rd1, rd2, x0, x1, x2, x3, x4, x5, x6, x7;
	
	integer i;
	
	always @(posedge clk, negedge rst) begin
		if(!rst) begin
			for (i = 0; i < 7; i = i + 1)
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
		x0 = registro[0];
		x1 = registro[1];
		x2 = registro[2];
		x3 = registro[3];
		x4 = registro[4];
		x5 = registro[5];
		x6 = registro[6];
		x7 = registro[7];
	end
	
endmodule
