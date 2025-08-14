module delay (
		input logic i_clk, i_rst,
		input logic [11:0] u,
		output logic [11:0] uct
);
		logic [11:0] a2,b1,b2,a3,b3;
		delaylayer delaylayer1 (
			.a		(u),
			.b		(b1)
		);
		delayff delayff1 (
			.i_clk	(i_clk),
			.i_rst	(i_rst),
			.x		(b1),
			.y		(a2)
		);
		delaylayer delaylayer2 (
			.a		(a2),
			.b		(b2)
		);
		delayff delayff2 (
			.i_clk	(i_clk),
			.i_rst	(i_rst),
			.x		(b2),
			.y		(a3)
		);
		delaylayer delaylayer3 (
			.a		(a3),
			.b		(b3)
		);
		delayff delayff3 (
			.i_clk	(i_clk),
			.i_rst	(i_rst),
			.x		(b3),
			.y		(uct)
		);
endmodule

