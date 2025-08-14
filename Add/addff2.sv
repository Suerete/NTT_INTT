module addff2 (
	input logic i_clk,i_rst,
	input logic [12:0] sum,
	output logic [12:0] sum2
);
	always_ff @(posedge i_clk) begin
		if (i_rst)
			sum2 <= 13'd0;
		else
			sum2 <= sum;
		end
endmodule
