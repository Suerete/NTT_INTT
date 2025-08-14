module div2ff3 (
		input i_clk, i_rst,
		input logic [11:0] y2,
		output logic [11:0] y
);
		always_ff @(posedge i_clk) begin
			if (i_rst) begin
				y <= 12'h0;
				end
			else begin
				y <= y2;
				end
		end
endmodule
