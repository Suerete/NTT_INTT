module addff3 (
	input logic i_clk,i_rst,
	input logic [11:0] o_add1,
	output logic [11:0] o_add
);
	always_ff @(posedge i_clk) begin
		if (i_rst)
			o_add <= 12'd0;
		else
			o_add <= o_add1;
		end
endmodule
