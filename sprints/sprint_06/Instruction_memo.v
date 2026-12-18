module Instruction_memo (Ai,
								 RDi);
	input [7:0] Ai;
	output reg [31:0] RDi;
	
	always @(*) begin
        case(Ai)
            8'h00: RDi = 32'h0ab00093; 
            8'h04: RDi = 32'h00100523; 
            8'h08: RDi = 32'h00a00103; 
            8'h0C: RDi = 32'h002005a3; 
            8'h10: RDi = 32'h00b00183; 
            8'h14: RDi = 32'h00300623; 
            8'h18: RDi = 32'h00c00203;
            default: RDi = 32'h0;
        endcase
    end
	
endmodule
