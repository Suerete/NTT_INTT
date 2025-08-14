module layer2(
			input logic [23:0] C_pre3,
			output logic [11:0] CL4,
			output logic [11:0] CH4
);
		always_comb begin
			CL4 = {4'b0,C_pre3[7:0]};
			CH4 = $signed(C_pre3[23:8]);
			end
endmodule
