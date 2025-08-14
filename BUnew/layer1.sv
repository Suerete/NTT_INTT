module layer1 (
		input logic [23:0] C,
		input logic [11:0] u,
		output logic [15:0] CL,CH,
		output logic [11:0] uct
);
		always_comb begin
			CL <= {8'b0, C[7:0]};
			CH <= C[23:8];
			uct <= u;
			end
			
endmodule
