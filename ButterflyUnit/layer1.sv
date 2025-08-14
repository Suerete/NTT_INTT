module layer1 (
		input logic [23:0] C,
		output logic [15:0] CL,CH
);
		always_comb begin
			CL <= {8'b0, C[7:0]};
			CH <= C[23:8];
			end
			
endmodule
