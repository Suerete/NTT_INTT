module div2layer1 (
		input logic [11:0] x,
		output logic [11:0] xdiv2,x2
);
		always_comb begin
			xdiv2 <= x >> 1 ;
			x2 <= x;
			end
endmodule

