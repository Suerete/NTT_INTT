module ff4 (
		input logic i_clk,i_rst,
		input logic [11:0] o_sub1, o_add3, wgs3,
		output logic [11:0] o_sub, o_add, wgs4
);
		always_ff @(posedge i_clk) begin
				if (i_rst) begin
					o_sub <= 12'd0;
					o_add <= 12'd0;
					wgs4 <=12'd0;
					end
				else begin
					o_sub <= o_sub1;
					o_add <= o_add3;
					wgs4 <= wgs3;
				end
			end
endmodule
