module delayff (
		input logic i_clk, i_rst,
		input logic [11:0] x,
		output logic [11:0] y
);
		always_ff @(posedge i_clk) begin
			if (i_rst)
				y <= 12'd0;
			else
				y <= x;
			end
endmodule
