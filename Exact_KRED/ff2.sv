module ff2 (
		input i_clk, i_rst,
		input logic [15:0] CL,CH,
		output logic [15:0] CL2,CH2
);
		always_ff @(posedge i_clk) begin
			if (i_rst) begin
				CL2 <= 16'h0;
				CH2 <= 16'h0;
				end
			else begin
				CL2 <= CL;
				CH2 <= CH;
				end
		end
endmodule
