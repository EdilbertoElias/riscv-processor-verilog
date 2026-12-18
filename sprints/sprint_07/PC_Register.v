module PC_Register (PCin, rst, clk, PC);
	input [7:0] PCin;
	input rst, clk; 
	output reg [7:0] PC;					  

	always @(posedge clk, negedge rst) begin
		if(!rst) begin
			PC <= 0;
		end
		
		else begin
			PC <= PCin;
		end
	end
	  
endmodule
