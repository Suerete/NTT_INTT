module ff7 (
		input logic i_clk,i_rst,
		input logic [11:0] o_addgs2, uct2,
		input logic [11:0] CL4, CH4,
		output logic [11:0] uct3, o_addgs3,
		output logic [11:0] CL5, CH5
);
		always_ff @(posedge i_clk) begin
				if (i_rst) begin
					uct3 <= 12'd0;
					o_addgs3 <= 12'd0;
					CL5 <= 12'd0;
					CH5 <= 12'd0;
					end
				else begin
					uct3 <= uct2;
					o_addgs3 <= o_addgs2;
					CL5 <= CL4;
					CH5 <= CH4;
				end
			end
endmodule
