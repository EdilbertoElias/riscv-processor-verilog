module Branch_Control (BranchControl, BranchIN, SrcA, SrcB, BranchOUT);

input [7:0] SrcA, SrcB;
input [2:0]BranchControl;
input BranchIN;
output reg BranchOUT;

always @ (*) begin
		if(BranchIN) begin
			casez(BranchControl)
				3'b000		:	BranchOUT = SrcA == SrcB; //beq
				3'b001		:	BranchOUT = SrcA != SrcB; //bne
				3'b100		:	BranchOUT = SrcA < SrcB;  //blt
				3'b101		:	BranchOUT = SrcA >= SrcB; //bge
				default		:	BranchOUT = 1'b?;
			endcase
		end
		
		else begin
			BranchOUT = 1'b0;
		end
end

endmodule
