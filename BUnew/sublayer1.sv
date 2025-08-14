module sublayer1 (
		input logic [11:0] u,t,
		output logic signed [12:0] sub
);
		always_comb begin
			sub = u - t;
			end
endmodule
