module ff5 (
		input i_clk, i_rst,
		input logic [15:0] C5,
		output logic [15:0] C6
);
		always_ff @(posedge i_clk) begin
			if (i_rst) begin
				C6 <= 16'h0;
				end
			else begin
				C6 <= C5;
				end
		end
endmodule