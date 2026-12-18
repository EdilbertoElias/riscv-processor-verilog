module Control_Unit (Op, Funct3, Funct7,
							ULAControl, ULASrc, RegWrite, ResultSrc, MemWrite, ImmSrc);
	
	input [6:0] Op, Funct7;
	input [2:0] Funct3;
	output reg ULASrc, RegWrite,ImmSrc, MemWrite, ResultSrc;
	output reg [2:0] ULAControl;					
	
	always @(*) begin
		casez({Op, Funct3, Funct7})
			17'b01100110000000000 : {RegWrite, ImmSrc, ULASrc, ULAControl, MemWrite, ResultSrc} = 8'b1x000000;
			17'b01100110000100000 : {RegWrite, ImmSrc, ULASrc, ULAControl, MemWrite, ResultSrc} = 8'b1x000100;
			17'b01100111110000000 : {RegWrite, ImmSrc, ULASrc, ULAControl, MemWrite, ResultSrc} = 8'b1x001000;
			17'b01100111100000000 : {RegWrite, ImmSrc, ULASrc, ULAControl, MemWrite, ResultSrc} = 8'b1x001100;
			17'b01100111000000000 : {RegWrite, ImmSrc, ULASrc, ULAControl, MemWrite, ResultSrc} = 8'b1x010000;
			17'b01100110100000000 : {RegWrite, ImmSrc, ULASrc, ULAControl, MemWrite, ResultSrc} = 8'b1x010100;
			17'b0010011000??????? : {RegWrite, ImmSrc, ULASrc, ULAControl, MemWrite, ResultSrc} = 8'b10100000;
			17'b0000011000??????? : {RegWrite, ImmSrc, ULASrc, ULAControl, MemWrite, ResultSrc} = 8'b10100001;
			17'b0100011000??????? : {RegWrite, ImmSrc, ULASrc, ULAControl, MemWrite, ResultSrc} = 8'b0110001?;
			default					 : {RegWrite, ImmSrc, ULASrc, ULAControl, MemWrite, ResultSrc} = 8'b????????;
		endcase
	end
	
endmodule
