module mul (
	input logic [11:0] w,t,
	output logic [23:0] o_mul
);
	always_comb begin
		o_mul = w * t;
	end
endmodule
