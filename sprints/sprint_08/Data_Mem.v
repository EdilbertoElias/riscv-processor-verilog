module Data_Mem (Ad, WD, rst, clk, WE,
					  RDd);
	input [7:0] Ad, WD;
	input rst, clk, WE;
	output reg [7:0] RDd;
	
	reg [7:0] memoria [0:255];
	
	integer i;
	
	always @(posedge clk, negedge rst) begin
		if(!rst) begin
			for (i = 0; i < 256; i = i + 1)
				memoria[i] <= 8'b00000000;
		end
		
		else if(WE) begin
			memoria[Ad] <= WD;
		end
	end
	
	always @(*) begin
		RDd <= memoria[Ad];
	end
endmodule
