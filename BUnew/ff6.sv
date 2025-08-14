module ff6 (
		input logic i_clk,i_rst,
		input logic [11:0] uct1, o_addgs1,
		input logic [23:0]  C_pre,
		output logic [11:0] uct2, o_addgs2,
		output logic [23:0] C_pre3
);
		always_ff @(posedge i_clk) begin
				if (i_rst) begin
					uct2 <= 12'd0;
					o_addgs2 <= 12'd0;
					C_pre3 <= 24'd0;
					end
				else begin
					uct2 <= uct1;
					o_addgs2 <= o_addgs1;
					C_pre3 <= C_pre;
				end
			end
endmodule
