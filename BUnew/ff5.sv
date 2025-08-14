module ff5 (
		input logic i_clk,i_rst,
		input logic [11:0] o_add, uct,
		input logic [15:0] CL, CH,
		output logic [11:0] uct1, o_addgs1,
		output logic [15:0] CL2, CH2
);
		always_ff @(posedge i_clk) begin
				if (i_rst) begin
					o_addgs1 <= 12'd0;
					CL2 <= 16'd0;
					CH2 <= 16'd0;
					end
				else begin
					o_addgs1 <= o_add;
					CL2 <= CL;
					CH2 <= CH;
				end
			end
			always_ff @(posedge i_clk) begin
				if (i_rst) begin 
					uct1 <= 12'd0;
				end
				else begin
					uct1 <= uct;
					end
				end
endmodule
