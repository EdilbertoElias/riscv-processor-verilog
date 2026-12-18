module Control_Unit (Op, Funct3, Funct7,
							ULAControl, ULASrc, RegWrite, ResultSrc, MemWrite, ImmSrc, Branch);
	
	input [6:0] Op, Funct7;
	input [2:0] Funct3;
	output reg ULASrc, RegWrite, Branch, MemWrite, ResultSrc;
	output reg [1:0] ImmSrc;
	output reg [2:0] ULAControl;					
	
	always @(*) begin
		casez({Op, Funct3, Funct7})
			17'b01100110000000000 : {RegWrite, ImmSrc, ULASrc, ULAControl, MemWrite, ResultSrc, Branch} = 10'b1??0000000; //add
			17'b01100110000100000 : {RegWrite, ImmSrc, ULASrc, ULAControl, MemWrite, ResultSrc, Branch} = 10'b1??0001000; //sub
			17'b01100111110000000 : {RegWrite, ImmSrc, ULASrc, ULAControl, MemWrite, ResultSrc, Branch} = 10'b1??0010000; //and
			17'b01100111100000000 : {RegWrite, ImmSrc, ULASrc, ULAControl, MemWrite, ResultSrc, Branch} = 10'b1??0011000; //or
			17'b01100111000000000 : {RegWrite, ImmSrc, ULASrc, ULAControl, MemWrite, ResultSrc, Branch} = 10'b1??0100000; //xor
			17'b01100110100000000 : {RegWrite, ImmSrc, ULASrc, ULAControl, MemWrite, ResultSrc, Branch} = 10'b1??0101000; //slt
			17'b0010011000??????? : {RegWrite, ImmSrc, ULASrc, ULAControl, MemWrite, ResultSrc, Branch} = 10'b1001000000; //addi
			17'b0000011000??????? : {RegWrite, ImmSrc, ULASrc, ULAControl, MemWrite, ResultSrc, Branch} = 10'b1001000010; //lb
			17'b0100011000??????? : {RegWrite, ImmSrc, ULASrc, ULAControl, MemWrite, ResultSrc, Branch} = 10'b00110001?0; //sb
			17'b1100011000??????? : {RegWrite, ImmSrc, ULASrc, ULAControl, MemWrite, ResultSrc, Branch} = 10'b01000010?1; //beg
			default					 : {RegWrite, ImmSrc, ULASrc, ULAControl, MemWrite, ResultSrc, Branch} = 10'b??????????;
		endcase
	end
	
endmodule
