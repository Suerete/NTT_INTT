module subff2 (
	input logic i_clk,i_rst,
	input logic [11:0] o_sub1,
	output logic [11:0] o_sub
);
		always_ff @(posedge i_clk) begin
			if (i_rst)
				o_sub <= 12'd0;
			else
				o_sub <= o_sub1;
			end
endmodule
