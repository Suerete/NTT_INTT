module ff8 (
		input logic i_clk,i_rst,
		input logic [11:0] uct3, o_addgs3,
		input logic [15:0] C5,
		output logic [11:0] uct4, o_addgs4,
		output logic [15:0] C6
);
		always_ff @(posedge i_clk) begin
				if (i_rst) begin
					uct4 <= 12'd0;
					o_addgs4 <= 12'd0;
					C6 <= 16'd0;
					end
				else begin
					uct4 <= uct3;
					o_addgs4 <= o_addgs3;
					C6 <= C5;
				end
			end
endmodule
