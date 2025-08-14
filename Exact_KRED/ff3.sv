module ff3 (
		input i_clk, i_rst,
		input logic [23:0] C_pre,
		output logic [23:0] C_pre3
);
		always_ff @(posedge i_clk) begin
			if (i_rst) begin
				C_pre3 <= 24'h0;
				end
			else begin
				C_pre3 <= C_pre;
				end
		end
endmodule
