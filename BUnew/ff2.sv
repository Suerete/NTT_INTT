module ff2 (
		input logic i_clk,i_rst,
		input logic [11:0] S_add, o_mux_u1, o_add1,wgs1,t_sub1,
		output logic [11:0] S_add1, o_mux_u2, o_add2, wgs2,t_sub2
);
		always_ff @(posedge i_clk) begin
				if (i_rst) begin
					S_add1 <= 12'd0;
					o_mux_u2 <= 12'd0;
					o_add2 <= 12'd0;
					wgs2 <= 12'd0;
					t_sub2 <= 12'd0;
					end
				else begin
					S_add1 <= S_add;
					o_mux_u2 <= o_mux_u1;
					o_add2 <= o_add1;
					wgs2 <= wgs1;
					t_sub2 <= t_sub1;
				end
			end
endmodule
