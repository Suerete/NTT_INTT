module add (
	input logic i_clk, i_rst,
	input logic [11:0] u,t,
	output logic [11:0] o_add
);
	logic [12:0] sum, sum2;
	logic [11:0] o_add1;

	addlayer1 addlayer1 (
		.u (u),
		.t (t),
		.sum (sum)
	);
	addff2 addff2 (
		.i_clk	(i_clk),
		.i_rst	(i_rst),
		.sum		(sum),
		.sum2		(sum2)
	);
	addlayer2 addlayer2 (
		.sum2 (sum2),
		.o_add1 (o_add1)
	);
	addff3 addff3 (
		.i_clk	(i_clk),
		.i_rst	(i_rst),
		.o_add1 	(o_add1),
		.o_add	(o_add)
	);

endmodule
