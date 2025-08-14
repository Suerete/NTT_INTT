module subff1 (
		input logic i_clk, i_rst,
		input logic signed [12:0] sub,
		output logic signed [12:0] sub1
);
		always_ff @(posedge i_clk) begin
			if (i_rst)
				sub1 <= 13'd0;
			else
				sub1 <= sub;
			end
endmodule
