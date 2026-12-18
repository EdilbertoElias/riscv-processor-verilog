module Divisor_Frequencia (Clk_50MHz,Clk_1Hz);
	input Clk_50MHz;
	output reg Clk_1Hz;
	
	parameter N = 25000000;
	reg [25:0] ciclo = 0;
	reg Clk_aux = 1;
	
	always @ (posedge Clk_50MHz) begin
		ciclo = ciclo + 1;
	 
		if (ciclo == N) begin
			Clk_aux = ~Clk_aux;
			Clk_1Hz = Clk_aux;
			ciclo = 0;
		end
	end
endmodule	