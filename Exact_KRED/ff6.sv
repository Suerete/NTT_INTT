module ff6 (
		input i_clk, i_rst,
		input logic [11:0] S6,
		output logic [11:0] S
);
		always_ff @(posedge i_clk) begin
			if (i_rst) begin
				S <= 12'h0;
				end
			else begin
				S <= S6;
				end
		end
endmodule