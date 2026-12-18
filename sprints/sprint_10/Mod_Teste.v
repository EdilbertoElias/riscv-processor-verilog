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

wire w_ULASrc, w_RegWrite, w_BranchIN, w_MemWrite, w_ResultSrc, w_Zero, w_PCSrc, w_rst, w_clk, w_BranchOUT;
wire [1:0] w_ImmSrc;
wire [2:0] w_ULAControl, w_BranchControl;
wire [7:0] w_PCp4, w_PCn, w_rd1SrcA, w_rd2, w_SrcB, w_ULAResult, w_Wd3, w_RData, w_ImmPC, w_PC, w_Dataout, w_Datain, w_RegData;
wire [11:0] w_Imm;
wire [31:0] w_Inst;

assign w_rst = KEY[0];
//assign w_clk = KEY[1];

Decodificador_Hexa_7seg Decodificador0 (.hexa(w_Inst[3:0]), .seg7(HEX0));
Decodificador_Hexa_7seg Decodificador1 (.hexa(w_Inst[7:4]), .seg7(HEX1));
Decodificador_Hexa_7seg Decodificador2 (.hexa(w_Inst[11:8]), .seg7(HEX2));
Decodificador_Hexa_7seg Decodificador3 (.hexa(w_Inst[15:12]), .seg7(HEX3));
Decodificador_Hexa_7seg Decodificador4 (.hexa(w_Inst[19:16]), .seg7(HEX4));
Decodificador_Hexa_7seg Decodificador5 (.hexa(w_Inst[23:20]), .seg7(HEX5));
Decodificador_Hexa_7seg Decodificador6 (.hexa(w_Inst[27:24]), .seg7(HEX6));
Decodificador_Hexa_7seg Decodificador7 (.hexa(w_Inst[31:28]), .seg7(HEX7));

Divisor_Frequencia Clock_10Hz(.Clk_50MHz(CLOCK_50), 
									    .Clk_10Hz(w_clk));

Adder4 Soma4(.N(w_PC), 
				 .S(w_PCp4));
		  
PC_Register PC(.PCin(w_PCn), 
					.rst(w_rst),
					.clk(w_clk),
					.PC(w_PC));

assign w_d0x4[7:0] = w_PC;

Instruction_memo Instrucao_Memoria(.Ai(w_PC),
											  .RDi(w_Inst));

Control_Unit Unidade_de_Controle(.Op(w_Inst[6:0]), .Funct7(w_Inst[31:25]),	.Funct3(w_Inst[14:12]),
											.ULASrc(w_ULASrc), .RegWrite(w_RegWrite), .ULAControl(w_ULAControl), .ImmSrc(w_ImmSrc), .MemWrite(w_MemWrite), .ResultSrc(w_ResultSrc), .Branch(w_BranchIN), .BranchControl(w_BranchControl));
											
Branch_Control Controle_de_Desvio(.BranchControl(w_BranchControl), .BranchIN(w_BranchIN), .SrcA(w_rd1SrcA), .SrcB(w_rd2),
											 .BranchOUT(w_BranchOUT));

assign w_PCSrc = w_BranchOUT & w_Zero;

Mux_2x1_8bits MuxPCSrc (.i0(w_PCp4), .i1(w_ImmPC), 
								.sel(w_PCSrc), 
								.out(w_PCn));

RegisterFile Registrador (.clk(w_clk), .we3(w_RegWrite), .rst(w_rst),
								  .wa3(w_Inst[11:7]), .ra1(w_Inst[19:15]), .ra2(w_Inst[24:20]),
								  .wd3(w_Wd3),
								  .rd1(w_rd1SrcA),.rd2(w_rd2),
								  .x0(w_d0x0[7:0]),
								  .x1(w_d0x1[7:0]),
								  .x2(w_d0x2[7:0]),
								  .x3(w_d0x3[7:0]),
								  .x4(w_d1x0[7:0]),
								  .x5(w_d1x1[7:0]),
								  .x6(w_d1x2[7:0]),
								  .x7(w_d1x3[7:0]));

Mux_4x1_8bits MuxImmSrc (.i00(w_Inst[31:20]), .i01({w_Inst[31:25], w_Inst[11:7]}), .i10({ w_Inst[7], w_Inst[30:25], w_Inst[11:8], 1'b0}), 
								 .sel2b(w_ImmSrc), 
								 .out12b(w_Imm));
								 
Adder_Imm NewPC (.Imm(w_Imm), .PCadd(w_PC),
					  .ImmPC(w_ImmPC));
								  
Mux_2x1_8bits MuxULA (.i0(w_rd2), .i1(w_Imm),
							 .sel(w_ULASrc),
							 .out(w_SrcB));

ULA Unidade (.SrcA(w_rd1SrcA), .SrcB(w_SrcB),
				 .ULAControl(w_ULAControl),
				 .ULAResult(w_ULAResult), .Z(w_Zero));
				 
Data_Mem Memoria (.Ad(w_ULAResult), .WD(w_rd2),
						.rst(w_rst), .clk(w_clk), .WE(w_MemWrite),
						.RDd(w_RData));

Parallel_Out Saida (.RegData(w_rd2), .Address(w_ULAResult), .EN(w_MemWrite), 
						  .clk(w_clk), .rst(w_rst),
						  .DataOut(w_Dataout));
						  
Parallel_In Entrada (.MemData(w_RData), .Address(w_ULAResult), .Datain(w_Datain),
						   .RegData(w_RegData));
						
Mux_2x1_8bits MuxRes (.i0(w_ULAResult), .i1(w_RegData),
							 .sel(w_ResultSrc),
							 .out(w_Wd3));

assign w_Datain = SW[17:10];
 
assign LEDR[7:0] = w_Dataout;

assign LEDG[8] = w_clk;
assign LEDG[7] = w_rst;

assign LEDR[17:10] = SW[17:10];

endmodule
