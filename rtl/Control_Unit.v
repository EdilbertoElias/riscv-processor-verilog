module Control_Unit (Op, Funct3, Funct7,
							ULAControl, ULASrc, RegWrite, ResultSrc, MemWrite, ImmSrc, Branch, BranchControl);
	
	input [6:0] Op, Funct7;
	input [2:0] Funct3;
	output reg ULASrc, RegWrite, Branch, MemWrite, ResultSrc;
	output reg [1:0] ImmSrc;
	output reg [2:0] ULAControl, BranchControl;					
	
	always @(*) begin
		casez({Op, Funct3, Funct7})
			17'b0110011_000_0000000 : {RegWrite, ImmSrc, ULASrc, ULAControl, MemWrite, ResultSrc, Branch, BranchControl} = 13'b1??0000000???; //add
			17'b0110011_000_0100000 : {RegWrite, ImmSrc, ULASrc, ULAControl, MemWrite, ResultSrc, Branch, BranchControl} = 13'b1??0001000???; //sub
			17'b0110011_111_0000000 : {RegWrite, ImmSrc, ULASrc, ULAControl, MemWrite, ResultSrc, Branch, BranchControl} = 13'b1??0010000???; //and
			17'b0110011_110_0000000 : {RegWrite, ImmSrc, ULASrc, ULAControl, MemWrite, ResultSrc, Branch, BranchControl} = 13'b1??0011000???; //or
			17'b0110011_100_0000000 : {RegWrite, ImmSrc, ULASrc, ULAControl, MemWrite, ResultSrc, Branch, BranchControl} = 13'b1??0100000???; //xor
			17'b0110011_010_0000000 : {RegWrite, ImmSrc, ULASrc, ULAControl, MemWrite, ResultSrc, Branch, BranchControl} = 13'b1??0101000???; //slt
			17'b0110011_001_0000000 : {RegWrite, ImmSrc, ULASrc, ULAControl, MemWrite, ResultSrc, Branch, BranchControl} = 13'b1??0110000???; //sll
			17'b0110011_101_0000000 : {RegWrite, ImmSrc, ULASrc, ULAControl, MemWrite, ResultSrc, Branch, BranchControl} = 13'b1??0111000???; //srl
			17'b0010011_000_??????? : {RegWrite, ImmSrc, ULASrc, ULAControl, MemWrite, ResultSrc, Branch, BranchControl} = 13'b1001000000???; //addi
			17'b0110011_111_0000000 : {RegWrite, ImmSrc, ULASrc, ULAControl, MemWrite, ResultSrc, Branch, BranchControl} = 13'b1001010000???; //andi
			17'b0110011_110_0000000 : {RegWrite, ImmSrc, ULASrc, ULAControl, MemWrite, ResultSrc, Branch, BranchControl} = 13'b1001011000???; //ori
			17'b0110011_100_0000000 : {RegWrite, ImmSrc, ULASrc, ULAControl, MemWrite, ResultSrc, Branch, BranchControl} = 13'b1001100000???; //xori
			17'b0110011_010_0000000 : {RegWrite, ImmSrc, ULASrc, ULAControl, MemWrite, ResultSrc, Branch, BranchControl} = 13'b1001101000???; //slti
			17'b0010011_001_??????? : {RegWrite, ImmSrc, ULASrc, ULAControl, MemWrite, ResultSrc, Branch, BranchControl} = 13'b1001110000???; //slli
			17'b0010011_001_??????? : {RegWrite, ImmSrc, ULASrc, ULAControl, MemWrite, ResultSrc, Branch, BranchControl} = 13'b1001111000???; //srli
			17'b0000011_000_??????? : {RegWrite, ImmSrc, ULASrc, ULAControl, MemWrite, ResultSrc, Branch, BranchControl} = 13'b1001000010???; //lb
			17'b0100011_000_??????? : {RegWrite, ImmSrc, ULASrc, ULAControl, MemWrite, ResultSrc, Branch, BranchControl} = 13'b00110001?0???; //sb
			17'b1100011_000_??????? : {RegWrite, ImmSrc, ULASrc, ULAControl, MemWrite, ResultSrc, Branch, BranchControl} = 13'b0100???0?1000; //beq
			17'b1100011_001_??????? : {RegWrite, ImmSrc, ULASrc, ULAControl, MemWrite, ResultSrc, Branch, BranchControl} = 13'b0100???0?1001; //bne
			17'b1100011_100_??????? : {RegWrite, ImmSrc, ULASrc, ULAControl, MemWrite, ResultSrc, Branch, BranchControl} = 13'b0100???0?1010; //blt
			17'b1100011_101_??????? : {RegWrite, ImmSrc, ULASrc, ULAControl, MemWrite, ResultSrc, Branch, BranchControl} = 13'b0100???0?1011; //bge
			default					   : {RegWrite, ImmSrc, ULASrc, ULAControl, MemWrite, ResultSrc, Branch, BranchControl} = 13'b??????????;
		endcase
	end
	
endmodule
