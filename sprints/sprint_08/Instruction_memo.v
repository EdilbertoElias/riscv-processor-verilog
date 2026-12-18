module Instruction_memo (Ai,
								 RDi);
	input [7:0] Ai;
	output reg [31:0] RDi;
	
	always @(*) begin
        case(Ai)
            8'h00: RDi = 32'h00100193;
				8'h04: RDi = 32'h0ff00083;
				8'h08: RDi = 32'h0030f133;
				8'h0C: RDi = 32'h00312233;
				8'h10: RDi = 32'h0e400fa3;
				8'h14: RDi = 32'hfe0008e3;
            default: RDi = 32'h0;
        endcase
    end
	
endmodule
