module ff10 (
		input logic i_clk,i_rst,
		input logic [11:0] o_add, o_sub, o_add_div2, o_add_nodiv, o_sub_div2, o_sub_nodiv,
		output logic [11:0] o_addct, o_subct, o_add_div22, o_add_nodiv2, o_sub_div22, o_sub_nodiv2
);
		always_ff @(posedge i_clk) begin
				if (i_rst) begin
					o_addct <= 12'd0;
					o_subct <= 12'd0;
					o_add_div22 <= 12'd0;
					o_add_nodiv2 <= 12'd0;
					o_sub_div22 <= 12'd0;
					o_sub_nodiv2 <= 12'd0;
					end
				else begin
					o_addct <= o_add;
					o_subct <= o_sub;
					o_add_div22 <= o_add_div2;
					o_add_nodiv2 <= o_add_nodiv;
					o_sub_div22 <=	o_sub_div2;
					o_sub_nodiv2 <= o_sub_nodiv;
				end
			end
endmodule
