module sub (
	input logic i_clk, i_rst,
	input logic [11:0] u,t,
	output logic [11:0] o_sub
);
	logic signed [12:0] sub,sub1;
	logic [11:0] o_sub1;

	sublayer1 sublayer1 (
		.u (u),
		.t (t),
		.sub (sub)
	);
	subff1 subff1 (
		.i_clk	(i_clk),
		.i_rst	(i_rst),
		.sub		(sub),
		.sub1		(sub1)
	);
	sublayer2 sublayer2 (
		.sub1 (sub1),
		.o_sub1 (o_sub1)
	);
	subff2 subff2 (
		.i_clk	(i_clk),
		.i_rst	(i_rst),
		.o_sub1 	(o_sub1),
		.o_sub	(o_sub)
	);

endmodule
