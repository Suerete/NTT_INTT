module ff4 (
		input i_clk, i_rst,
		input logic [11:0] CL4,
		input logic  [11:0] CH4,
		output logic [11:0] CL5,
		output logic [11:0] CH5
);
		always_ff @(posedge i_clk) begin
			if (i_rst) begin
				CL5 <= 12'h0;
				CH5 <= 12'h0;
				end
			else begin
				CL5 <= CL4;
				CH5 <= CH4;
				end
		end
endmodule
