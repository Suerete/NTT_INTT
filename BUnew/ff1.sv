module ff1 (
		input logic i_clk,i_rst,
		input logic [11:0] S, o_mux_u, wgs,t_sub,
		input logic [12:0] sum,
		output logic [12:0] sum2,
		output logic [11:0] S_add, o_mux_u1, wgs1,t_sub1
);
		always_ff @(posedge i_clk) begin
				if (i_rst) begin
					S_add <= 12'd0;
					o_mux_u1 <= 12'd0;
					sum2 <= 13'd0;
					wgs1 <= 12'd0;
					t_sub1 <= 12'd0;
				end
				else begin
					S_add <= S;
					o_mux_u1 <= o_mux_u;
					sum2 <= sum;
					wgs1 <= wgs;
					t_sub1 <= t_sub;
				end
			end
			
endmodule
