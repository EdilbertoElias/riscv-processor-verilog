`default_nettype none //Comando para desabilitar declaração automática de wires
module Mod_Teste (
//Clocks
input CLOCK_27, CLOCK_50,
//Chaves e Botoes
input [3:0] KEY,
input [17:0] SW,
//Displays de 7 seg e LEDs
output [0:6] HEX0, HEX1, HEX2, HEX3, HEX4, HEX5, HEX6, HEX7,
output [8:0] LEDG,
output [17:0] LEDR,
//Serial
output UART_TXD,
input UART_RXD,
inout [7:0] LCD_DATA,
output LCD_ON, LCD_BLON, LCD_RW, LCD_EN, LCD_RS,
//GPIO
inout [35:0] GPIO_0, GPIO_1
);
assign GPIO_1 = 36'hzzzzzzzzz;
assign GPIO_0 = 36'hzzzzzzzzz;
assign LCD_ON = 1'b1;
assign LCD_BLON = 1'b1;
wire [7:0] w_d0x0, w_d0x1, w_d0x2, w_d0x3, w_d0x4, w_d0x5,
w_d1x0, w_d1x1, w_d1x2, w_d1x3, w_d1x4, w_d1x5;
LCD_TEST MyLCD (
.iCLK ( CLOCK_50 ),
.iRST_N ( KEY[0] ),
.d0x0(w_d0x0),.d0x1(w_d0x1),.d0x2(w_d0x2),.d0x3(w_d0x3),.d0x4(w_d0x4),.d0x5(w_d0x5),
.d1x0(w_d1x0),.d1x1(w_d1x1),.d1x2(w_d1x2),.d1x3(w_d1x3),.d1x4(w_d1x4),.d1x5(w_d1x5),
.LCD_DATA( LCD_DATA ),
.LCD_RW ( LCD_RW ),
.LCD_EN ( LCD_EN ),
.LCD_RS ( LCD_RS )
);

//---------- modifique a partir daqui --------
wire debug_clk = KEY[1];
wire debug_rst = KEY[2];

wire w_ULASrc, wRegWrite;
wire [2:0] w_ULAControl;
wire [7:0] w_PCp4, w_PC, w_rd1SrcA, w_rd2, w_SrcB, w_ULAResultWd3;
wire [31:0] w_Inst;

Decodificador_Hexa_7seg Decodificador0 (.hexa(w_Inst[3:0]), .seg7(HEX0));
Decodificador_Hexa_7seg Decodificador1 (.hexa(w_Inst[7:4]), .seg7(HEX1));
Decodificador_Hexa_7seg Decodificador2 (.hexa(w_Inst[11:8]), .seg7(HEX2));
Decodificador_Hexa_7seg Decodificador3 (.hexa(w_Inst[15:12]), .seg7(HEX3));
Decodificador_Hexa_7seg Decodificador4 (.hexa(w_Inst[19:16]), .seg7(HEX4));
Decodificador_Hexa_7seg Decodificador5 (.hexa(w_Inst[23:20]), .seg7(HEX5));
Decodificador_Hexa_7seg Decodificador6 (.hexa(w_Inst[27:24]), .seg7(HEX6));
Decodificador_Hexa_7seg Decodificador7 (.hexa(w_Inst[31:28]), .seg7(HEX7));

Adder4 Soma4(.N(w_PC), 
				 .S(w_PCp4));
		  
PC_Register PC(.PCin(w_PCp4), 
					.rst(KEY[2]),
					.clk(KEY[1]),
					.PC(w_PC));

assign w_d0x4[7:0] = w_PC;

Instruction_memo Instrucao_Memoria(.A(w_PC),
			.RD(w_Inst));

Control_Unit Unidade_de_Controle(.Op(w_Inst[6:0]), .Funct7(w_Inst[31:25]),	.Funct3(w_Inst[14:12]),
				.ULASrc(w_ULASrc), .RegWrite(wRegWrite), .ULAControl(w_ULAControl));


RegisterFile Registrador (.clk(KEY[1]), .we3(wRegWrite), .rst(KEY[2]),
								  .wa3(w_Inst[11:7]), .ra1(w_Inst[19:15]), .ra2(w_Inst[24:20]),
								  .wd3(w_ULAResultWd3),
								  .rd1(w_rd1SrcA),.rd2(w_rd2),
								  .x0(w_d0x0[7:0]),
								  .x1(w_d0x1[7:0]),
								  .x2(w_d0x2[7:0]),
								  .x3(w_d0x3[7:0]),
								  .x4(w_d1x0[7:0]),
								  .x5(w_d1x1[7:0]),
								  .x6(w_d1x2[7:0]),
								  .x7(w_d1x3[7:0]));

Mux_2x1_8bits Mux (.i0(w_rd2), .i1(w_Inst[31:20]),
						 .sel(w_ULASrc),
						 .out(w_SrcB));

ULA Unidade (.SrcA(w_rd1SrcA), .SrcB(w_SrcB),
	 .ULAControl(w_ULAControl),
	 .ULAResult(w_ULAResultWd3));
	 
assign LEDR[4] = wRegWrite;
assign LEDR[3] = w_ULASrc;
assign LEDR[2:0] = w_ULAControl;

assign LEDG[8] = debug_clk;
assign LEDG[7] = debug_rst;

endmodule
