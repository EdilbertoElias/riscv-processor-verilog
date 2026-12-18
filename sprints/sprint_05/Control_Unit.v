module Control_Unit (Op, Funct3, Funct7,
							ULAControl, ULASrc, RegWrite);
	
	input [6:0] Op, Funct7;
	input [2:0] Funct3;
	output reg ULASrc, RegWrite;
	output reg [2:0] ULAControl;					
	
	always @(*) begin
		casex({Op, Funct3, Funct7})
			17'b01100110000000000 : {RegWrite, ULASrc, ULAControl} = 5'b10000;
			17'b01100110000100000 : {RegWrite, ULASrc, ULAControl} = 5'b10001;
			17'b01100111110000000 : {RegWrite, ULASrc, ULAControl} = 5'b10010;
			17'b01100111100000000 : {RegWrite, ULASrc, ULAControl} = 5'b10011;
			17'b01100110100000000 : {RegWrite, ULASrc, ULAControl} = 5'b10101;
			17'b0010011000xxxxxxx : {RegWrite, ULASrc, ULAControl} = 5'b11000;
			default					 : {RegWrite, ULASrc, ULAControl} = 5'bxxxxx;
		endcase
	end
	
endmodule
