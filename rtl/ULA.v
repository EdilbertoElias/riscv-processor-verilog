module ULA (SrcA, SrcB, ULAControl, ULAResult, Z);
	input [7:0] SrcA, SrcB;
	input [2:0] ULAControl;
	output reg[7:0] ULAResult;
	output reg Z;
	
	always @ (*) begin
		case(ULAControl)
			3'b000: ULAResult = SrcA + SrcB; //add
			3'b001: ULAResult = SrcA + ~SrcB + 1; //sub
			3'b010: ULAResult = SrcA & SrcB; //and
			3'b011: ULAResult = SrcA | SrcB; //or
			3'b100: ULAResult = SrcA ^ SrcB; //xor
			3'b101: begin //slt
							if(SrcA < SrcB) begin
								ULAResult = 8'b00000001;
							end
							else begin
								ULAResult = 8'b00000000;
							end
						end
			3'b110: ULAResult = SrcA << SrcB; //sll
			3'b111: ULAResult = SrcA >> SrcB; //srl
			default: ULAResult = 8'b00000000;
		endcase
		
		if (ULAResult == 8'b00000000) begin
			Z = 1;
		end
		else
			Z = 0;
	end
endmodule 