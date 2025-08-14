module div2ff2 (
		input i_clk, i_rst,
		input logic [11:0] xdiv2,x2,
		output logic [11:0] xdiv22,x3
);
		always_ff @(posedge i_clk) begin
			if (i_rst) begin
				xdiv22 <= 12'h0;
				x3 <= 12'd0;
				end
			else begin
				xdiv22 <= xdiv2;
				x3 <= x2;
				end
		end
endmodule
