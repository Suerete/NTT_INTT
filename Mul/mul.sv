module mul (
	input logic [11:0] u,t,
	output logic [23:0] o_mul
);
	always_comb begin
		o_mul = u * t;
	end
endmodule
