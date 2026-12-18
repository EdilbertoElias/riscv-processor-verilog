module Instruction_memo (Ai,
								 RDi);
	input [7:0] Ai;
	output reg [31:0] RDi;
	
	always @(*) begin
        case(Ai)
            8'h00: RDi = 32'h00400000; 
            8'h04: RDi = 32'h00300193; 
            8'h08: RDi = 32'hFFF00113; 
            8'h0C: RDi = 32'h00110113; 
            8'h10: RDi = 32'h003123b3; 
            8'h14: RDi = 32'hfe208ae3; 
            8'h18: RDi = 32'hfe000ae3;
            default: RDi = 32'h0;
        endcase
    end
	
endmodule
