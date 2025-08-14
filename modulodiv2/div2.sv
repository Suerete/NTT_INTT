module div2(
	input logic i_clk,i_rst,
	input logic [11:0] x,
	output logic [11:0] y
);
	logic [11:0] xdiv2, xdiv22,y2,x2,x3;
	
	
	div2layer1 div2layer1 (
		.x (x),
		.xdiv2 (xdiv2),
		.x2 (x2)
	);
	div2ff2 div2ff2(
		.i_clk (i_clk),
		.i_rst (i_rst),
		.xdiv2 (xdiv2),
		.xdiv22 (xdiv22),
		.x2 (x2),
		.x3 (x3)
	);
	div2layer2 div2layer2 (
		.xdiv22 (xdiv22),
		.x3		(x3),
		.y2 (y2)
	);
	div2ff3 div2ff3(
		.i_clk (i_clk),
		.i_rst (i_rst),
		.y2 (y2),
		.y (y)
	);
endmodule
