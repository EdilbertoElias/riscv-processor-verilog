module Instruction_memo (Ai,
								 RDi);
	input [7:0] Ai;
	output reg [31:0] RDi;
	
	always @(*) begin
        case(Ai)
            8'h00: RDi = 32'h00100113;
				8'h04: RDi = 32'h00100293;
				8'h08: RDi = 32'h08000213;
            8'h0c: RDi = 32'h0e000fa3;
            8'h10: RDi = 32'h0ff00083;
            8'h14: RDi = 32'h001171b3;
            8'h18: RDi = 32'hfe018ae3;
            8'h1c: RDi = 32'h0e500fa3;
            8'h20: RDi = 32'h0ff00083;
            8'h24: RDi = 32'h001171b3;
            8'h28: RDi = 32'hfe0182e3;
            8'h2c: RDi = 32'h00129293;
            8'h30: RDi = 32'h0042d463;
            8'h34: RDi = 32'hfe0004e3;
            8'h38: RDi = 32'h00100293;
            8'h3c: RDi = 32'hfc0008e3;
            default: RDi = 32'h0;
        endcase
    end
	
endmodule
