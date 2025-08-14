module BU (
		input logic i_clk, i_rst,
		input logic [11:0] u,t,w,
		input logic [1:0] sel,
		output logic [11:0] s0,s1
);
		logic [11:0] o1, o2, o3, o6, o_add, o_sub, S, uct, d21, d22, c, d;
		logic [23:0] o_mul, C,m;
		add add (
			.i_clk		(i_clk),
			.i_rst		(i_rst),
			.u				(o6),
			.t				(o1),
			.o_add		(o_add)
		);
		sub sub (
			.i_clk		(i_clk),
			.i_rst		(i_rst),
			.u				(o6),
			.t				(o2),
			.o_sub		(o_sub)
		);
		mul mul (
			.w				(w),
			.t				(o3),
			.o_mul		(o_mul)
		);
		Exact_KRED Exact_KRED1 (
			.i_clk		(i_clk),
			.i_rst		(i_rst),
			.C				(m),
			.S				(S)
		);
		delay delay (
			.i_clk		(i_clk),
			.i_rst		(i_rst),
			.u				(u),
			.uct			(uct)
		);
		div2 div21 (
			.i_clk		(i_clk),
			.i_rst		(i_rst),
			.x				(o_add),
			.y				(d21)
		);
		div2 div22 (
			.i_clk		(i_clk),
			.i_rst		(i_rst),
			.x				(S),
			.y				(d22)
		);
		mux41 mux411 (
			.sel			(sel),
			.a				(S),
			.b 			(t),
			.c 			(c),
			.d 			(d),
			.o				(o1)
		);
		mux41 mux412 (
			.sel			(sel),
			.a				(S),
			.b 			(t),
			.c 			(c),
			.d 			(d),
			.o				(o2)
		);				
		mux41 mux413 (
			.sel			(sel),
			.a				(t),
			.b 			(o_sub),
			.c 			(c),
			.d 			(d),
			.o				(o3)
		);				
		mux41 mux414 (
			.sel			(sel),
			.a				(o_add),
			.b 			(d21),
			.c 			(u),
			.d 			(u),
			.o				(s0)
		);				
		mux41 mux415 (
			.sel			(sel),
			.a				(o_sub),
			.b 			(d22),
			.c 			(t),
			.d 			(t),
			.o				(s1)
		);		
		mux41 mux416 (
			.sel			(sel),
			.a				(uct),
			.b 			(u),
			.c 			(c),
			.d 			(d),
			.o				(o6)
		);		
			assign c = 12'd0;
			assign d = 12'd0;
endmodule
