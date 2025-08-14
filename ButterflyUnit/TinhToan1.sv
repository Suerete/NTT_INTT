module TinhToan1(
	input logic [15:0] CL2, CH2,
	output logic [23:0] C_pre
);
	always_comb begin
		C_pre  = (CL2 << 3) - CH2 + ((CL2 << 2) + CL2);
		end
endmodule
