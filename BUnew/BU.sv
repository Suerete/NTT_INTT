module BU (
		input logic i_clk, i_rst,
		input logic [11:0] u,t,w,
		input logic [1:0] sel,
		output logic [11:0] s0,s1
);
//////////////LOGIC STAGE////////////
//STAGE1//
		logic [11:0] c,d,o_mux_u,o_mux_add,wgs,t_sub;
		logic [12:0] sum;
//STAGE2//
		logic [11:0] S_add, o_mux_u1, o_add1,wgs1, t_sub1;
		logic [12:0] sum2;
//STAGE 3
		logic [11:0] o_add2, o_mux_sub, S_add1, o_mux_u2,wgs2, t_sub2;
		logic [12:0] sub;
//STAGE 4		
		logic [11:0] o_add3, o_sub1,wgs3;
		logic [12:0] sub1;
//STAGE 5
		logic [11:0] o_sub, o_add, o_mux_mul, uct, wgs4, o_mux_w;
		logic [15:0] CL, CH;
		logic [23:0] o_mul;
//STAGE 6
		logic [11:0] o_addgs1, uct1;
		logic [15:0] CL2, CH2;
		logic [23:0] C_pre;
//STAGE 7
		logic [11:0] o_addgs2, CH4, CL4, uct2;
		logic [23:0] C_pre3;
//STAGE 8
		logic [11:0] o_addgs3, uct3, CH5, CL5;
		logic [15:0] C5;
//STAGE 9
		logic [11:0] o_addgs4, S6, uct4;
		logic [15:0] C6;
//STAGE 10
		logic [11:0] uct5, S, o_addgs5, o_sub_div2, o_sub_nodiv, o_add_div2, o_add_nodiv;
//STAGE 11
		logic [11:0] o_sub_div22, o_sub_nodiv2, o_add_div22, o_add_nodiv2, o_addct, o_subct, o_s1gs, o_s0gs;
//STAGE 12
		logic [11:0] o_s0ct1, o_s0gs1, o_s1ct1, o_s1gs1;
		
		
//STAGE1//		
		mux41 mux_u (
			.a		(uct5),
			.b		(u),
			.c		(c),
			.d		(d),
			.sel 	(sel),
			.o		(o_mux_u)
		);
		mux41 mux_add (
			.a		(S),
			.b		(t),
			.c		(c),
			.d		(d),
			.sel	(sel),
			.o		(o_mux_add)
		);
		addlayer1 addlayer1 (
			.a		(t),
			.t_sub	(t_sub),
			.u		(o_mux_u),
			.t		(o_mux_add),
			.sum	(sum),
			.w		(w),
			.wgs	(wgs)
		);
		ff1 ff1 (
			.i_clk	(i_clk),
			.i_rst	(i_rst),
			.S			(S),
			.o_mux_u	(o_mux_u),
			.sum		(sum),
			.S_add	(S_add),
			.o_mux_u1 (o_mux_u1),
			.sum2		(sum2),
			.wgs1		(wgs1),
			.wgs		(wgs),
			.t_sub	(t_sub),
			.t_sub1	(t_sub1)
		);
//ENDD STAGE1//

//STAGE2//
		addlayer2 addlayer2 (
			.sum2		(sum2),
			.o_add1	(o_add1)
		);
		ff2 ff2 (
			.i_clk	(i_clk),
			.i_rst	(i_rst),
			.o_add1	(o_add1),
			.S_add	(S_add),
			.o_mux_u1 (o_mux_u1),
			.o_add2	(o_add2),
			.o_mux_u2 (o_mux_u2),
			.S_add1	(S_add1),
			.wgs1		(wgs1),
			.wgs2		(wgs2),
			.t_sub1	(t_sub1),
			.t_sub2	(t_sub2)
		);
//END STAGE2//

//STAGE 3//
		mux41 mux_sub (
			.a		(S_add1),
			.b		(t_sub2),
			.c		(c),
			.d		(d),
			.sel	(sel),
			.o		(o_mux_sub)
		);
		sublayer1 sublayer1 (
			.u		(o_mux_u2),
			.t		(o_mux_sub),
			.sub 	(sub)
		);
		ff3 ff3 (
			.i_clk	(i_clk),
			.i_rst	(i_rst),
			.o_add2	(o_add2),
			.sub		(sub),
			.o_add3	(o_add3),
			.sub1 	(sub1),
			.wgs2		(wgs2),
			.wgs3		(wgs3)
		);
//END STAGE 3//

//STAGE 4//
		sublayer2 sublayer2 (
			.sub1		(sub1),
			.o_sub1	(o_sub1)
		);
		ff4 ff4 (
			.i_clk	(i_clk),
			.i_rst	(i_rst),
			.o_add3	(o_add3),
			.o_sub1	(o_sub1),
			.o_add	(o_add),
			.o_sub	(o_sub),
			.wgs3		(wgs3),
			.wgs4		(wgs4)
		);
//END STAGE 4//

//STAGE 5//
		mux41 mux_w (
			.a		(w),
			.b		(wgs4),
			.c		(c),
			.d		(d),
			.sel	(sel),
			.o		(o_mux_w)
		);
		mux41 mux_mul (
			.a		(t),
			.b		(o_sub),
			.c		(c),
			.d		(d),
			.sel	(sel),
			.o		(o_mux_mul)
		);
		mul mul (
			.w		(o_mux_w),
			.t		(o_mux_mul),
			.o_mul (o_mul)
		);
		layer1 layer1 (
			.C		(o_mul),
			.CL	(CL),
			.CH	(CH),
			.u		(u),
			.uct	(uct)
		);
		ff5 ff5 (
			.i_clk	(i_clk),
			.i_rst	(i_rst),
			
			.uct			(uct),
			.o_add	(o_add),
			.CL		(CL),
			.CH		(CH),
			
			.uct1		(uct1),
			.o_addgs1	(o_addgs1),
			.CH2		(CH2),
			.CL2		(CL2)
		);
//END STAGE 5//

//STAGE 6//
		TinhToan1 TinhToan1 (
			.CL2		(CL2),
			.CH2		(CH2),
			.C_pre	(C_pre)
		);
		ff6 ff6 (
			.i_clk		(i_clk),
			.i_rst		(i_rst),
			.o_addgs1	(o_addgs1),
			.C_pre		(C_pre),
			.uct1			(uct1),
			.o_addgs2	(o_addgs2),
			.C_pre3		(C_pre3),
			.uct2			(uct2)
		);
//END STAGE 6//

//STAGE 7//
		layer2 layer2 (
			.C_pre3		(C_pre3),
			.CH4			(CH4),
			.CL4			(CL4)
		);
		ff7 ff7 (
			.i_clk		(i_clk),
			.i_rst		(i_rst),
			.o_addgs2		(o_addgs2),
			.CH4			(CH4),
			.CL4			(CL4),
			.uct2			(uct2),
			.o_addgs3		(o_addgs3),
			.CH5			(CH5),
			.CL5			(CL5),
			.uct3			(uct3)
		);
//END STAGE 7//

//STAGE 8//
		TinhToan2 TinhToan2 (
			.CL5			(CL5),
			.CH5			(CH5),
			.C5			(C5)
		);
		ff8 ff8 (
			.i_clk		(i_clk),
			.i_rst		(i_rst),
			.o_addgs3	(o_addgs3),
			.C5				(C5),
			.uct3			(uct3),
			.o_addgs4	(o_addgs4),
			.C6				(C6),
			.uct4			(uct4)
		);
//END STAGE 8//

//STAGE 9//
		layer3 layer3 (
			.C6		(C6),
			.S6		(S6)
		);
		ff9 ff9 (
			.i_clk		(i_clk),
			.i_rst		(i_rst),
			.o_addgs4	(o_addgs4),
			.S6			(S6),
			.uct4			(uct4),
			.uct5			(uct5),
			.S				(S),
			.o_addgs5	(o_addgs5)
		);
//END STAGE 9//

//STAGE 10//
		div2layer1 div2layer11 (
			.x			(S),
			.xdiv2	(o_sub_div2),
			.x2		(o_sub_nodiv)
		);
		div2layer1 div2layer12 (
			.x			(o_addgs5),
			.xdiv2	(o_add_div2),
			.x2		(o_add_nodiv)
		);
		ff10 ff10 (
			.i_clk		(i_clk),
			.i_rst		(i_rst),
			
			.o_add		(o_add),
			.o_sub		(o_sub),
			.o_sub_div2	(o_sub_div2),
			.o_sub_nodiv (o_sub_nodiv),
			.o_add_div2		(o_add_div2),
			.o_add_nodiv	(o_add_nodiv),
			
			.o_addct			(o_addct),
			.o_subct			(o_subct),
			.o_sub_div22	(o_sub_div22),
			.o_sub_nodiv2	(o_sub_nodiv2),
			.o_add_div22	(o_add_div22),
			.o_add_nodiv2	(o_add_nodiv2)
		);
//END STAGE 10//

//STAGE 11
		div2layer2 div2layer21 (
			.xdiv22	(o_add_div22),
			.x3		(o_add_nodiv2),
			.y2		(o_s0gs)
		);
		div2layer2 div2layer22 (
			.xdiv22	(o_sub_div22),
			.x3		(o_sub_nodiv2),
			.y2		(o_s1gs)
		);
		ff11 ff11 (
			.i_clk		(i_clk),
			.i_rst		(i_rst),
			
			.o_addct		(o_addct),
			.o_subct		(o_subct),
			.o_s1gs		(o_s1gs),
			.o_s0gs		(o_s0gs),
			
			.o_s0ct1		(o_s0ct1),
			.o_s0gs1		(o_s0gs1),
			.o_s1ct1		(o_s1ct1),
			.o_s1gs1		(o_s1gs1)
		);
//END STAGE 11

//STAGE 12
		mux41 mux_s0 (
			.a		(o_s0ct1),
			.b		(o_s0gs1),
			.c		(c),
			.d		(d),
			.sel	(sel),
			.o		(s0)
		);
		mux41 mux_s1 (
			.a		(o_s1ct1),
			.b		(o_s1gs1),
			.c		(c),
			.d		(d),
			.sel	(sel),
			.o		(s1)
		);
		always_comb begin 
				c <= 12'd0;
				d <= 12'd0;
			end
endmodule
