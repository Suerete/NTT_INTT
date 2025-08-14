module ff11 (
		input logic i_clk,i_rst,
		input logic [11:0] o_addct, o_subct, o_s0gs, o_s1gs,
		output logic [11:0] o_s0ct1, o_s1ct1, o_s0gs1, o_s1gs1
);
		always_ff @(posedge i_clk) begin
				if (i_rst) begin
					o_s0ct1 <= 12'd0;
					o_s1ct1 <= 12'd0;
					o_s0gs1 <= 12'd0;
					o_s1gs1 <= 12'd0;
					end
				else begin
					o_s0ct1 <= o_addct;
					o_s1ct1 <= o_subct;
					o_s0gs1 <= o_s0gs;
					o_s1gs1 <= o_s1gs;
				end
			end
endmodule
