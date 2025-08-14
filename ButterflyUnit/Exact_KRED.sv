module Exact_KRED(
	input logic i_clk,i_rst,
	input logic [23:0] C,
	output logic [11:0] S
);
	logic [15:0] CL,CH,CL2,CH2;
	logic [23:0] C_pre,C_pre3;
	logic [11:0] CL4,CL5;
	logic  [11:0] CH4,CH5,S_pre;
	logic [15:0] C5,C6;
	logic [11:0] S6;
		///////////////////////////////////
		//////STAGE LAYER 1////////////////
		///////////////////////////////////
		layer1 layer1 (
			.C			(C),
			.CL			(CL),
			.CH			(CH)
		);
		ff2 ff2 (
			.i_clk		(i_clk),
			.i_rst		(i_rst),
			.CL			(CL),
			.CH			(CH),
			.CL2			(CL2),
			.CH2			(CH2)
		);
		TinhToan1 TinhToan1(
			.CL2			(CL2),
			.CH2			(CH2),
			.C_pre		(C_pre)
		);
		///////////////////////////////////////////
		////////////LAYER2/////////////////////////
		//////////////////////////////////////////
		ff3 ff3(
			.i_clk		(i_clk),
			.i_rst		(i_rst),
			.C_pre		(C_pre),
			.C_pre3		(C_pre3)
		);
		layer2 layer2 (
			.C_pre3		(C_pre3),
			.CL4			(CL4),
			.CH4			(CH4)
		);
		ff4 ff4 (
			.i_clk		(i_clk),
			.i_rst		(i_rst),
			.CL4			(CL4),
			.CH4			(CH4),
			.CL5			(CL5),
			.CH5			(CH5)
		);
		TinhToan2 TinhToan2 (
			.CL5			(CL5),
			.CH5			(CH5),
			.C5			(C5)
		);
		////////////////////////////////////////////////
		//////////LAYER3///////////////////////////////
		////////////////////////////////////////////////
		ff5 ff5 (
			.i_clk		(i_clk),
			.i_rst		(i_rst),
			.C5			(C5),
			.C6			(C6)
		);
		layer3 layer3 (
			.C6			(C6),
			.S6			(S6)
		);
		ff6 ff6 (
			.i_clk		(i_clk),
			.i_rst		(i_rst),
			.S6			(S6),
			.S				(S)
		);
			
		
endmodule
